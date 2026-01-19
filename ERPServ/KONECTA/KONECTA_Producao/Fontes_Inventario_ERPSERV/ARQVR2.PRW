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

User Function ARQVR2()    

Local nOpca := 0
Local aRegs	:={}

Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia
cPerg := Substr("67G23BENX"+Space(10),1,10)
cCadastro := OemToAnsi("Gera Arquivo para VR") 

aAdd(aRegs,{cPerg,"01","Competencia (MMAAAA)    ?","","","mv_chl","C",006,0,0,"G","NaoVazio"	 ,"mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","   "})
aAdd(aRegs,{cPerg,"02","Semana         ?","","","mv_chl","C",002,0,0,"G","NaoVazio"	 ,"mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","   "})
aAdd(aRegs,{cPerg,"03","Data Credito   ?","","","mv_chl","D",008,0,0,"G","NaoVazio"	 ,"mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","   "})
Aadd(aRegs,{cPerg,"04","Filial De      ?","","","mv_chc","C",002,0,0,"G",""			 ,"mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
Aadd(aRegs,{cPerg,"05","Filial Ate     ?","","","mv_chd","C",002,0,0,"G",""			 ,"mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
Aadd(aRegs,{cPerg,"06","Matricula De   ?","","","mv_che","C",006,0,0,"G",""			 ,"mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SRA"})
Aadd(aRegs,{cPerg,"07","Matricula Ate  ?","","","mv_chf","C",006,0,0,"G",""			 ,"mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SRA"})
Aadd(aRegs,{cPerg,"08","Categorias     ?","","","mv_chg","C",012,0,0,"G","fCategoria","mv_par08"					,"","","","",""					,"","","","","","","","","","","","","","","","","","","","   "})
aAdd(aRegs,{cPerg,"09","Tipo Calculo   ?","","","mv_chh","C",001,0,0,"C","          ","mv_par09","1 - Oficial    "	,"","","","","2 - Reembolso   "	,"","","","","3 - Dias HE","","","","","","","","","","","","","","","   "})
aAdd(aRegs,{cPerg,"10","Caminho Arq    ?","","","mv_chh","C",030,0,0,"G",""			 ,"mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","   "})

AjustaSx1(aRegs)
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

Local n := 0 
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
Private _MesAno_   		:= mv_par01
Private cSeman			:= mv_par02
Private nTotVr__		:= 0    
Private cTpCalc__		:= mv_par09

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

// REGISTRO DE FUNCIONARIO - VR
MsAguarde({|lEnd| fFuncVR(@lEnd)},"Carregando...","Gerando o registo de funcionarios...",.T.)    

// REGISTRO DE TIPO DE BENEFICIO - VR
MsAguarde({|lEnd| fTipoVR(@lEnd)},"Carregando...","Gerando o registo de tipo de VR ...",.T.)   
	
// REGISTRO DE BENEFICIO - VR
MsAguarde({|lEnd| fBenefVr(@lEnd)},"Carregando...","Gerando o registo de beneficio VR...",.T.)   	 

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
  cTexto += "010"   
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
		
		If cEmpAnt == "01"
			cTexto += Padr("URANET PROJETOS E SISTEMAS LTDA",80)
		Else
			cTexto += Padr("KONECTA BRAZIL OUTSOURCING LTDA",80)
		EndIf               
		
		cTexto += Padr("RUA",20)
		cTexto += Padr(StrTran(Substr(aDadosEmp[1,4],1,at(',',aDadosEmp[1,4])),",",""),40)
		
		If cEmpAnt == "01"
			cTexto += "000377" 
			cTexto += Substr("4 ANDAR" + SPACE(20),1,20) 
		Else
			cTexto += "000415"  		
			cTexto += SPACE(20)
		EndIf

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
  cQryCTT += " AND RA_CATFUNC IN " + cCat	
  cQryCTT += " AND A.RA_CC = B.CTT_CUSTO "
  cQryCTT += " ORDER BY B.CTT_CUSTO "
  cQryCTT := ChangeQuery(cQryCTT)	  		
			
  If Select("CTTNEW") > 0
	dbSelectArea("CTTNEW")
	dbCloseArea()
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
	  	 cTexto += Padr(aDadosEmp[1,3],30)	//Padr("ERIKA LUCHESI",30)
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
	cQrySRA += " AND B.Z4_MESANO = '" + _MesAno_ + "' "
	cQrySRA += " AND B.Z4_SEMANA = '" + cSeman + "' "
	cQrySRA += " AND B.Z4_TIPO = '1' "
	cQrySRA += " AND A.RA_DEMISSA = '' "                          	
	cQrySRA += " AND A.RA_CATFUNC IN " + cCat	
	cQrySRA += " AND A.D_E_L_E_T_ = ' ' "
	cQrySRA += " AND B.D_E_L_E_T_ = ' ' "
 	cQrySRA += " GROUP BY RA_CIC, RA_FILIAL, RA_CC, RA_MAT, RA_NOMECMP, RA_NASC, RA_SEXO "      
	cQrySRA += " ORDER BY A.RA_FILIAL,A.RA_MAT "

  	cQrySRA := ChangeQuery(cQrySRA)	  		
			
	If Select("SRANEW") > 0
		dbSelectArea("SRANEW")
		dbCloseArea()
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
	cQrySRA += " AND B.Z4_MESANO = '" + _MesAno_ + "' "
	cQrySRA += " AND B.Z4_SEMANA = '" + cSeman + "' "   
	If cTpCalc__ == 1 
		cQrySRA += " AND B.Z4_TIPO = '1' "	//Calculo Normal
	ElseIf cTpCalc__ == 3 
		cQrySRA += " AND B.Z4_TIPO = '4' "	//Calculo Dias de HE
	Else
		cQrySRA += " AND B.Z4_TIPO = '3' "	//REEMBOLSO
	EndIf
	cQrySRA += " AND A.RA_DEMISSA = '' "                          
	cQrySRA += " AND A.RA_CATFUNC IN " + cCat	
	cQrySRA += " AND A.D_E_L_E_T_ = ' ' "
	cQrySRA += " AND B.D_E_L_E_T_ = ' ' "
	cQrySRA += " GROUP BY A.RA_FILIAL,A.RA_MAT,A.RA_CIC " 
	cQrySRA += " ORDER BY A.RA_FILIAL,A.RA_MAT "	 	
  	cQrySRA := ChangeQuery(cQrySRA)	  		
			
	If Select("SRANEW") > 0
		dbSelectArea("SRANEW")
		dbCloseArea()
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
  AViso("Feito","Arquivo gerado com sucesso no caminho: "+ cDiretorio ,{"OK"}) 
  AViso("Total","Valor Total do Arquivo : " + ALLTRIM(Transform(nTotVr__,"@E 999,999,999.99")),{"OK"})   
   
Return  

Static Function fCarEmp_(aEmp_) 

Local cResp__	:= ""

dbSelectArea("SM0")
dbGoTop()
While !EOF() 
      
        IF cEmpAnt == "01"
		    cResp__	:= "ERIKA LUCHESI"  
		Else
		    cResp__	:= "RAQUEL GUIMARARES"  
		EndIf
	    
		If SM0->M0_CODIGO == cEmpAnt .And. SM0->M0_CODFIL == "01"    
		
			cCNPJ__ := Padr(SM0->M0_CGC,14)
	
	
		  	Aadd(aDadosEmp,{SM0->M0_CODFIL,;
		  					SM0->M0_FILIAL,;
		    				cResp__,;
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

Return    


*---------------------------------*
//AJUSTANDO ARQUIVO DE PERGUNTAS //
*---------------------------------*
Static FUNCTION AjustaSx1(_aPerg)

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
