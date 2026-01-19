#INCLUDE "RWMAKE.CH"
#INCLUDE "FONT.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "TOPCONN.CH"


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ EGPEB01_VT ³ Autor ³ Equipe Microsiga - RH ³ Data ³ 99.99.99 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function ARQVR()    

Local nOpca := 0
Local aRegs	:={}

Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia
cPerg := Substr("3GPEBENX"+Space(10),1,10)
cCadastro := OemToAnsi("Gera Arquivo para VR") 

aAdd(aRegs,{cPerg,"01","Data De        ?","","","mv_chl","D",008,0,0,"G","NaoVazio","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","Data Ate       ?","","","mv_chl","D",008,0,0,"G","NaoVazio","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"03","Data Credito   ?","","","mv_chl","D",008,0,0,"G","NaoVazio","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"04","Filial De      ?","","","mv_chc","C",002,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
Aadd(aRegs,{cPerg,"05","Filial Ate     ?","","","mv_chd","C",002,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
Aadd(aRegs,{cPerg,"06","Matricula De   ?","","","mv_che","C",006,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SRA"})
Aadd(aRegs,{cPerg,"07","Matricula Ate  ?","","","mv_chf","C",006,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SRA"})
Aadd(aRegs,{cPerg,"08","Categorias     ?","","","mv_chg","C",012,0,0,"G","fCategoria","mv_par08","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"09","Beneficio      ?","","","mv_chn","N",001,0,0,"C","","mv_par09","1 - VT","","","","","2 - VR","","","","","3 - VA","","","",""})
aAdd(aRegs,{cPerg,'10','Caminho Arq    ?','','','mv_chh','C',030,0,0,'G','','mv_par10','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'11','Gera BUM                ?','','','irl_03','N',01,0,0,'C','           ','mv_par11','Sim            ','','','','','Nao          ','','','','','             ','','','','','              ','','','','','               ','','','','    ','','',''})

ValidPerg(aRegs,cPerg)

Pergunte(cPerg,.F.)

AADD(aSays,OemToAnsi("Esta rotina gera arquivo para compra de beneficios pelo fornecedor VR") )   

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpca == 1
	MsAguarde({|lEnd| fProcArq(@lEnd)},"Processando ...","Gerando arquivo...",.T.)
Endif

Return

******************************                
Static Function fProcArq(lEnd)
******************************     
   
Private nRet			:= 0    
Private nLinha			:= 0    
Private cTexto 			:= ""   
Private nCodLoc_		:= ""
Private cQrySZ4			:= ""
Private cQryCTT			:= ""
Private cQrySRA			:= ""
Private cCategoria 		:= mv_par08         
Private aDadosEmp  		:= {}    
Private cCNPJ__			:= ""  
Private nDVTSRH 		:= 0   
Private _MesAno_   		:= StrZero(Month(mv_par01),2) + Str(Year(mv_par01),4)    
Private aFuncsVT_		:= {}             
Private lGerBUM__   	:= .T.
Private lVTNorm__		:= .T.
Private lBum__			:= If (mv_par11==1,.T.,.F.)
Private nTotVr__		:= 0 


If MV_PAR09 == 3
	MsgAlert("Este tipo de beneficio nao se encontra disponivel para geracao !")
	Return
EndIf

fCarEmp_(@aDadosEmp) // Carrega o SIGAMAT  

cCat := "("
For n := 1 to Len(allTrim(cCategoria))
    cCat += "'"+Substr(cCategoria,n,1) +"'"  
    If n <> Len(allTrim(cCategoria))
          cCat += ","
    EndIF
Next 
cCat += ")"

IF cCat = "()"
   Alert('Nao foi selecionada nenhuma Categoria')
   Return nil
ENDIF

cDiretorio := Alltrim(mv_par10)

If File(cDiretorio)
	nRet:= Aviso("Atencao","Arquivo ja existe, continua ?",{"SIM","NAO"})
EndIf
                
If nRet = 2   // 1 = SIM 2 = NAO
   Return Nil
EndIF

nHandle := FCREATE(cDiretorio)
 
IF Ferror() # 0 .AND. nHandle = -1
   cMsg := "Erro de abertura, codigo DOS:" + STR(FERROR(),2) 
   Aviso( "Atencao", cMsg, { "OK" } ) 
   Return
EndIF  

// REGISTRO DE CABECALHO
MsAguarde({|lEnd| fCabec(@lEnd)},"Carregando...","Gerando o registo de cabecalho...",.T.)

// REGISTRO DE ENDERECOS
MsAguarde({|lEnd| fRegEnd(@lEnd)},"Carregando...","Gerando o registo de enderecos...",.T.)

// REGISTRO DE CENTRO DE CUSTO
MsAguarde({|lEnd| fRegCC(@lEnd)},"Carregando...","Gerando o registo de centro de custo...",.T.)     

If MV_PAR09 == 2

	// REGISTRO DE FUNCIONARIO - VR
	MsAguarde({|lEnd| fFuncVR(@lEnd)},"Carregando...","Gerando o registo de funcionarios...",.T.)    

	// REGISTRO DE TIPO DE BENEFICIO - VR
	MsAguarde({|lEnd| fTipoVR(@lEnd)},"Carregando...","Gerando o registo de tipo de VR ...",.T.)   
	
	// REGISTRO DE BENEFICIO - VR
	MsAguarde({|lEnd| fBenefVr(@lEnd)},"Carregando...","Gerando o registo de beneficio VR...",.T.)   	 

Else   

	// VALIDANDO GERACAO DEVIDO AO BUM
	MsAguarde({|lEnd| fVTBUM_(@lEnd)},"Selecionando...","Filtrando funcionarios para geracao de beneficio VT...",.T.)
	
	// REGISTRO 30 - FUNCIONARIO - VT
	MsAguarde({|lEnd| fFuncVT(@lEnd)},"Carregando...","Gerando o registo de funcionarios...",.T.) 
	
	// REGISTRO 31 - ENDERECO VT
	MsAguarde({|lEnd| fEndVT(@lEnd)},"Carregando...","Gerando o registo de Endereco VT...",.T.) 
	                        
	// REGISTRO 32 - DADOS VT
	MsAguarde({|lEnd| fDdsVT(@lEnd)},"Carregando...","Gerando o registo de Dados VT...",.T.) 	
	
	// REGISTRO 51 - TIPO DE BENEFICIO - VT
	MsAguarde({|lEnd| fTipoVT(@lEnd)},"Carregando...","Gerando o registo de Tipo de VT ...",.T.)  
	
	// REGISTRO 61 - BENEFICIO - VT
	MsAguarde({|lEnd| fBenefVT(@lEnd)},"Carregando...","Gerando o registo de Beneficio VT...",.T.)

EndIf

// REGISTRO DE RODAPE
MsAguarde({|lEnd| fRodape(@lEnd)},"Carregando...","Gerando o registo de rodape...",.T.)   	 

Return

****************************************
*** Gravacao do Registro - CABEÇALHO *** 
****************************************
Static Function fCabec(lEnd)              
  
  SM0->(DbSetOrder(1))
  SM0->(DbSeek(cEmpAnt))     
  nLinha := (nLinha+1)
  
  cTexto := "00" 
  If MV_PAR09 == 2
	  cTexto += "011"   
  Else
  	  cTexto += "010"   
  EndIf
  cTexto += cCNPJ__
  cTexto += Padr(SM0->M0_NOMECOM,40)
  cTexto += Space(282) 	           	
  cTexto += StrZero(nLinha,9)
  cTexto += Chr(13)+Chr(10)                   
  fWrite(nHandle,cTexto) 

Return


****************************************
*** Gravacao do Registro - ENDEREÇOS ***
****************************************
Static Function fRegEnd(lEnd)

Local n := 0

	For n := 1 To 5
  	       	
	  	nLinha := (nLinha+1) 
		  	
		cTexto := "10"
		cTexto += cCNPJ__
		cTexto += StrZero(n,30)
		cTexto += Padr("URANET PROJETOS E SISTEMAS LTDA",80)
		cTexto += Padr("RUA",20)
		cTexto += Padr(StrTran(Substr(aDadosEmp[1,4],1,at(',',aDadosEmp[1,4])),",",""),40)
		cTexto += "000377"  
		cTexto += Substr("4 ANDAR" + SPACE(20),1,20)
		cTexto += Padr(aDadosEmp[1,06],30)
		cTexto += Padr(aDadosEmp[1,8],30)
		cTexto += Padr(aDadosEmp[1,9],2)
		cTexto += Padr(aDadosEmp[1,10],8)
		cTexto += Padr(aDadosEmp[1,3],30)
		cTexto += Space(29)
		cTexto += StrZero(nLinha,9)
		  		  	
		cTexto += Chr(13)+Chr(10)                   
		fWrite(nHandle,cTexto)  		
  	
  	Next

Return  

                                                                       
**********************************************
*** Gravacao do Registro - CENTRO DE CUSTO ***
**********************************************
Static Function fRegCC(lEnd)

  cQryCTT := " SELECT DISTINCT(CTT_CUSTO), CTT_CUSTO, CTT_DESC01 FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("CTT") + " B "
  cQryCTT += " WHERE A.D_E_L_E_T_ <> '*' AND B.D_E_L_E_T_ <> '*' "                         
  cQryCTT += " AND A.RA_FILIAL >= '" + MV_PAR04 + "' AND A.RA_FILIAL <= '" + MV_PAR05 + "'"
  cQryCTT += " AND A.RA_MAT >= '" + MV_PAR06 + "' AND A.RA_MAT <= '" + MV_PAR07 + "'"
  cQryCTT += " AND A.RA_DEMISSA = '' "
  cQryCTT += " AND A.RA_RESCRAI <> '30' AND A.RA_RESCRAI <> '31' "
  cQryCTT += " AND RA_CATFUNC IN " + cCat	
  cQryCTT += " AND A.RA_CC = B.CTT_CUSTO "
  cQryCTT += " ORDER BY B.CTT_CUSTO "
  cQryCTT := ChangeQuery(cQryCTT)	  		
			
  If Select("CTTNEW") > 0
	dbSelectArea("CTTNEW")
	dbCloseArea("CTTNEW")
  EndIf

  TcQuery cQryCTT new Alias "CTTNEW"  

  DbSelectArea("CTTNEW")
  DbGotop()	
  While CTTNEW->(!eof())

  		 nLinha := (nLinha+1) 
	  	
	  	 cTexto := "20"
	  	 cTexto += cCNPJ__
	  	 cTexto += StrZero(Val(CTTNEW->CTT_CUSTO),12)
	  	 cTexto += Padr(CTTNEW->CTT_DESC01,80)
	  	 cTexto += Padr("ERIKA LUCHESI",30)
	  	 cTexto += Space(203)
	  	 cTexto += StrZero(nLinha,9)
 		 cTexto += Chr(13)+Chr(10)                   
		 fWrite(nHandle,cTexto)  	

  
  CTTNEW->(DbSkip())
  EndDO

Return

**********************************************
*** Gravacao do Registro - FUNCIONARIO  VR ***
**********************************************

Static Function fFuncVR(lEnd)
	    
  	cQrySRA := "SELECT RA_CIC, RA_FILIAL, RA_CC, RA_MAT, RA_NOMECMP, RA_NASC, RA_SEXO FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("SZ4") + " B"
  	cQrySRA += " WHERE A.RA_FILIAL >= '" + MV_PAR04 + "' AND A.RA_FILIAL <= '" + MV_PAR05 + "'"
  	cQrySRA += " AND A.RA_MAT >= '" + MV_PAR06 + "' AND A.RA_MAT <= '" + MV_PAR07 + "'"    
  	cQrySRA += " AND A.RA_FILIAL = B.Z4_FILIAL "
	cQrySRA += " AND A.RA_MAT = B.Z4_MAT "  
	cQrySRA += " AND B.Z4_DATARQ >= '" + DTOS(MV_PAR01) + "' AND B.Z4_DATARQ <= '" + DTOS(MV_PAR02) + "' "
	cQrySRA += " AND A.RA_DEMISSA = '' "                          
	cQrySRA += " AND A.RA_RESCRAI <> '30' AND A.RA_RESCRAI <> '31' "	
	cQrySRA += " AND A.RA_CATFUNC IN " + cCat	
	cQrySRA += " AND A.D_E_L_E_T_ = ' ' "
	cQrySRA += " AND B.D_E_L_E_T_ = ' ' "
 	cQrySRA += " GROUP BY RA_CIC, RA_FILIAL, RA_CC, RA_MAT, RA_NOMECMP, RA_NASC, RA_SEXO "      
	cQrySRA += " ORDER BY A.RA_FILIAL,A.RA_MAT "

  	cQrySRA := ChangeQuery(cQrySRA)	  		
			
	If Select("SRANEW") > 0
		dbSelectArea("SRANEW")
		dbCloseArea("SRANEW")
	EndIf

	TcQuery cQrySRA new Alias "SRANEW"  

	DbSelectArea("SRANEW")
	DbGotop()	
	While SRANEW->(!eof())    
	    
		nLinha 		:= (nLinha+1)
		         
        cTexto := "30"
        cTexto += cCNPJ__
        cTexto += SRANEW->RA_CIC
        cTexto += StrZero(Val(SRANEW->RA_FILIAL),30)
        cTexto += StrZero(Val(SRANEW->RA_CC),12)
        cTexto += StrZero(Val(SRANEW->RA_MAT),10)
        cTexto += Padr(SRANEW->RA_NOMECMP,40)    
        cTexto += Space(24)//Padr(SRANEW->RA_NOME,24)    
        cTexto += Substr(SRANEW->RA_NASC,7,2) + Substr(SRANEW->RA_NASC,5,2) + Substr(SRANEW->RA_NASC,1,4)
        cTexto += SRANEW->RA_SEXO
        cTexto += Space(189)   
        cTexto += StrZero(nLinha,9)
 		cTexto += Chr(13)+Chr(10)                   
		fWrite(nHandle,cTexto)  	       
		
	SRANEW->(DbSkip())
	EndDo  

Return 

************************************************
*** Gravacao do Registro - TIPO BENEFICIO VR ***
************************************************	
Static Function fTipoVR(lEnd)

    nLinha := (nLinha+1) 
		  	
	cTexto := "50"
	cTexto += cCNPJ__
	cTexto += "VBR"
	cTexto += Substr(DTOS(MV_PAR03),7,2) + Substr(DTOS(MV_PAR03),5,2) + Substr(DTOS(MV_PAR03),1,4)
	cTexto += Space(314)   
	cTexto += StrZero(nLinha,9)
	cTexto += Chr(13)+Chr(10)                   
	fWrite(nHandle,cTexto)  	       

Return  

*******************************************
*** Gravacao do Registro - BENEFICIO VR ***
*******************************************
Static Function fBenefVr(lEnd)

    cQrySRA := ""
  	cQrySRA := "SELECT A.RA_FILIAL,A.RA_MAT,A.RA_CIC, SUM(Z4_VALTOT) Z4_VALTOT FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("SZ4") + " B"
  	cQrySRA += " WHERE A.RA_FILIAL >= '" + MV_PAR04 + "' AND A.RA_FILIAL <= '" + MV_PAR05 + "'"
  	cQrySRA += " AND A.RA_MAT >= '" + MV_PAR06 + "' AND A.RA_MAT <= '" + MV_PAR07 + "'"    
  	cQrySRA += " AND A.RA_FILIAL = B.Z4_FILIAL "
	cQrySRA += " AND A.RA_MAT = B.Z4_MAT "  
	cQrySRA += " AND B.Z4_DATARQ >= '" + DTOS(MV_PAR01) + "' AND B.Z4_DATARQ <= '" + DTOS(MV_PAR02) + "' "
	cQrySRA += " AND A.RA_DEMISSA = '' "                          
	cQrySRA += " AND A.RA_RESCRAI <> '30' AND A.RA_RESCRAI <> '31' "	
	cQrySRA += " AND A.RA_CATFUNC IN " + cCat	
	cQrySRA += " AND A.D_E_L_E_T_ = ' ' "
	cQrySRA += " AND B.D_E_L_E_T_ = ' ' "
	cQrySRA += " GROUP BY A.RA_FILIAL,A.RA_MAT,A.RA_CIC " 
	cQrySRA += " ORDER BY A.RA_FILIAL,A.RA_MAT "	 	
  	cQrySRA := ChangeQuery(cQrySRA)	  		
			
	If Select("SRANEW") > 0
		dbSelectArea("SRANEW")
		dbCloseArea("SRANEW")
	EndIf

	TcQuery cQrySRA new Alias "SRANEW"  

	DbSelectArea("SRANEW")
	DbGotop()	
	While SRANEW->(!eof())    
	    
		nLinha 	:= (nLinha+1)                     
		         
        cTexto := "60"
        cTexto += cCNPJ__   
        cTexto += "VBR"
        cTexto += SRANEW->RA_CIC
		cTexto += Space(40)
		cTexto += Strzero(SRANEW->Z4_VALTOT*100,11)
        cTexto += Space(260)   
        cTexto += StrZero(nLinha,9)
 		cTexto += Chr(13)+Chr(10)                   
		fWrite(nHandle,cTexto)   
		
		nTotVr__ += SRANEW->Z4_VALTOT	       
		
	SRANEW->(DbSkip())
	EndDo

Return   
  
***********************************************************
*** Filtrando funcionarios para geracao de beneficio VT ***
***********************************************************
Static Function fVTBUM_(lEnd)

Local lGer___	:= .F.
Private cFil___ := ""
Private cMat___	:= ""
Private cCod___	:= "" 
Private cCodL__	:= "" 
Private cDesc__	:= ""
Private nValU__	:= 0   

    cQrySRA := ""
  	cQrySRA := "SELECT * FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("SZ3") + " B"
  	cQrySRA += " WHERE A.RA_FILIAL >= '" + MV_PAR04 + "' AND A.RA_FILIAL <= '" + MV_PAR05 + "'"
	cQrySRA += " AND A.RA_MAT >= '" + MV_PAR06 + "' AND A.RA_MAT <= '" + MV_PAR07 + "'"
	cQrySRA += " AND B.Z3_DATARQ >= '" + DTOS(MV_PAR01) + "' AND B.Z3_DATARQ <= '" + DTOS(MV_PAR02) + "' "
  	cQrySRA += " AND A.RA_FILIAL = B.Z3_FILIAL "
	cQrySRA += " AND A.RA_MAT = B.Z3_MAT "  
//	cQrySRA += " AND A.RA_DEMISSA = '' "                          
	cQrySRA += " AND A.RA_RESCRAI <> '30' AND A.RA_RESCRAI <> '31' "	
	cQrySRA += " AND A.RA_CATFUNC IN " + cCat	
	cQrySRA += " AND A.D_E_L_E_T_ = ' ' "
	cQrySRA += " AND B.D_E_L_E_T_ = ' ' "
	cQrySRA += " ORDER BY A.RA_FILIAL,A.RA_MAT "	 	
  	cQrySRA := ChangeQuery(cQrySRA)	  		
			
	If Select("SRANEW") > 0
		dbSelectArea("SRANEW")
		dbCloseArea("SRANEW")
	EndIf

	TcQuery cQrySRA new Alias "SRANEW"  

	DbSelectArea("SRANEW")
	DbGotop()	
	While SRANEW->(!eof()) 
		
		cFil___ 	:= ""
		cMat___		:= ""
		cCod___		:= ""
		lGerBUM__	:= .F.
		lVTNorm__	:= .F.      
		lGer___		:= .F.
		
		cFil___ := SRANEW->RA_FILIAL
		cMat___	:= SRANEW->RA_MAT
		cCod___	:= AllTrim(SRANEW->Z3_MEIO) //AllTrim(SRANEW->R0_CODIGO)

		
		//Funcao responsavel por verificar se o funcionario possui BUM
		fVrfBum()
		
		If (lGerBUM__ .And. lBum__) .Or. (lVTNorm__) 
			lGer___ := .T.
		EndIf

		If lGer___
			aADd(aFuncsVT_,{cFil___,cMat___,cCod___})
		EndIf
		
	SRANEW->(DbSkip())
	EndDo

Return

**********************************************
*** Gravacao do Registro - FUNCIONARIO  VT ***
**********************************************

Static Function fFuncVT(lEnd)    

Local xnx	:= 0 
Local cChv_	:= ""

	For xnx := 1 To Len(aFuncsVT_)
	    
	  	cQrySRA := "SELECT * FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("SZ3") + " B"
	  	cQrySRA += " WHERE A.RA_FILIAL = '" + aFuncsVT_[xnx,1] + "' "
		cQrySRA += " AND A.RA_MAT = '" + aFuncsVT_[xnx,2] + "' "
		cQrySRA += " AND B.Z3_MEIO = '" + aFuncsVT_[xnx,3] + "' "
		cQrySRA += " AND B.Z3_DATARQ >= '" + DTOS(MV_PAR01) + "' AND B.Z3_DATARQ <= '" + DTOS(MV_PAR02) + "' "
	  	cQrySRA += " AND A.RA_FILIAL = B.Z3_FILIAL "
		cQrySRA += " AND A.RA_MAT = B.Z3_MAT "  
//		cQrySRA += " AND A.RA_DEMISSA = '' "                          
		cQrySRA += " AND A.RA_RESCRAI <> '30' AND A.RA_RESCRAI <> '31' "	
		cQrySRA += " AND A.RA_CATFUNC IN " + cCat	
		cQrySRA += " AND A.D_E_L_E_T_ = ' ' "
		cQrySRA += " AND B.D_E_L_E_T_ = ' ' "
		cQrySRA += " ORDER BY A.RA_FILIAL,A.RA_MAT "	 	
	  	cQrySRA := ChangeQuery(cQrySRA)	  		
				
		If Select("SRANEW") > 0
			dbSelectArea("SRANEW")
			dbCloseArea("SRANEW")
		EndIf
	
		TcQuery cQrySRA new Alias "SRANEW"  
	
		DbSelectArea("SRANEW")
		DbGotop()	
		While SRANEW->(!eof())    
					
			If 	cChv_ <> (SRANEW->RA_FILIAL + SRANEW->RA_MAT)
			
				nLinha 		:= (nLinha+1)
			         
		        cTexto := "30"
		        cTexto += cCNPJ__
		        cTexto += SRANEW->RA_CIC
		        cTexto += StrZero(Val(SRANEW->RA_FILIAL),30)
		        cTexto += StrZero(Val(SRANEW->RA_CC),12)
		        cTexto += StrZero(Val(SRANEW->RA_FILIAL+SRANEW->RA_MAT),10)
		        cTexto += Padr(SRANEW->RA_NOMECMP,40)    
		        cTexto += Space(24)//Padr(SRANEW->RA_NOME,24)    
		        cTexto += Substr(SRANEW->RA_NASC,7,2) + Substr(SRANEW->RA_NASC,5,2) + Substr(SRANEW->RA_NASC,1,4)
		        cTexto += SRANEW->RA_SEXO     
		        cTexto += "00"
		        cTexto += "00" //AllTrim(StrZero((SRANEW->Z3_QDIACAL / SRANEW->Z3_QDIAINF),2))
		        cTexto += Space(185)   
		        cTexto += StrZero(nLinha,9)
		 		cTexto += Chr(13)+Chr(10)                   
				fWrite(nHandle,cTexto)  

			EndIf	       

		cChv_ := (SRANEW->RA_FILIAL + SRANEW->RA_MAT)		
		SRANEW->(DbSkip())  
		EndDo  
		
		If Select("SRANEW") > 0
			dbSelectArea("SRANEW")
			dbCloseArea("SRANEW")
		EndIf  
		
	Next   
Return  

*******************************************
*** Gravacao do Registro - ENDERECO  VT ***
*******************************************

Static Function fEndVT(lEnd)    

Local xnx	:= 0 
Local cChv_	:= ""

	For xnx := 1 To Len(aFuncsVT_)
	    
	  	cQrySRA := "SELECT * FROM " + RETSQLNAME("SRA") + " A " 
	  	cQrySRA += " WHERE A.RA_FILIAL = '" + aFuncsVT_[xnx,1] + "' "
		cQrySRA += " AND A.RA_MAT = '" + aFuncsVT_[xnx,2] + "' "
		cQrySRA += " AND A.D_E_L_E_T_ = ' ' "
		cQrySRA += " ORDER BY A.RA_FILIAL,A.RA_MAT "	 	
	  	cQrySRA := ChangeQuery(cQrySRA)	  		
				
		If Select("SRANEW") > 0
			dbSelectArea("SRANEW")
			dbCloseArea("SRANEW")
		EndIf
	
		TcQuery cQrySRA new Alias "SRANEW"  
	
		DbSelectArea("SRANEW")
		DbGotop()	
		While SRANEW->(!eof())    
		    
			
			If 	cChv_ <> (SRANEW->RA_FILIAL + SRANEW->RA_MAT)							         
			
				nLinha := (nLinha+1)
			
			    cTexto := "31"
			    cTexto += cCNPJ__
			    cTexto += SRANEW->RA_CIC
		        cTexto += Padr("RUA",20)
	            cTexto += Padr(SRANEW->RA_ENDEREC,40)
	            cTexto += "0000000"
	            cTexto += Padr(SRANEW->RA_COMPLEM,20) 
	            cTexto += Padr(SRANEW->RA_BAIRRO,30) 
	            cTexto += Padr(SRANEW->RA_MUNICIP,30) 
				cTexto += Padr(SRANEW->RA_ESTADO,02)
				cTexto += Padr(STRZERO(VAL(SRANEW->RA_CEP),8),08)			             		    
			    cTexto += Space(157)   
			    cTexto += StrZero(nLinha,9)
			 	cTexto += Chr(13)+Chr(10)                   
				fWrite(nHandle,cTexto)  
			
			EndIf
	
		cChv_ := (SRANEW->RA_FILIAL + SRANEW->RA_MAT)				    
		SRANEW->(DbSkip())  
		EndDo  
		
		If Select("SRANEW") > 0
			dbSelectArea("SRANEW")
			dbCloseArea("SRANEW")
		EndIf  
		
	Next   
Return  

*******************************************
*** Gravacao do Registro - DADOS  VT ***
*******************************************

Static Function fDdsVT(lEnd)    

Local xnx		:= 0 
Local cChv_		:= "" 
Local cDescF    := ""

	For xnx := 1 To Len(aFuncsVT_)
	    
	  	cQrySRA := "SELECT * FROM " + RETSQLNAME("SRA") + " A " 
	  	cQrySRA += " WHERE A.RA_FILIAL = '" + aFuncsVT_[xnx,1] + "' "
		cQrySRA += " AND A.RA_MAT = '" + aFuncsVT_[xnx,2] + "' "
		cQrySRA += " AND A.D_E_L_E_T_ = ' ' "
		cQrySRA += " ORDER BY A.RA_FILIAL,A.RA_MAT "	 	
	  	cQrySRA := ChangeQuery(cQrySRA)	  		
				
		If Select("SRANEW") > 0
			dbSelectArea("SRANEW")
			dbCloseArea("SRANEW")
		EndIf
	
		TcQuery cQrySRA new Alias "SRANEW"  
	
		DbSelectArea("SRANEW")
		DbGotop()	
		While SRANEW->(!eof())    
		    
			cDescF  := ""
			cDescF  := POSICIONE("SRJ",1,xFILIAL("SRJ") + SRANEW->RA_CODFUNC, "RJ_DESC")         
			
			If 	cChv_ <> (SRANEW->RA_FILIAL + SRANEW->RA_MAT)							         
			
				nLinha 	:= (nLinha+1)
						         
			    cTexto := "32"
			    cTexto += cCNPJ__
			    cTexto += SRANEW->RA_CIC
	            cTexto += Padr(SRANEW->RA_MAE,80)
	            cTexto += Padr(SRANEW->RA_RG,15)
	            cTexto += SPACE(08)
	            cTexto += SPACE(06)
	            cTexto += SPACE(02)
	            cTexto += Padr(cDescF,40)
	            cTexto += Substr(SRANEW->RA_ADMISSA,7,2) + Substr(SRANEW->RA_ADMISSA,5,2) + Substr(SRANEW->RA_ADMISSA,1,4)
				cTexto += Padr(SRANEW->RA_EMAIL,50)
				cTexto += Padr(SRANEW->RA_DDDCELU,04)
				cTexto += Padr(SRANEW->RA_NUMCELU,09)
				cTexto += Padr(SRANEW->RA_ESTCIVI,01)
			    cTexto += SPACE(16)
		        cTexto += SPACE(03)
				cTexto += SPACE(08)
			    cTexto += SPACE(01)
		        cTexto += SPACE(10)
	            cTexto += SPACE(02)
	            cTexto += SPACE(51)
			    cTexto += StrZero(nLinha,9)
			 	cTexto += Chr(13)+Chr(10)                   
				fWrite(nHandle,cTexto)  
			
			EndIf
						
   		cChv_ := (SRANEW->RA_FILIAL + SRANEW->RA_MAT)				    
		SRANEW->(DbSkip())  
		EndDo  
		
		If Select("SRANEW") > 0
			dbSelectArea("SRANEW")
			dbCloseArea("SRANEW")
		EndIf  
		
	Next   
Return  

************************************************
*** Gravacao do Registro - TIPO BENEFICIO VT ***
************************************************	
Static Function fTipoVT(lEnd)

    nLinha := (nLinha+1) 
		  	
	cTexto := "51"
	cTexto += cCNPJ__
	cTexto += "VBT"
	cTexto += Substr(DTOS(MV_PAR03),7,2) + Substr(DTOS(MV_PAR03),5,2) + Substr(DTOS(MV_PAR03),1,4)
	cTexto += Space(314)   
	cTexto += StrZero(nLinha,9)
	cTexto += Chr(13)+Chr(10)                   
	fWrite(nHandle,cTexto)  	       

Return	

*******************************************
*** Gravacao do Registro - BENEFICIO VT ***
*******************************************
Static Function fBenefVT(lEnd)

Local lGer___	:= .F. 
Local xnx		:= 0 
Local cCodL__x	:= "" 


	For xnx := 1 To Len(aFuncsVT_)

	    cQrySRA := ""
	  	cQrySRA := "SELECT * FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("SZ3") + " B"
	  	cQrySRA += " WHERE A.RA_FILIAL = '" + aFuncsVT_[xnx,1] + "' "
		cQrySRA += " AND A.RA_MAT = '" + aFuncsVT_[xnx,2] + "' "
		cQrySRA += " AND B.Z3_MEIO = '" + aFuncsVT_[xnx,3] + "' "
		cQrySRA += " AND B.Z3_DATARQ >= '" + DTOS(MV_PAR01) + "' AND B.Z3_DATARQ <= '" + DTOS(MV_PAR02) + "' "
	  	cQrySRA += " AND A.RA_FILIAL = B.Z3_FILIAL "
		cQrySRA += " AND A.RA_MAT = B.Z3_MAT "  
//		cQrySRA += " AND A.RA_DEMISSA = '' "                          
		cQrySRA += " AND A.RA_RESCRAI <> '30' AND A.RA_RESCRAI <> '31' "	
		cQrySRA += " AND A.RA_CATFUNC IN " + cCat	
		cQrySRA += " AND A.D_E_L_E_T_ = ' ' "
		cQrySRA += " AND B.D_E_L_E_T_ = ' ' "
		cQrySRA += " ORDER BY A.RA_FILIAL,A.RA_MAT "	 	
	  	cQrySRA := ChangeQuery(cQrySRA)	  		
				
		If Select("SRANEW") > 0
			dbSelectArea("SRANEW")
			dbCloseArea("SRANEW")
		EndIf
	
		TcQuery cQrySRA new Alias "SRANEW"  
	
		DbSelectArea("SRANEW")
		DbGotop()	
		While SRANEW->(!eof()) 
			
			cCodL__x	:= ""			
//			cCodL__x	:= POSICIONE("SRN",1,xFILIAL("SRN") + SRANEW->Z3_MEIO, "RN_LINHA01")
			cCodL__x	:= POSICIONE("SRN",1,xFILIAL("SRN") + SRANEW->Z3_MEIO, "RN_BNFFOR")
														    
			nLinha := (nLinha+1)                     
				         
	        cTexto := "61"
	        cTexto += cCNPJ__   
	        cTexto += "VBT"
	        cTexto += SRANEW->RA_CIC
			cTexto += Space(06)
			cTexto += AllTrim(StrZero(Val(cCodL__x),9)) 	//Tamanho de 09 caracteres
			cTexto += Replicate("0",16)						//Numero do Cartao ICQ
			cTexto += Strzero(SRANEW->Z3_QDIACAL,6)
			cTexto += Strzero((SRANEW->Z3_VALCAL/SRANEW->Z3_QDIACAL)*100,11)
	        cTexto += Space(263)   
	        cTexto += StrZero(nLinha,9)
	 		cTexto += Chr(13)+Chr(10)                   
			fWrite(nHandle,cTexto)  	       
			
		SRANEW->(DbSkip())
		EndDo  
		
		If Select("SRANEW") > 0
			dbSelectArea("SRANEW")
			dbCloseArea("SRANEW")
		EndIf
	
	Next
Return


****************************************        
*** Gravação do Registro 09 - RODAPE ***
****************************************
Static Function fRodape(lEnd) 

  nLinha 		:= (nLinha+1)   
 
  cTexto := '99'                       
  cTexto += cCNPJ__
  cTexto += Space(325)   
  cTexto += StrZero(nLinha,9)
  cTexto += Chr(13)+Chr(10)                   
  fWrite(nHandle,cTexto)  	       
  
  fClose(nHandle)  
  MsgAlert("Arquivo gerado com sucesso no caminho: "+ cDiretorio ) 

  If MV_PAR09 == 2
	  MsgAlert("Valor Total do Arquivo : " + ALLTRIM(Transform(nTotVr__,"@E 999,999,999.99")))   
  EndIf
   
Return  

Static Function fCarEmp_(aEmp_) 

Local aArea:=GetArea()

dbSelectArea("SM0")
dbGoTop()
While !EOF() 
        
		If SM0->M0_CODIGO == "01" .And. SM0->M0_CODFIL == "01"    
		
			cCNPJ__ := Padr(SM0->M0_CGC,14)
	
	
		  	Aadd(aDadosEmp,{SM0->M0_CODFIL,;
		  					SM0->M0_FILIAL,;
		    				"ERIKA LUCHESI",;
			   				SM0->M0_ENDCOB,;
			   				"000",;
		    				SM0->M0_BAIRCOB,;
			   				"",;
		                    SM0->M0_CIDCOB,;
		                    SM0->M0_ESTCOB,;
		       	            SM0->M0_CEPCOB,;
		           	        SM0->M0_CGC})   
	           	        
	   	EndIf
		
dbSkip()
End

RestArea(aArea)
Return    


*****************************************************************************************
*** FUNCOES ADICIONAIS PARA CONTROLE DE TABELAS AUXILIARES EXTRAIDAS DO FONTE GERATKT ***
*****************************************************************************************
*-----------------------------------------------*
//FUNCAO RESPONSAVEL POR COMPRA DE VT PELA BUM //
*-----------------------------------------------*
Static Function fVrfBum()

Local aArea1 := GetArea() 
Local cQry_  := ""

cQry_ := "SELECT RA_FILIAL, RA_MAT,RA_NOME,RN_XBUM FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("SRN") + " B, " + RETSQLNAME("SZ3") + " C "
cQry_ += " WHERE A.D_E_L_E_T_ <> '*' AND B.D_E_L_E_T_ <> '*' AND C.D_E_L_E_T_ <> '*' "
cQry_ += " AND A.RA_FILIAL = '" + cFil___ + "' AND A.RA_MAT = '" + cMat___ + "' "
cQry_ += " AND A.RA_MAT = C.Z3_MAT "
cQry_ += " AND A.RA_FILIAL = C.Z3_FILIAL "
cQry_ += " AND C.Z3_MEIO = '" + cCod___ + "' "
//cQry_ += " AND B.RN_COD = C.R0_CODIGO "    	
cQry_ += " AND B.RN_COD = C.Z3_MEIO "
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
