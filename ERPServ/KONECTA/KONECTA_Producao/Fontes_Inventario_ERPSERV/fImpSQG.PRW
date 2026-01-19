#INCLUDE "protheus.ch"   
#INCLUDE "RWMAKE.CH"
#Include "TOPCONN.CH" 

User Function fImpSQG()

@ 0,0   TO 160,330 DIALOG oDlg1 TITLE "Integracao/Admissao"
@ 05,5  TO 050,160  
@ 15,15 SAY "Este programa ira atualizar o cadastro de curriculo " // Size 105,13
@ 30,15 SAY "para futuras Admissoes.   "  Size 105,13
* 070,020 BMPBUTTON TYPE 05 ACTION Pergunte(cPerg,.t.)
@ 065,060 BMPBUTTON TYPE 1 ACTION Proc__()
@ 065,095 BMPBUTTON TYPE 2 ACTION Close(oDlg1)
ACTIVATE DIALOG oDlg1 CENTERED                                
Return


STATIC FUNCTION Proc__()           

Processa({|| Proc__x()})
Close(oDlg1)
Return
                                                        
Static Function Proc__x()   

Local hij	 			:= 0 
Private aFunc_ 	   		:= {}  
Private __cEDILinTxt 	:= "" 
Private cArqAtu 		:= "C:\TEMP\PRE_ADMISSAO.TXT"
Private _aSrFH			:= {} 
Private aArqTxt			:= {} 
Private aerro__			:= {}
Private nSeqx  			:= 0    
Private lCtt__			:= .F.    
Private cCC__			:= ""
Private lSr6__			:= .F.    
Private cTurn__			:= ""  
Private lSrj__			:= .F.    
Private cFunc__			:= ""  
Private cCpf__			:= ""
Private lCpf__			:= .F.
Private lMnp__			:= .F.
Private cCodMnp__	    := ""  
Private cDescMnp__	    := "" 
Private cEstMnp__		:= ""
Private lMpN__			:= .F.
Private cCodMpN__	    := ""  
Private cDescMpN__	    := ""
Private cEstMpN__		:= ""
Private cSind__			:= ""
Private cxEsca_			:= ""
Private lSind__			:= .F.


FT_FUSE(cArqAtu) 
ProcRegua(FT_FLASTREC()) 
FT_FGOTOP() 

While !FT_FEOF()
	
		IncProc()
		  
		__cEDILinTxt 	:= ""
		aArqTxt			:= {}		
		
		__cEDILinTxt 	:= FT_FREADLN()
		__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,";;",";     ;"))
		__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,";;",";     ;"))
		__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,";;",";     ;"))
		__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,":","."))
		__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,",","."))   
		__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,"/",""))   
		
		If Len(AllTrim(__cEDILinTxt)) > 0
		
			aArqTxt := Separa(__cEDILinTxt , ';' ) 
		
			If Len(aArqTxt) >= 101
				aAdD(aFunc_,{aArqTxt[1],;
							aArqTxt[2],;
							aArqTxt[3],;
							aArqTxt[4],;
							aArqTxt[5],;
							aArqTxt[6],;
							aArqTxt[7],;
							aArqTxt[8],;
							aArqTxt[9],;
							aArqTxt[10],;
							aArqTxt[11],;
							aArqTxt[12],;
							aArqTxt[13],;
							aArqTxt[14],;
							aArqTxt[15],;
							aArqTxt[16],;
							aArqTxt[17],;
							aArqTxt[18],;
							aArqTxt[19],;
							aArqTxt[20],;
							aArqTxt[21],;
							aArqTxt[22],;
							aArqTxt[23],;
							aArqTxt[24],;
							aArqTxt[25],;
							aArqTxt[26],;
							aArqTxt[27],;
							aArqTxt[28],;
							aArqTxt[29],;
							aArqTxt[30],;
							aArqTxt[31],;
							aArqTxt[32],;
							aArqTxt[33],;
							aArqTxt[34],;
							aArqTxt[35],;
							aArqTxt[36],;
							aArqTxt[37],;
							aArqTxt[38],;
							aArqTxt[39],;
							aArqTxt[40],;
							aArqTxt[41],;
							aArqTxt[42],;
							aArqTxt[43],;
							aArqTxt[44],;
							aArqTxt[45],;
							aArqTxt[46],;
							aArqTxt[47],;
							aArqTxt[48],;
							aArqTxt[49],;
							aArqTxt[50],;
							aArqTxt[51],;
							aArqTxt[52],;
							aArqTxt[53],;
							aArqTxt[54],;
							aArqTxt[55],;
							aArqTxt[56],;
							aArqTxt[57],;
							aArqTxt[58],;
							aArqTxt[59],;
							aArqTxt[60],;
							aArqTxt[61],;
							aArqTxt[62],;
							aArqTxt[63],;
							aArqTxt[64],;
							aArqTxt[65],;
							aArqTxt[66],;
							aArqTxt[67],;
							aArqTxt[68],;
							aArqTxt[69],;
							aArqTxt[70],;
							aArqTxt[71],;
							aArqTxt[72],;
							aArqTxt[73],;
							aArqTxt[74],;
							aArqTxt[75],;
							aArqTxt[76],;
							aArqTxt[77],;
							aArqTxt[78],;
							aArqTxt[79],;
							aArqTxt[80],;
							aArqTxt[81],;
							aArqTxt[82],;
							aArqTxt[83],;
							aArqTxt[84],;
							aArqTxt[85],;
							aArqTxt[86],;
							aArqTxt[87],;
							aArqTxt[88],;
							aArqTxt[89],;
							aArqTxt[90],;
							aArqTxt[91],;
							aArqTxt[92],;
							aArqTxt[93],;
							aArqTxt[94],;
							aArqTxt[95],;
							aArqTxt[96],;
							aArqTxt[97],;
							aArqTxt[98],;
							aArqTxt[99],;
							aArqTxt[100],;
							aArqTxt[101]})

			EndIf

		EndIf

	FT_FSKIP()   
EndDo
FT_FUSE()

If Len(aFunc_) > 0       

//CARREGANDO SEQUENCIAL DA TABELA SQG
fPsqCd_()

	
dbSelectArea("SQG")
dbGoTop()
dbSetOrder(1)

For hij:= 1 To Len(aFunc_) 

nSeqx++     

//VALIDANDO CPF
lCpf__  := .F.
cCpf__	:= ""
cCpf__	:= AllTrim(aFunc_[HIJ,54])  
If Empty(cCpf__)
	aADd(aErro__,{AllTrim(aFunc_[HIJ,54]),AllTrim(aFunc_[HIJ,3]),"","CPF SEM CONTEUDO!"})
	Loop
Else
	fVldCpf__()
EndIf
	
//VALIDANDO CENTRO DE CUSTO 
lCtt__  := .F.
cCC__	:= ""
cCC__	:= AllTrim(aFunc_[HIJ,18]) 
If Empty(cCC__)
	aADd(aErro__,{AllTrim(aFunc_[HIJ,54]),AllTrim(aFunc_[HIJ,3]),"","CENTRO DE CUSTO SEM CONTEUDO!"})
	Loop
Else
	fVldCC__()
EndIf 

//VALIDANDO CENTRO DE CUSTO 
cSind__			:= ""
lSind__			:= .F.
cSind__			:= AllTrim(aFunc_[HIJ,46]) 
If Empty(cSind__)
	aADd(aErro__,{AllTrim(aFunc_[HIJ,54]),AllTrim(aFunc_[HIJ,3]),"","CODIGO SINDICATO SEM CONTEUDO!"})
	Loop
Else
	fVldSind__()
EndIf 


//VALIDANDO TURNO DE TRABAHO   
lSr6__  := .F.
cTurn__	:= ""                    
cTurn__	:= AllTrim(aFunc_[HIJ,29])
If Empty(cTurn__)
	aADd(aErro__,{AllTrim(aFunc_[HIJ,54]),AllTrim(aFunc_[HIJ,3]),"","TURNO SEM CONTEUDO!"})
	Loop
Else                    
	fVldTrn__()       
EndIf

//VALIDANDO O CODIGO DA FUNCAO 
lSrj__   := .F.
cFunc__	 := ""
cFunc__	 :=  AllTrim(aFunc_[HIJ,42])  
If Empty(cFunc__)
	aADd(aErro__,{AllTrim(aFunc_[HIJ,54]),AllTrim(aFunc_[HIJ,3]),"","CODIGO FUNCAO SEM CONTEUDO!"})
	Loop
Else   
	fVldFunc__()   
EndIf

//VALIDANDO O CODIGO DE MUNICIPIO   
lMnp__		 := .F.
cEstMnp__	 := ""
cCodMnp__	 := ""
cDescMnp__	 := ""
cEstMnp__	 := AllTrim(aFunc_[HIJ,83]) 
cCodMnp__    := AllTrim(aFunc_[HIJ,84])
If Empty(cCodMnp__)
	aADd(aErro__,{AllTrim(aFunc_[HIJ,54]),AllTrim(aFunc_[HIJ,3]),"","CODIGO MUNICIPIO SEM CONTEUDO!"})
	Loop
Else  
	fVldMnp__()  
EndIf

//VALIDANDO O CODIGO DE MUNICIPIO NASCIMENTO  
lMpN__		 := .F.
cEstMpN__	 := ""
cCodMpN__	 := ""
cDescMpN__	 := ""
cEstMpN__	 := AllTrim(aFunc_[HIJ,13]) 
cCodMpN__    := AllTrim(aFunc_[HIJ,14])
If Empty(cCodMpN__)
	aADd(aErro__,{AllTrim(aFunc_[HIJ,54]),AllTrim(aFunc_[HIJ,3]),"","CODIGO MUNICIPIO NASCIMENTO SEM CONTEUDO!"})
	Loop
Else   
	fVldMpN__()
EndIf
    
 //SOMENTE GRAVA O NOVO REGISTRO SE OS CODIGOS ESTIVEREM CORRETOS
If lCtt__ .And. lSr6__ .And. lSrj__ .And. lMnp__ .And. lMpN__ .And. lSind__ .And. !lCpf__
    
    //FILIAL + CODIGO
	If !SQG->(DbSeek(Space(02) + StrZero(nSeqx,6)))
	 
	   	SQG->(RecLock("SQG",.T.))
	   	
			SQG->QG_FILIAL	:= StrZero(Val(AllTrim(aFunc_[HIJ,1])),2)
			SQG->QG_MAT     := AllTrim(aFunc_[HIJ,2])
			SQG->QG_CURRIC	:= AllTrim(StrZero(nSeqx,6))
			SQG->QG_NOME	:= AllTrim(aFunc_[HIJ,3])  
			SQG->QG_NOMECMP	:= AllTrim(aFunc_[HIJ,3]) 
			SQG->QG_XNOMESO	:= AllTrim(aFunc_[HIJ,91])
			SQG->QG_ENDEREC := AllTrim(aFunc_[HIJ,79])  
			SQG->QG_NUMENDE := AllTrim(aFunc_[HIJ,80])  
			SQG->QG_COMPLEM := AllTrim(aFunc_[HIJ,81])  
			SQG->QG_BAIRRO  := AllTrim(aFunc_[HIJ,82])  
			SQG->QG_MUNICIP := AllTrim(aFunc_[HIJ,85])  
			SQG->QG_ESTADO  := AllTrim(aFunc_[HIJ,83])  
			SQG->QG_CEP	    := AllTrim(aFunc_[HIJ,86])  
			SQG->QG_FONE    := AllTrim(aFunc_[HIJ,88])
		    SQG->QG_FONECEL := AllTrim(aFunc_[HIJ,90])
		    SQG->QG_EMAIL   := AllTrim(aFunc_[HIJ,17])
			SQG->QG_RG		:= AllTrim(aFunc_[HIJ,56]) 
		    SQG->QG_DTRGEXP := STOD(AllTrim(aFunc_[HIJ,57]))
		    SQG->QG_RGUF	:= AllTrim(aFunc_[HIJ,58]) 		    
		    SQG->QG_RGORG   := Substr(AllTrim(aFunc_[HIJ,60]),1,3)
		    SQG->QG_RGEXP   := AllTrim(aFunc_[HIJ,60])
		    SQG->QG_ORGEMRG := AllTrim(aFunc_[HIJ,60])		      
		    SQG->QG_CIC		:= cCpf__
		    SQG->QG_NUMCP   := Substr(cCpf__,1,7) //AllTrim(aFunc_[HIJ,62])   
		    SQG->QG_SERCP   := '0' + Right(cCpf__,4) //AllTrim(aFunc_[HIJ,63])
	        SQG->QG_UFCP    := AllTrim(aFunc_[HIJ,64])
	        SQG->QG_DTCPEXP := STOD(AllTrim(aFunc_[HIJ,57])) //STOD(AllTrim(aFunc_[HIJ,65]))
		    SQG->QG_TITULOE	:= AllTrim(aFunc_[HIJ,72])
		    SQG->QG_ZONASEC := AllTrim(aFunc_[HIJ,73]) 
		    SQG->QG_SECAO   := AllTrim(aFunc_[HIJ,74])
		    SQG->QG_PAI		:= AllTrim(aFunc_[HIJ,5])
			SQG->QG_MAE		:= AllTrim(aFunc_[HIJ,4]) 
			SQG->QG_GRINRAI := AllTrim(aFunc_[HIJ,16]) 
			SQG->QG_SEXO    := AllTrim(aFunc_[HIJ,6]) 
			SQG->QG_ESTCIV  := AllTrim(aFunc_[HIJ,9])     
			SQG->QG_NATURAL := AllTrim(aFunc_[HIJ,13])  
			SQG->QG_NACIONA := AllTrim(aFunc_[HIJ,11])  
			SQG->QG_DTNASC  := STOD(AllTrim(aFunc_[HIJ,8]))
			SQG->QG_ADMISSA := STOD(AllTrim(aFunc_[HIJ,20]))
			SQG->QG_VCTOEXP := STOD(AllTrim(aFunc_[HIJ,23]))
			SQG->QG_VCTEXP2 := STOD(AllTrim(aFunc_[HIJ,24]))
			SQG->QG_CODFUNC := cFunc__
			SQG->QG_PIS     := AllTrim(aFunc_[HIJ,55])     
			SQG->QG_TNOTRAB := cTurn__
			SQG->QG_BCDEPSA := AllTrim(aFunc_[HIJ,32])     
			SQG->QG_CTDEPSA := AllTrim(aFunc_[HIJ,34])     
			SQG->QG_PROCES  := "00001"
			SQG->QG_HRSMES	:= Val(AllTrim(aFunc_[HIJ,36]))
			SQG->QG_HRSEMAN := Val(AllTrim(aFunc_[HIJ,37])) 
			SQG->QG_HRSDIA  := Val(AllTrim(aFunc_[HIJ,38])) 
			SQG->QG_SALARIO := Val(AllTrim(aFunc_[HIJ,43]))
			SQG->QG_ANTEAUM := Val(AllTrim(aFunc_[HIJ,43]))
			SQG->QG_CATFUNC := 'M' //AllTrim(aFunc_[HIJ,40])     
			SQG->QG_TIPOPGT := 'M'
			//SQG->QG_CATEFD  := AllTrim(aFunc_[HIJ,41])     
			SQG->QG_CATEFD  := '101'
			SQG->QG_REGRA   := '11'
			SQG->QG_SEQTURN := '01' 
			SQG->QG_CODMUN  := cCodMnp__
			SQG->QG_CODMUNN := cCodMpN__
			SQG->QG_MUNNASC := cDescMpN__   
			SQG->QG_CC      := cCC__        
			SQG->QG_SITUAC  := '001'
			SQG->QG_RACACOR := AllTrim(aFunc_[HIJ,7]) 
			SQG->QG_CPAISOR := AllTrim(aFunc_[HIJ,10]) 
			SQG->QG_SINDICA := AllTrim(aFunc_[HIJ,46])  
			SQG->QG_PGCTSIN := AllTrim(aFunc_[HIJ,47])  
			SQG->QG_PERCADT := Val(AllTrim(aFunc_[HIJ,44]))			
			SQG->QG_NUMCELU := AllTrim(aFunc_[HIJ,90])
			SQG->QG_TELEFON := AllTrim(aFunc_[HIJ,88])
			SQG->QG_DDDCELU := AllTrim(aFunc_[HIJ,89])
			SQG->QG_DDDFONE := AllTrim(aFunc_[HIJ,87])
			SQG->QG_RESERVI := AllTrim(aFunc_[HIJ,93])
			SQG->QG_XTPDEFF := AllTrim(aFunc_[HIJ,96])
			SQG->QG_XDIRETO := AllTrim(aFunc_[HIJ,97])
			SQG->QG_XLOCAL  := AllTrim(aFunc_[HIJ,98])
			SQG->QG_XAREA   := AllTrim(aFunc_[HIJ,19])
			SQG->QG_XSUS    := AllTrim(aFunc_[HIJ,101])

			cxEsca_	:= ""
			cxEsca_	:= GETADVFVAL("SR6","R6_XCDESCA",XFILIAL("SR6") + AllTrim(cTurn__)) 

			IF cxEsca_ == "1"
				SQG->QG_COMPSAB := "1"
			else
				SQG->QG_COMPSAB := "2"
			EndIf

		SQG->(MsUnlock())
		
	EndIf

Else
    
	If !lCtt__
		aADd(aErro__,{AllTrim(aFunc_[HIJ,54]),AllTrim(aFunc_[HIJ,3]),cCC__,"CODIGO DE CENTRO DE CUSTO INVALIDO!"})
	EndIf
	
	If !lSr6__
		aADd(aErro__,{AllTrim(aFunc_[HIJ,54]),AllTrim(aFunc_[HIJ,3]),cTurn__,"CODIGO DE TURNO DE TRABALHO INVALIDO!"})
	EndIf	
           
	If !lSind__
		aADd(aErro__,{AllTrim(aFunc_[HIJ,54]),AllTrim(aFunc_[HIJ,3]),cTurn__,"CODIGO DO SINDICATO INVALIDO!"})
	EndIf	

	If !lSrj__
		aADd(aErro__,{AllTrim(aFunc_[HIJ,54]),AllTrim(aFunc_[HIJ,3]),cFunc__,"CODIGO DE FUNCAO INVALIDO!"})
	EndIf	
	
	If lCpf__
		aADd(aErro__,{AllTrim(aFunc_[HIJ,54]),AllTrim(aFunc_[HIJ,3]),cCpf__,"CPF JA EXISTE NO CADASTRO!"})
	EndIf  
	
	If !lMnp__ 
		aADd(aErro__,{AllTrim(aFunc_[HIJ,54]),AllTrim(aFunc_[HIJ,3]),cCodMnp__,"CODIGO DO MUNICIPIO INVALIDO!"})
	EndIf 
	
	If !lMpN__ 
		aADd(aErro__,{AllTrim(aFunc_[HIJ,54]),AllTrim(aFunc_[HIJ,3]),cCodMnp__,"CODIGO DO MUNICIPIO NASCIMENTO INVALIDO!"})
	EndIf
	
EndIf

Next   

EndIf

//GRAVANDO ARQUIVO DE LOG DE ERRO
fGrvlg_()
Aviso("Atencao","Rotina concluida")
    
Return  

//PESQUISANDO O CODIGO SEQUENCIAL
Static Function fPsqCd_()

Local cQuery := ""

cQuery  := "SELECT MAX(QG_CURRIC) COD_SEQ FROM " + RetSqlName("SQG")
cQuery  += " WHERE D_E_L_E_T_ <> '*' "
cQuery  := ChangeQuery(cQuery)
	
TcQuery cQuery New alias "TMPSRA"   

DbSelectArea("TMPSRA")      
While !Eof()  
		nSeqx := Val(TMPSRA->COD_SEQ)
   	DbSkip()	
EndDO 
	   
If Select("TMPSRA") > 0
   TMPSRA->(DbCloseArea())
EndIF 
		
Return                              

//VALIDANDO O DUPLICIDADE CPF
Static Function fVldCpf__()

Local cQuery := ""

lCpf__	:= .F.
cQuery  := "SELECT * FROM " + RetSqlName("SQG")
cQuery  += " WHERE D_E_L_E_T_ <> '*' "         
cQuery  += " AND QG_CIC = '" + cCpf__ + "' "
cQuery  := ChangeQuery(cQuery)
	
TcQuery cQuery New alias "TMPXSQG"   

DbSelectArea("TMPXSQG")      
While !Eof()  
		lCpf__	:= .T.
   	DbSkip()	
EndDO 
	   
If Select("TMPXSQG") > 0
   TMPXSQG->(DbCloseArea())
EndIF 
		
Return 

//VALIDANDO O CODIGO DE CENTRO DE CUSTO
Static Function fVldCC__()

Local cQuery := ""

lCtt__	:= .F.
cQuery  := "SELECT * FROM " + RetSqlName("CTT")
cQuery  += " WHERE D_E_L_E_T_ <> '*' "         
cQuery  += " AND CTT_CUSTO = '" + cCC__ + "' "
cQuery  := ChangeQuery(cQuery)
	
TcQuery cQuery New alias "TMPXCTT"   

DbSelectArea("TMPXCTT")      
While !Eof()  
		lCtt__	:= .T.
   	DbSkip()	
EndDO 
	   
If Select("TMPXCTT") > 0
   TMPXCTT->(DbCloseArea())
EndIF 
		
Return 

//VALIDANDO O CODIGO DE SINDICATO
Static Function fVldSind__()

Local cQuery := ""
                
lSind__	:= .F.
cQuery  := "SELECT * FROM " + RetSqlName("RCE")
cQuery  += " WHERE D_E_L_E_T_ <> '*' "         
cQuery  += " AND RCE_CODIGO = '" + cSind__ + "' "
cQuery  := ChangeQuery(cQuery)
	
TcQuery cQuery New alias "TMPXRCE"   

DbSelectArea("TMPXRCE")      
While !Eof()  
		lSind__	:= .T.
   	DbSkip()	
EndDO 
	   
If Select("TMPXRCE") > 0
   TMPXRCE->(DbCloseArea())
EndIF 
		
Return 


//VALIDANDO O CODIGO DE TURNO DE TRABALHO
Static Function fVldTrn__()

Local cQuery := ""

lSr6__	:= .F.
cQuery  := "SELECT * FROM " + RetSqlName("SR6")
cQuery  += " WHERE D_E_L_E_T_ <> '*' "         
cQuery  += " AND R6_TURNO = '" + cTurn__ + "' "
cQuery  := ChangeQuery(cQuery)
	
TcQuery cQuery New alias "TMPXSR6"   

DbSelectArea("TMPXSR6")      
While !Eof()  
		lSr6__	:= .T.
   	DbSkip()	
EndDO 
	   
If Select("TMPXSR6") > 0
   TMPXSR6->(DbCloseArea())
EndIF 
		
Return 

//VALIDANDO O CODIGO DE FUNCAO
Static Function fVldFunc__()

Local cQuery := ""

lSrJ__	:= .F.
cQuery  := "SELECT * FROM " + RetSqlName("SRJ")
cQuery  += " WHERE D_E_L_E_T_ <> '*' "         
cQuery  += " AND RJ_FUNCAO = '" + cFunc__ + "' "
cQuery  := ChangeQuery(cQuery)
	
TcQuery cQuery New alias "TMPXSRJ"   

DbSelectArea("TMPXSRJ")      
While !Eof()  
		lSrJ__	:= .T.
   	DbSkip()	
EndDO 
	   
If Select("TMPXSRJ") > 0
   TMPXSRJ->(DbCloseArea())
EndIF 
		
Return 

//VALIDANDO O CODIGO DE MUNICIPIO
Static Function fVldMnp__()

Local cQuery := ""

lMnp__	:= .F.
cQuery  := "SELECT * FROM " + RetSqlName("CC2")
cQuery  += " WHERE D_E_L_E_T_ <> '*' "         
cQuery  += " AND CC2_EST = '" + cEstMnp__ + "' "
cQuery  += " AND CC2_CODMUN = '" + cCodMnp__ + "' "
cQuery  := ChangeQuery(cQuery)
	
TcQuery cQuery New alias "TMPXCC2"   

DbSelectArea("TMPXCC2")      
While !Eof()  
		lMnp__		:= .T.    
		cDescMnp__  := AllTrim(TMPXCC2->CC2_MUN)
   	DbSkip()	
EndDO 
	   
If Select("TMPXCC2") > 0
   TMPXCC2->(DbCloseArea())
EndIF 
		
Return 
           
//VALIDANDO O CODIGO DE MUNICIPIO NASCIMENTO
Static Function fVldMpN__()

Local cQuery := ""

lMpN__	:= .F.
cQuery  := "SELECT * FROM " + RetSqlName("CC2")
cQuery  += " WHERE D_E_L_E_T_ <> '*' "         
cQuery  += " AND CC2_EST = '" + cEstMpN__ + "' "
cQuery  += " AND CC2_CODMUN = '" + cCodMpN__ + "' "
cQuery  := ChangeQuery(cQuery)
	
TcQuery cQuery New alias "TMPXCC2N"   

DbSelectArea("TMPXCC2N")      
While !Eof()  
		lMpN__		:= .T.    
		cDescMpN__  := AllTrim(TMPXCC2N->CC2_MUN)
   	DbSkip()	
EndDO 
	   
If Select("TMPXCC2N") > 0
   TMPXCC2N->(DbCloseArea())
EndIF 
		
Return 

Static Function fGrvlg_()

Local xxxx		:= 0 
Local cPathArq 	:= "C:\TEMP\LOG_ERRO_ADMISSAO.TXT"
Local cConteudo := ""     
Local nRet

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

For xxxx := 1 To Len(aErro__)
	
	cConteudo := ""    
	cConteudo := aErro__[xxxx,1] + ";"
	cConteudo += aErro__[xxxx,2] + ";"
	cConteudo += aErro__[xxxx,3] + ";"
	cConteudo += aErro__[xxxx,4] 	

	Fwrite(nHandle,cConteudo+CHR(13)+CHR(10))

Next

Fclose(nHandle)
Return
