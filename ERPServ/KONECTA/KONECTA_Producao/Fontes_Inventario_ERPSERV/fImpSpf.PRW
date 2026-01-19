#INCLUDE "RWMAKE.CH"
#Include "Protheus.ch"
#include "topconn.ch"

User function fImpSpf()

If MsgYesNo("Confirma a importacao das Trocas de Turno?")	
	ContProc()
	Aviso( "Atencao", "Rotina concluida!", { "OK" } ) 
EndIf                                  

Return

Static Function ContProc()
	Processa({|lEnd| RunCont()}, 'Processando...')
Return


Static Function RunCont()     

Local 	__cEDILinTxt    := "" 
Private cArqAtu 		:= "C:\TEMP\TROCA_DE_TURNO.TXT"
Private _aSpf 			:= {} 
Private aArqTxt			:= {} 
Private aLog__			:= {} 
Private cSeq__			:= ""
Private cSeq__P			:= ""
Private cRegra__		:= "" 
Private cFil__			:= ""
Private cMat__			:= ""   
Private	cTrnD__			:= ""       
Private	cTurnP_			:= ""
Private	cDta__			:= ""
Private cErro			:= ""
Private cTpErr__		:= ""
Private nNumSrh			:= 0 


FT_FUSE(cArqAtu) 
ProcRegua(FT_FLASTREC()) 
FT_FGOTOP() 

While !FT_FEOF()
	
		IncProc()
		  
		__cEDILinTxt 	:= ""
		aArqTxt			:= {}		
		
		__cEDILinTxt 	:= FT_FREADLN()
		__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,";;",";"))
		__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,":","."))
		__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,",","."))
		
		If Len(AllTrim(__cEDILinTxt)) > 0
		
			aArqTxt := Separa(__cEDILinTxt , ';' ) 
		
			If Len(aArqTxt) == 7 
				aAdD(_aSpf,{aArqTxt[1], aArqTxt[2], aArqTxt[3], aArqTxt[4], aArqTxt[5],aArqTxt[6]})
			EndIf

		EndIf

	FT_FSKIP()   
EndDo
FT_FUSE()

If Len(_aSpf) > 0     

	aSort(_aSpf,,,{|x,y| x[3] + x[1] + x[2] < y[3] + y[1] + y[2] })
	
	fGrvSpf__()
EndIf

fGerRet()
Return
               
Static Function fGrvSpf__()               

Local xnx		:= 0 
Local cUpd__    := ""
                                                                                  
DBSelectArea("SPF")   
dbSetOrder(1)
dbGoTop()    

For xnx := 1 To Len(_aSpf)
        
	cSeq__			:= ""  
	cSeq__P			:= ""
	cRegra__		:= "" 
	cTrnD__			:= ""       
	cFil__			:= ""
	cMat__			:= ""
	cTurnP_			:= ""
	cDta__			:= ""
	cErro			:= ""
	cTpErr__		:= ""
	nNumSrh			:= ""
	cTpErr__		:= "C"
	cErro			:= "NAO IMPORTADO"
	lSPJ__			:= .F.
	
	cFil__	:= StrZero(Val(_aSpf[xnx,1]),2)
	cMat__	:= StrZero(Val(_aSpf[xnx,2]),6) 
	cDta__	:= DTOS(CTOD(AllTrim(_aSpf[xnx,3])))
	cTurnP_	:= AllTrim(_aSpf[xnx,4])
	nNumSrh	:= AllTrim(StrZero(Val(AllTrim(_aSpf[xnx,5])),7))  
	cSeq__P	:= StrZero(Val(_aSpf[xnx,6]),2)
	
	//VERIFICANDO SE O TURNO E A SEQUENCIA EXISTE
	fVldSpj()

	If lSPJ__

		//CARREGANDO INFORMACOES DA ULTIMA TROCA DE TURNOS
		fBscSPf()
		
		If  (!Empty(cRegra__)  .And. !Empty(cDta__)) .or. cRegra__ <> "00"
			
			If !(SPF->(dbSeek(cFil__+cMat__+cDta__)))
						
				SPF->(RecLock("SPF",.T.))
				
				cTpErr__	:= "N"
				cErro		:= "IMPORTADO"
			
			Else
			
				SPF->(RecLock("SPF",.F.))
				
				cTpErr__	:= "N"
				cErro		:= "ALTERADO"
			
			EndIf
																								
					SPF->PF_FILIAL	:= cFil__
					SPF->PF_MAT     := cMat__
					SPF->PF_DATA    := StoD(cDta__)
					SPF->PF_TURNODE := cTrnD__
					SPF->PF_SEQUEDE := cSeq__
					SPF->PF_REGRADE := cRegra__
					SPF->PF_TURNOPA := cTurnP_
					SPF->PF_SEQUEPA := cSeq__P
					SPF->PF_REGRAPA := cRegra__
					SPF->PF_RHEXP   := 'X'
					SPF->PF_XNSRH   := nNumSrh
																				
				SPF->(MsUnLock())

				cUpd__	:= ""			
				cUpd__	:= "UPDATE " + RETSQLNAME("SRA") + " SET RA_TNOTRAB = '" + cTurnP_ + "', RA_REGRA = '" + cRegra__ + "', RA_SEQTURN = '" + cSeq__P + "' "
				cUpd__	+= "WHERE RA_FILIAL = '" + cFil__ + "' "
				cUpd__	+= "AND RA_MAT = '" + cMat__ + "' "
				TcSqlExec(cUpd__)
		
		EndIf


		If cRegra__ == "00"
			cErro := "REGRA DE APONTAMENTO INVALIDA (00)"
		EndIf
		aADd(aLog__,{cFil__,cMat__,"1","4","//", nNumSrh,cTpErr__,cErro })	
	else
		cErro := "TURNO OU SEQUENCIA ENVIADA NAO EXISTE"
		aADd(aLog__,{cFil__,cMat__,"1","4","//", nNumSrh,cTpErr__,cErro })						
    EndIf                                                                                   
Next 

SPF->(dbCloseArea())
Return

Static Function fBscSPf()

Local cQry0 := ""
Local nn	:= 0


//APENAS PARA ATUALIZAR A TABELA SPF ANTES DE CONSULTAR NOVAMENTE
DBSelectArea("SPF")   
dbSetOrder(1)
dbGoTop() 

cQry0 += "SELECT PF_FILIAL, PF_MAT, PF_REGRAPA, PF_TURNOPA, PF_SEQUEPA, MAX(PF_DATA) PF_DATA FROM " 
cQry0 += RETSQLNAME("SPF") + " A, " + RETSQLNAME("SRA") + " B " 
cQry0 += "WHERE PF_FILIAL = '" + cFil__ + "' "
cQry0 += "AND PF_MAT = '" + cMat__ + "' "
cQry0 += "AND A.D_E_L_E_T_ <> '*' "
cQry0 += "AND B.D_E_L_E_T_ <> '*' "
cQry0 += "AND A.PF_FILIAL = B.RA_FILIAL "
cQry0 += "AND A.PF_MAT = B.RA_MAT "
cQry0 += "AND B.RA_DEMISSA = '' "
cQry0 += " GROUP BY PF_FILIAL, PF_MAT, PF_REGRAPA, PF_TURNOPA, PF_SEQUEPA "
cQry0 += " ORDER BY PF_DATA DESC "
cQry0 := CHANGEQUERY(cQry0)                  
		                                   
If Select("VRB_0") > 0
	dbSelectArea("VRB_0")
    dbCloseArea()
EndIf
	
TCQUERY cQry0 NEW ALIAS "VRB_0" 
	 		                                                                   
DBSelectArea("VRB_0") 
dbGoTop()          
While !VRB_0->(EOF()) 
	
	
	If nn = 0 	
		cTrnD__			:= VRB_0->PF_TURNOPA
		cSeq__			:= VRB_0->PF_SEQUEPA
		cRegra__		:= VRB_0->PF_REGRAPA
		nn++
		exit
	EndIf
		
	VRB_0->(dbSkip())
EndDo

If Select("VRB_0") > 0
	dbSelectArea("VRB_0")
    dbCloseArea()
EndIf
	
Return

Static Function fVldSpj()

Local cQry1 := ""

cQry1 += "SELECT * FROM " 
cQry1 += RETSQLNAME("SPJ") + " A " 
cQry1 += "WHERE A.D_E_L_E_T_ <> '*' "
cQry1 += "AND A.PJ_TURNO = '" + cTurnP_ + "' "
cQry1 += "AND A.PJ_SEMANA = '" + cSeq__P + "' "
cQry1 := CHANGEQUERY(cQry1)                  
		                                   
If Select("VRB_T") > 0
	dbSelectArea("VRB_T")
    dbCloseArea()
EndIf
	
TCQUERY cQry1 NEW ALIAS "VRB_T" 
	 		                                                                   
DBSelectArea("VRB_T") 
dbGoTop()          
While !VRB_T->(EOF()) 
		lSPJ__ := .T.
	VRB_T->(dbSkip())
EndDo

If Select("VRB_T") > 0
	dbSelectArea("VRB_T")
    dbCloseArea()
EndIf
	
Return

Static Function fGerRet()

Local nRet 		:= 0 
Local cAqRet__  := Substr(cArqAtu,1,At(".",Alltrim(cArqAtu))-1) + "_RETORNO.TXT"

    
If File(cAqRet__)
	nRet:= Aviso("Atencao","Arquivo ja existe, continua ?",{"SIM","NAO"})
EndIf 
	
If nRet = 2
	Return Nil
EndIF
                  
fErase(cAqRet__)
nHandle	:= FCREATE(cAqRet__)

IF Ferror() # 0 .AND. nHandle = -1
	cMsg := "Erro de abertura, codigo DOS:" + STR(FERROR(),2) 
	Aviso( "Atencao", cMsg, { "OK" } ) 
    Return
EndIF

aSort(aLog__,,,{ |x,y| x[1] < y[1] })  

For x := 1 To Len(aLog__)
	Fwrite(nHandle,aLog__[x,1]+";"+aLog__[x,2]+";"+ aLog__[x,3] + ";" + aLog__[x,4] + ";" + aLog__[x,5] + ";" + aLog__[x,6] + ";" + aLog__[x,7] + ";" + aLog__[x,8] + ";" + CHR(13)+CHR(10))
Next

Fclose(nHandle)

Return
