#INCLUDE "RWMAKE.CH"
#Include "TOPCONN.CH"
#Define CRLF Chr(13) + Chr(10) 

User Function URAGPM01(aParam)     

Local cArquivo
Local nOpca := 0
Local aRegs	:={}
Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia
Private lAbortPrint := .F.
Private _cTip := ""
Private _lJob := .F.
Private	_cEmp := ""
Private	_cFil := ""
Private	_cTip := ""

If aParam == Nil
	_lJob := .F.
Else
	_lJob := aParam[1]
	_cEmp := aParam[2]
	_cFil := aParam[3]
	_cTip := aParam[4]

EndIf

If !_lJob 
	
	cCadastro := OemToAnsi("Importacao de SRH") 
	cPerg     := Substr("URAGPM01"+Space(10),1,10)
	
	Aadd(aRegs,{cPerg,"01","Caminho do Arquivo:","","","mv_ch1","C",060,0,0,"G",""			 ,"mv_par01"     ,"","","","",""  ,"","","","","","","","","","","","","","","","","","","","","","",""})
	aAdd(aRegs,{cPerg,"02","Filial De      ?"," " ," ","mv_ch3","C",002,0,0,"G",""			 ,"mv_par02"     ,"","","","",""  ,"","","","","","","","","","","","","","","","","","","","SM0","","",""})
	aAdd(aRegs,{cPerg,"03","Filial Ate     ?"," " ," ","mv_ch4","C",002,0,0,"G",""			 ,"mv_par03"     ,"","","","",""  ,"","","","","","","","","","","","","","","","","","","","SM0","","",""})
	aAdd(aRegs,{cPerg,"04","Matricula De   ?"," " ," ","mv_ch5","C",006,0,0,"G",""			 ,"mv_par04"     ,"","","","",""  ,"","","","","","","","","","","","","","","","","","","","SRA","","",""})
	aAdd(aRegs,{cPerg,"05","Matricula Ate  ?"," " ," ","mv_ch6","C",006,0,0,"G",""			 ,"mv_par05"     ,"","","","",""  ,"","","","","","","","","","","","","","","","","","","","SRA","","",""})
	aAdd(aRegs,{cPerg,"06","C. Custo De    ?"," " ," ","mv_ch7","C",020,0,0,"G",""			 ,"mv_par06"     ,"","","","",""  ,"","","","","","","","","","","","","","","","","","","","CTT","","",""})
	aAdd(aRegs,{cPerg,"07","C. Custo Ate   ?"," " ," ","mv_ch8","C",020,0,0,"G",""			 ,"mv_par07"     ,"","","","",""  ,"","","","","","","","","","","","","","","","","","","","CTT","","",""})
	aAdd(aRegs,{cPerg,"08","Situacoes      ?"," " ," ","mv_ch9","C",005,0,0,"G","fSituacao"	 ,"mv_par08"     ,"","","","",""  ,"","","","","","","","","","","","","","","","","","","","","","",""})
	aAdd(aRegs,{cPerg,"09","Categorias     ?"," " ," ","mv_cha","C",012,0,0,"G","fCategoria" ,"mv_par09"     ,"","","","",""  ,"","","","","","","","","","","","","","","","","","","","","","",""})
	aAdd(aRegs,{cPerg,"10","Tipo           ?"," " ," ","mv_chb","N",001,0,0,"C",""			 ,"mv_par10","VT","","","","","VR","","","","","","","","","","","","","","","","","","","","","","",""})
	
	AjustaSx1(aRegs)   
	Pergunte(cPerg,.F.)  	

	AADD(aSays,OemToAnsi("Este programa efetua a Importacao de SRH"))  
	AADD(aSays,OemToAnsi("Os campos devem seguir a seguinte ordem:"))  
	AADD(aSays,OemToAnsi("** FILIAL - MATRICULA - QUANTIDADE - TIPO **"))  
	AADD(aSays,OemToAnsi(""))  
	AADD(aSays,OemToAnsi("IMPORTANTE: O arquivo a ser importado deve ser separado por (;)"))
	AADD(aSays,OemToAnsi("e estar salvo com a extensao(.TXT)"))  
	
	AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
	AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
	
	FormBatch( cCadastro, aSays, aButtons )
	
	IF nOpca == 1
			Processa({|lEnd| ExecImp(),"Importando SRH ..."})
	Endif
	
Else
	ExecImp()
EndIf

Return

Static Function ExecImp()

Local cFil_
Local cMat_
Local cTip_
Local nQtd_
Local nSeq___ 	   := 0
Private cArqAtu    := "" 
Private cName__    := ""
Private cFilDe     := ""
Private cFilAte    := ""
Private cMatde	   := ""
Private cMatAte    := ""
Private cCcde      := ""
Private cCcate     := ""
Private cSitFol    := ""   
Private cCategoria := ""
Private _cTipo_    := ""
Private aFunc_     := {}     
Private aReemb_	   := {}
Private aNewSz7	   := {}
Private cCodImp    := ""      
Private aFuncN_    := {}  
Private nQtd__     := 0  
Private cSeqX_     := ""

If !_lJob 
	      	
	 cArqAtu    := alltrim(mv_par01) 
	 cName__    := cArqAtu
	 cFilDe     := mv_par02
	 cFilAte    := mv_par03
	 cMatde	    := mv_par04
	 cMatAte    := mv_par05
	 cCcde      := mv_par06
	 cCcate     := mv_par07
	 cSitFol    := mv_par08   
	 cCategoria := ALLTRIM(mv_par09)
	 _cTipo_    := Str(MV_PAR10,1,0)
	 
	 If !File(cArqAtu)
    	Help(" ",1,"A210NOPEN")
	 	Return
	Endif

Else       

	//SETANDO O AMBIENTE PARA UTILIZACAO DO SCHEDULE
	 RpcSetEnv(_cEmp, _cFil,, 'GPE' ) 
	
	If _cTip == "2"
	
		If File("\system\integracao\remessa\processadas\vr_env_" + dtos(date()) + "01.txt")   
			cArqAtu  := "\system\integracao\remessa\vr_env_" +dtos(date()) + "02.txt"
		EndIf
		
		If File("\system\integracao\remessa\processadas\vr_env_" + dtos(date()) + "02.txt")   
			cArqAtu  := "\system\integracao\remessa\vr_env_" +dtos(date()) + "03.txt"
		Else
		    cArqAtu  := "\system\integracao\remessa\vr_env_" +dtos(date()) + "01.txt"
		EndIf
		
	ElseIf _cTip == "1"
		
		If File("\system\integracao\remessa\processadas\vt_env_" + dtos(date()) + "01.txt")   
			cArqAtu  := "\system\integracao\remessa\vt_env_" +dtos(date()) + "02.txt"
		EndIf
		
		If File("\system\integracao\remessa\processadas\vt_env_" + dtos(date()) + "02.txt")   
			cArqAtu  := "\system\integracao\remessa\vt_env_" +dtos(date()) + "03.txt"
		Else
		    cArqAtu  := "\system\integracao\remessa\vt_env_" +dtos(date()) + "01.txt"
		EndIf
		
	EndIf	
	
 	If !File(cArqAtu)   
                          	 
		ConOut("Arquivo "+cArqAtu+" , nao localizado !") 		
		fEnvEmail__("1") //ENCAMINHAR EMAIL INFORMANDO O NAO RECEBIMENTO DO ARQUIVO
	 	Return           		
	
	EndIf  
	 
	cFilDe     := "01"
	cFilAte    := "99"
	cMatde	   := "000000"
	cMatAte    := "999999"
	cCcde      := "00000000000000"
	cCcate     := "99999999999999"
	_cTipo_    := _cTip        
		 
EndIf   

nSeq___ := Val(GetmV("MV_XSEQARQ"))
cCodImp := StrZero((nSeq___+1),10)    
PutMv("MV_XSEQARQ",cCodImp)


FT_FUSE(cArqAtu) // Abre o arquivo Texto
ProcRegua(FT_FLASTREC()) 
FT_FGOTOP() // Posiciona no inicio do arquivo texto

While !FT_FEOF()

			IncProc()

			//-- Verifica se a linha atual esta vazia
			If Empty(AllTrim(FT_FREADLN()))
				FT_FSKIP()//Caso a linha esteja vazia - pula para a proxima
				Loop
			EndIf
			
			__cEDILinTxt := FT_FREADLN()
                             
                If !Empty(__cEDILinTxt) .And. Substr(__cEDILinTxt,1,1) <> 'F' .And. Substr(__cEDILinTxt,1,1) <> ';' // Verifica se existe dados   
                						                  	
	              		NP_0 := NP_1 := NP_2 := NP_3 := NP_4 := NP_5 := NP_6 := nPOs := 0
                		
						NP_0    :=  At(";",__cEDILinTxt)              					                  	       
                					                  	
                  		cFil_  	:= StrZero(Val(Substr(__cEDILinTxt,1, (NP_0-1) )),2)
                  		
                		NP_1	:= At(";",Substr(__cEDILinTxt,(NP_0 + 1),999))
                  		
                  		cMat_  	:= Strzero(Val(Substr(__cEDILinTxt,(NP_0 + 1) , (NP_1 - 1) )),6)

                  		NP_2	:=  At(";",Substr(__cEDILinTxt,(NP_0 + NP_1 + 1),999))
                  		
                  		nQtd_ 	:= Val(Substr(__cEDILinTxt,( NP_0 + NP_1 + 1), (NP_2-1) ))
                  		                                                            
                  		NP_3	:=  At(";",Substr(__cEDILinTxt,(NP_0 + NP_1 + NP_2 + 1),999))
                  		
                  		cTp_	:= Substr(__cEDILinTxt,( NP_0 + NP_1 + NP_2 + 1),( NP_3 - 1))
                  		
                 		NP_4	:=  At(";",Substr(__cEDILinTxt,(NP_0 + NP_1 + NP_2 + NP_3 + 1),999)) 
                 		
                  		dDta_	:= DtoS(CtoD(Substr(__cEDILinTxt,( NP_0 + NP_1 + NP_2 + NP_3 + 1),( NP_4 - 1)))) 
                  		
               			NP_5	:= At(";",Substr(__cEDILinTxt,(NP_0 + NP_1 + NP_2 + NP_3 + NP_4 + 1),999)) 
                 		
                  		cNum_	:= Substr(__cEDILinTxt,( NP_0 + NP_1 + NP_2 + NP_3 + NP_4 + 1),( NP_5 - 1))
                  		
                  		If _cTipo_ == cTp_   // Verifico o Tipo de Dado que sera Importado          					                  						                        		                  		
                  		
//	                  		If (nPOs := Ascan(aReemb_,{ |x| x[1]+x[2]+x[4]+x[5] == cFil_ + cMat_ + cTp_ + dDta_ })) = 0
				            	aAdd(aReemb_,{cFil_,cMat_,nQtd_,cTp_,dDta_,cNum_})  
				            	nQtd__++
//		    	            Else					        
//								aReemb_[nPos,4] := nQtd_				                
//						    EndIf   

						EndIf                		               			                  	                     		              			
                  		
     			EndIF                                                   
			
			FT_FSKIP()   // Pula de linha
EndDo
FT_FUSE()    // Fecha o arquivo texto 

If Len(aReemb_) > 0
   
	aSort(aReemb_,,,{ |x,y| x[1]+X[2]+X[5] < y[1]+Y[2]+Y[5] }) 
	
	fDados_()   // Ajustanto os arrays para gravacao            
	
	If Len(aFuncN_) > 0 
		fGrvSZ7N()  
	EndIf
		
	If Len(aNewSZ7) > 0 
		fGrvSZ7()   
		If !_lJob 	
			MsgAlert("Dados gravados com sucesso na tabela - SZ7")
		Else
			ConOut("Dados gravados com sucesso na tabela - SZ7")
		EndIf
	EndIf
	
Else
	If !_lJob 
		MsgAlert("Nao existem dados para manutencao !")
	Else
		ConOut("Nao existem dados para manutencao !")
	EndIf	
EndIF 

If _lJob
	/*FUNCAO RESPONSAVEL PARA MOVER O ARQUIVO LIDO*/
	fAjRem_() 
EndIf

Return

Static Function fDados_() 

Local cFil_ 	:= ""
Local cMat_ 	:= ""      
Local nQtd_ 	:= 0 
Local nVlUn_	:= 0
Local nVlTo_	:= 0 
Local cCodBen_  := ""
Local cDescBen_ := ""
Local cTp_		:= ""  
Local cNum_		:= "" 
Local xw := xy 	:= 0               
Local aArea   := GetArea()   
PRIVATE cxMat_ := ""
Private cxfil_ := ""   
Private dxDta_ := CTOD("//")
Private dDtaPgto := CTOD("//")

aFuncN_ := {}
aNewSz7 := {}     

For xy := 1 To Len(aReemb_)  

	cFil_ 	  := ""
	cMat_ 	  := ""      
	nQtd_ 	  := 0 
	nVlUn_	  := 0
	nVlTo_	  := 0 
	cCodBen_  := ""
	cDescBen_ := "" 
	cNum_	  := ""    
	
	cFil_ 		:= (aReemb_[xy,1])
	cMat_ 		:= (aReemb_[xy,2])
	dDtaPgto  	:= StoD(aReemb_[xy,5])
	nQtd_	 	:= aReemb_[xy,3]  			// Quantidade   
	cTp_    	:= aReemb_[xy,4]  			// Tipo (1=VT / 2=VR)  
	cNum_		:= aReemb_[xy,6]
	
	If _cTipo_ == "1" // Reembolso de VT   
	
		cxMat_ := cMat_
		cxfil_ := cFil_
		
		fFilVT_()  // Filtrando o SRA  
		aSort(aFunc_,,,{ |x,y| x[1]+X[2]+X[3] < y[1]+Y[2]+Y[3] }) 
		
	ElseIf  _cTipo_ == "2" // Reembolso de VR   
	
		cxMat_ := cMat_
		cxfil_ := cFil_
		
		fFilVR_()  // Filtrando o SRA  
		aSort(aFunc_,,,{ |x,y| x[1]+X[2]+X[3] < y[1]+Y[2]+Y[3] }) 		
		
	EndIf 
	
	/*
	1 - VALIDANDO SE O FUNCIONARIO NAO TEM BENEFICIO CADASTRADO
	2 - VALIDANDO SE A DATA DE SOLICITACAO DA SRH E INFERIOR A ADMISSAO
	*/
	
	If dxDta_ > dDtaPgto 
	
		aAdd(aFuncN_,{cFil_,cMat_,nQtd_,nVlUn_,nVlTo_,cCodBen_,cDescBen_,cTp_,dDtaPgto,cNum_,"A"})
		
	ElseIf len(aFunc_) = 0
	
		aAdd(aFuncN_,{cFil_,cMat_,nQtd_,nVlUn_,nVlTo_,cCodBen_,cDescBen_,cTp_,dDtaPgto,cNum_,"V"})
		 		
	EndIf

	For xw := 1 To Len(aFunc_)    
	
		If (nPOs := Ascan(aFunc_,{ |x| x[1] + x[2] == cFil_ + cMat_ .AND. X[10] == "N"})) > 0  
//		If (nPOs := Ascan(aFunc_,{ |x| x[1] + x[2] == cFil_ + cMat_ .And. x[8] <> dDtaPgto })) > 0  		
		
			If (cFil_ + cMat_ ==  (aFunc_[nPOs,1] + aFunc_[nPOs,2]) )
						
				nVlUn_	  := aFunc_[nPOs,6]     		// Vl Unitario
				nVlTo_	  := (nVlUn_ * nQtd_) 	    	// Vl Total
				cCodBen_  := aFunc_[nPOs,3]    		 	// Cod VT
				cDescBen_ := aFunc_[nPOs,4]    			// Desc VT     
			     			   		
				aFunc_[nPOs,8] := dDtaPgto  				
				aFunc_[nPOs,10] := "S"
				aAdd(aNewSz7,{cFil_,cMat_,nQtd_,nVlUn_,nVlTo_,cCodBen_,cDescBen_,cTp_,dDtaPgto,cNum_,aFunc_[nPOs,9] })  											         	
 			EndIF       
	
		EndIf			

	 Next xw

Next xy

RestArea(aArea)
Return

Static Function fGrvSZ7()  

Local nPosX     
Local _Fil_   := _Mat_ := "" 
Local nQtd_   := 0     
Local cCod_   := ""      
Local cTipo__ := ""   
Local cNum_	  := ""      
Local cSit__  := ""   
Local cFlg__  := ""
Local aArea   := GetArea() 

dbSelectArea("SZ7")
dbSetOrder(1)      //Z7_FILIAL+Z7_MAT++Z7_COD+Z7_TIPO+Z7_DATA   

For n := 1 To Len(aNewSz7)  
	
	_Fil_ 		:= aNewSz7[n,1]
	_Mat_ 		:= aNewSz7[n,2] 
	cCod_ 		:= aNewSz7[n,6]
	nQtd_ 		:= Str(aNewSz7[n,3],2,0)  
	cTipo__		:= aNewSz7[n,8]  
	dDtaPgto 	:= aNewSz7[n,9]  
	cNum_		:= aNewSz7[n,10] 
	cSit__  	:= aNewSz7[n,11] 
                   	
	If !(dbSeek(Alltrim(_Fil_+ _Mat_ + cCod_ + cTipo__ + DtoS(dDtaPgto))))         
		cFlg__  := "N"
	Else	      
		cFlg__  := "D"
	EndIf 		

		Reclock("SZ7",.T.)
		 
		SZ7->Z7_FLAG   := cFlg__
	    SZ7->Z7_FILIAL := _Fil_
		SZ7->Z7_MAT    := _Mat_
		SZ7->Z7_COD    := cCod_
		SZ7->Z7_DESC   := aNewSz7[n,7]
		SZ7->Z7_VUNIT  := aNewSz7[n,4]
		SZ7->Z7_VTOTAL := aNewSz7[n,5]
		SZ7->Z7_QTD    := Val(nQtd_)
		SZ7->Z7_MESANO := Substr(MesAno(dDtaPgto),5,2) + Substr(MesAno(dDtaPgto),1,4)
		SZ7->Z7_DTAPGTO:= dDtaPgto
		SZ7->Z7_TIPO   := aNewSz7[n,8]
		SZ7->Z7_NSRH   := cNum_
		SZ7->Z7_ARQRET := StrZero(Val(cCodImp),10) 	
		SZ7->Z7_XRET   := "2"	 		
		
		If cSit__ == "D"  
			SZ7->Z7_FLAG   := "C"
		EndIf
            
		SZ7->(MsUnLock()) 							
	
Next

RestArea(aArea)
Return   

Static Function fGrvSZ7N()  

Local nPosX     
Local _Fil_   := _Mat_ := "" 
Local nQtd_   := 0     
Local cCod_   := ""      
Local cTipo__ := ""   
Local cNum_	  := ""      
Local cSit__  := ""   
Local cFlg__  := ""
Local aArea   := GetArea() 

dbSelectArea("SZ7")
dbSetOrder(1)      //Z7_FILIAL+Z7_MAT++Z7_COD+Z7_TIPO+Z7_DATA   

For n := 1 To Len(aFuncN_)  
	
	_Fil_ 		:= aFuncN_[n,1]
	_Mat_ 		:= aFuncN_[n,2] 
	cCod_ 		:= aFuncN_[n,6]
	nQtd_ 		:= Str(aFuncN_[n,3],2,0)  
	cTipo__		:= aFuncN_[n,8]  
	dDtaPgto 	:= aFuncN_[n,9]  
	cNum_		:= aFuncN_[n,10] 
	cFlg__  	:= aFuncN_[n,11] 
                   	
	If !(dbSeek(Alltrim(_Fil_+ _Mat_ + cCod_ + cTipo__ + DtoS(dDtaPgto))))
	 	
		Reclock("SZ7",.T.)	 
			SZ7->Z7_FLAG   := cFlg__
		    SZ7->Z7_FILIAL := _Fil_
			SZ7->Z7_MAT    := _Mat_
			SZ7->Z7_COD    := cCod_
			SZ7->Z7_DESC   := aFuncN_[n,7]
			SZ7->Z7_VUNIT  := aFuncN_[n,4]
			SZ7->Z7_VTOTAL := aFuncN_[n,5]
			SZ7->Z7_QTD    := Val(nQtd_)
			SZ7->Z7_MESANO := Substr(MesAno(dDtaPgto),5,2) + Substr(MesAno(dDtaPgto),1,4)
			SZ7->Z7_DTAPGTO:= dDtaPgto
			SZ7->Z7_TIPO   := aFuncN_[n,8]
			SZ7->Z7_NSRH   := cNum_
			SZ7->Z7_ARQRET := StrZero(Val(cCodImp),10)
			SZ7->Z7_XRET   := "2" 		 				            
		SZ7->(MsUnLock()) 							

	EndIf 
	
Next

RestArea(aArea)
Return

Static Function fFilVR_() 

Local cQuery_ := ""      
Local nPosX
Local aArea   := GetArea()    

If !_lJob
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Trabalha a Variavel cCatFun - ('M','H') ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	cCat := "("
	For nx := 1 to Len(cCategoria)
	   If Substr(cCategoria,nx,1) != "*"
		   If cCat == "("
	    	  cCat += "'"
		   Else
	    	  cCat += "','"
		   EndIF
		   cCat += Substr(cCategoria,nx,1)
		EndIF   
	Next
	cCat += "')"     
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Trabalha a Variavel cSitFol - (' ','A') ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	cSit := "("
	For nx := 1 to Len(cSitFol)
	   If Substr(cSitFol,nx,1) != "*"
		   If cSit == "("
	    	  cSit += "'"
		   Else
	    	  cSit += "','"
		   EndIF
		   cSit += Substr(cSitFol,nx,1)
		EndIF   
	Next
	cSit += "')"

EndIf

aFunc_ := {}

cQuery_ := ""
cQuery_ += " SELECT A.RA_FILIAL, A.RA_MAT, A.RA_ADMISSA, A.RA_TNOTRAB, C.R6_DESC DESCRIC, C.R6_VLRVR VALOR, A.RA_SITFOLH  FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("SR6") + " C "
cQuery_ += " WHERE 1=1 " 
cQuery_ += " AND A.RA_FILIAL = '" + cxfil_ + "' "
cQuery_ += " AND A.RA_MAT = '" + cxMat_ + "' "
cQuery_ += " AND A.RA_CC >= '" + cCcDe + "' AND A.RA_CC <= '" + cCcAte + "' "
cQuery_ += " AND A.RA_XOPTVR = 'S' " //SOMENTE QUEM TEM SIM NO CADASTRO DE FUNCIONARIO
cQuery_ += " AND A.RA_DEMISSA = ''  "
cQuery_ += " AND A.RA_TNOTRAB = C.R6_TURNO "
If !_lJob
	cQuery_ += " AND A.RA_CATFUNC IN" + cCat 
	cQuery_ += " AND A.RA_SITFOLH IN" + cSit   
EndIf
cQuery_ += " AND A.D_E_L_E_T_ <> '*' "
cQuery_ += " AND C.D_E_L_E_T_ <> '*' "
cQuery_ += " ORDER BY  RA_FILIAL, RA_MAT "
cQuery_ := CHANGEQUERY(cQuery_)   


If Select("SRANEW") > 0
   DbSelectArea("SRANEW")
   DbClosearea()
EndIf

TcQuery cQuery_ New alias "SRANEW"

While SRANEW->(!eof()) 	                   
		
		dxDta_ := STOD(SRANEW->RA_ADMISSA)                               
		
		//VALIDANDO SE A DATA DE SOLICITACAO DA SRH E INFERIOR A ADMISSAO
		If dxDta_ <= dDtaPgto
		
	   		If (nPOs := Ascan(aFunc_,{ |x| x[1]+x[2]+x[3] == SRANEW->RA_FILIAL + SRANEW->RA_MAT + SRANEW->RA_TNOTRAB })) = 0
			   	aAdd(aFunc_,{SRANEW->RA_FILIAL,SRANEW->RA_MAT,SRANEW->RA_TNOTRAB,SRANEW->DESCRIC,0,SRANEW->VALOR,999,CTOD(" /  /  "),SRANEW->RA_SITFOLH,"N" })
			    			                
			EndIf 
			
		EndIf
	
	SRANEW->(dbSkip())
EndDo 

If Select("SRANEW") > 0
   DbSelectArea("SRANEW")
   DbClosearea()
EndIf

RestArea(aArea)
Return                                                         

Static Function fFilVT_() 

Local cQry_ := ""
Local nPosX
Local nVlr__	:= 0
Local nDsc__	:= ""
Local aArea   := GetArea()    


If !_lJob

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Trabalha a Variavel cCatFun - ('M','H') ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	cCat := "("
	For nx := 1 to Len(cCategoria)
	   If Substr(cCategoria,nx,1) != "*"
		   If cCat == "("
	    	  cCat += "'"
		   Else
	    	  cCat += "','"
		   EndIF
		   cCat += Substr(cCategoria,nx,1)
		EndIF   
	Next
	cCat += "')"     
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Trabalha a Variavel cSitFol - (' ','A') ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	cSit := "("
	For nx := 1 to Len(cSitFol)
	   If Substr(cSitFol,nx,1) != "*"
		   If cSit == "("
	    	  cSit += "'"
		   Else
	    	  cSit += "','"
		   EndIF
		   cSit += Substr(cSitFol,nx,1)
		EndIF   
	Next
	cSit += "')"

EndIf

aFunc_ := {}

cQry_ := ""
cQry_ += " SELECT * FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("SM7") + " C "
cQry_ += " WHERE 1=1 " 
cQry_ += " AND A.RA_FILIAL = '" + cxfil_ + "' "
cQry_ += " AND A.RA_MAT = '" + cxMat_ + "' "
cQry_ += " AND A.RA_CC >= '" + cCcDe + "' AND A.RA_CC <= '" + cCcAte + "' "
cQry_ += " AND A.RA_DEMISSA = ''  "
cQry_ += " AND A.RA_XOPTVT = 'S' " //SOMENTE QUEM TEM SIM NO CADASTRO DE FUNCIONARIO
cQry_ += " AND C.M7_TPVALE = '0' " //SOMENTE TIPO VT
cQry_ += " AND A.RA_FILIAL = C.M7_FILIAL "
cQry_ += " AND A.RA_MAT = C.M7_MAT "
cQry_ += " AND A.D_E_L_E_T_ <> '*' "
cQry_ += " AND C.D_E_L_E_T_ <> '*' "
cQry_ += " ORDER BY  RA_FILIAL, RA_MAT "
cQry_ := CHANGEQUERY(cQry_)  

If Select("SRANEW") > 0
   DbSelectArea("SRANEW")
   DbClosearea()
EndIf

TcQuery cQry_ New alias "SRANEW"

While SRANEW->(!eof()) 	                   

		dxDta_ := CTOD("//")

		nVlr__	:= 0
		nVlr__	:= GETADVFVAL("SRN","RN_VUNIATU" ,XFILIAL("SRN") + SRANEW->M7_CODIGO)

		nDsc__	:= ""
		nDsc__	:= GETADVFVAL("SRN","RN_DESC" ,XFILIAL("SRN") + SRANEW->M7_CODIGO) 

   		If (nPOs := Ascan(aFunc_,{ |x| x[1]+x[2]+x[3] == SRANEW->RA_FILIAL + SRANEW->RA_MAT + SRANEW->M7_CODIGO })) = 0
		   	aAdd(aFunc_,{SRANEW->RA_FILIAL,SRANEW->RA_MAT,SRANEW->M7_CODIGO,nDsc__,0,nVlr__,999,CTOD(" /  /  "),SRANEW->RA_SITFOLH,"N" })  			                
			dxDta_ := STOD(SRANEW->RA_ADMISSA)
		EndIf
	
	SRANEW->(dbSkip())
EndDo 

If Select("SRANEW") > 0
   DbSelectArea("SRANEW")
   DbClosearea()
EndIf

RestArea(aArea)
Return

Static Function fAjRem_()        

Local cRem_ := ""  

	If _cTip == "2"
	 cRem_  := "\system\integracao\remessa\processadas\vr_env_"+dtos(date())+"01.txt"
	ElseIf _cTip == "1"
	 cRem_  := "\system\integracao\remessa\processadas\vt_env_"+dtos(date())+"01.txt"
	EndIf  
	
	//Processo 01 - Arquivo Movido para pasta PROCESSADAS com Sucesso
	fRename(cArqAtu,cRem_)  
	
	//Processo 02 - Arquivo Excluido da pasta REMESSA com Sucesso   
	fErase(cArqAtu)                                     
	
	//ATUALIZANDO O NOME DO ARQUIVO PARA ENVIO DE EMAIL.
	cName__ := AllTrim(Substr(cRem_+Space(100),1,100)) 		
	fEnvEmail__("2")

Return         

Static Function fEnvEmail__(cVrs_)

Local aArea__		:= GetArea()    
 Local lEnv_			:= .T.  
Local lArqNExst_     := .F.
Private cMailServer	:= GetMv("MV_RELSERV")
Private cMailConta 	:= GetMv("MV_RELACNT")
Private cMailSenha 	:= GetMv("MV_RELPSW")
Private cDestin_	:= GetMv("MV_XEMAIL")
Private cAssunto	:= "SRH (Remessa) - InterGrall x Protheus"
Private cMsg_		:= ""
Private nHora		:= Val(Substr(Time(),1,2))


If nHora >= 6 .And. nHora <= 12
	cMsg_ := "Bom Dia !" + CRLF + CRLF
ElseIf nHora >= 13 .And. nHora <= 18
	cMsg_ := "Boa Tarde !" + CRLF + CRLF
Else
	cMsg_ := "Boa Noite !" + CRLF + CRLF
EndiF                            

If cVrs_ == "2"
	
	cMsg_ += "Arquivo Lido -->> " + cName__ + CRLF
	cMsg_ += "Quantidade de Registros Processados -->> " + AllTrim(Str(nQtd__)) + CRLF 
	cMsg_ += "Data do Processamento -->> " + DtoC(date()) + CRLF 
	cMsg_ += "Hora do Processamento -->> " + Substr(Time(),1,8) + CRLF + CRLF + CRLF 

Else   

	If !File("\system\integracao\remessa\processadas\vr_env_" + dtos(date()) + "01.txt") .And. (_cTip=="2")   
		lArqNExst_ := .T.
	ElseIf !File("\system\integracao\remessa\processadas\vt_env_" + dtos(date()) + "01.txt") .And. (_cTip=="1")
		lArqNExst_ := .T.
	EndIf
    
    If (SUBSTR(Time(),1,8) > "08:30:00") .AND. (SUBSTR(Time(),1,8) < "08:30:30") .And. lArqNExst_
   		cMsg_ += "ERRO: Arquivo nao disponivel no caminho -> (\system\integracao\remessa\) " + CRLF + CRLF+ CRLF
   	Else
   		lEnv_ := .F.     
   	EndIf
   
EndIf

cMsg_ += "EMAIL ENVIADO AUTOMATICAMENTE PELO SISTEMA PROTHEUS. POR FAVOR, NAO RESPONDER !"

If lEnv_
	//Funcao responsavel por encaminhar os Emails
	GpeMail(cAssunto,cMsg_,cDestin_)
EndIf


RestArea(aArea__)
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
