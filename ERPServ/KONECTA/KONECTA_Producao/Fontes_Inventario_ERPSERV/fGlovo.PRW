#INCLUDE "TOPCONN.CH"
#INCLUDE "RWMAKE.CH"  

User Function fGlovo() 

Local aParametros   := {}
Local aRet          := {}
Local cLoad         := "Domingo Glovo"
Local cMsgProc      := "Processo concluido com sucesso !"
Private dDtaD       := ""
Private dDtaA       := ""   
Private nQtdDom_	:= 0
Private aDomingo_	:= {}
Private aTrn__		:= {}
Private lFez_		:= .F.

//Parametros
aAdd(aParametros, {1,"Data De: "     	,Space(10),"","","","",40,.T.} )
aAdd(aParametros, {1,"Data Ate: "    	,Space(10),"","","","",40,.T.} )
aAdd(aParametros, {1,"Qtd Domingo: "   	,Space(02),"","","","",40,.T.} )

If ParamBox(aParametros,"Domingo Glovo",@aRet,,,,,,, cLoad, .T./*lCanSave*/, .T. /*lUserSave*/)

    dDtaD         := cToD(MV_PAR01)
    dDtaA         := cToD(MV_PAR02)  
	nQtdDom_	  := Val(MV_PAR03)  
           
	MsAguarde({|lEnd| fGxwt(@lEnd)},"Executando...","Rotina em execucao ...",.T.)

    If lFez_
		Aviso("Domingo Glovo ... ", cMsgProc, {"Ok"}, 3, "")
	EndIf

endif

Return

Static Function fGxwt(lEnd)

Private cPerIni_	:= ""
Private cPerFim_	:= "" 

	cPerIni_	:= DtoS(dDtaD)
	cPerFim_	:= DtoS(dDtaA)
	
	//Carregando os turno e cargas horarias diarias
	fCarSr6()

	//Executando a rotina de apuracao dos domingos trabalhados
	PrcRt_()  

	//GRAVANDO LOG PARA CONFERENCIA DO USUARIO
	If Len(aDomingo_) > 0 
		fLogx_()
	EndIf

	//Rotina responsavel por gravar os registros de funcionarios 
	fGrvSPB()

Return

Static Function PrcRt_()         

Local cQuery_  	:= ""  
Local cChave	:= ""
Local nQtdx__	:= 0 
Local nSq__		:= 0
	
	cQuery_ := ""
	cQuery_ += "SELECT P8_FILIAL, P8_MAT, P8_DATAAPO, RA_NOME, RA_TNOTRAB FROM "
	cQuery_ += RetSqlName("SP8") + " SP8, "
	cQuery_ += RetSqlName("SRA") + " SRA "
	cQuery_ += "WHERE 1 = 1 "
	cQuery_ += "AND SRA.RA_FILIAL = SP8.P8_FILIAL "
	cQuery_ += "AND SRA.RA_MAT = SP8.P8_MAT "
	cQuery_ += "AND SRA.RA_DEMISSA = '' "
	cQuery_ += "AND SRA.RA_CC = '0882480080' "
	cQuery_ += "AND SP8.P8_CC = '0882480080' "
	cQuery_ += "AND SP8.D_E_L_E_T_ <> '*' "
	cQuery_ += "AND SRA.D_E_L_E_T_ <> '*' "
	cQuery_ += "AND SP8.P8_TPMCREP <> 'D' "
	cQuery_ += "AND SP8.P8_DATA >= '" + cPerIni_ +"' "
	cQuery_ += "AND SP8.P8_DATA <= '" + cPerFim_ +"' "
	cQuery_ += "GROUP BY P8_FILIAL, P8_MAT, P8_DATAAPO, RA_NOME, RA_TNOTRAB "
	cQuery_ += "ORDER BY P8_FILIAL, P8_MAT, P8_DATAAPO "
	cQuery_ := CHANGEQUERY(cQuery_)

	If Select("ARWFRB") > 0
		dbSelectArea("ARWFRB")
		dbCloseArea()
	EndIf

	TCQUERY cQuery_ NEW ALIAS "ARWFRB"

	DBSelectArea("ARWFRB")
	dbGoTop()

	While !ARWFRB->(EOF())

		If cChave == (ARWFRB->P8_FILIAL + ARWFRB->P8_MAT) .Or. nSq__ == 0

			If (Dow(StoD(ARWFRB->P8_DATAAPO)) == 1) //DOMINGO
				nQtdx__++
			Endif
		
		Else

			If nQtdx__ >= nQtdDom_
				aADd(aDomingo_,{ARWFRB->P8_FILIAL, ARWFRB->P8_MAT, ARWFRB->RA_NOME, ARWFRB->RA_TNOTRAB})
			EndIf
			
			nQtdx__ := 0 
			If (Dow(StoD(ARWFRB->P8_DATAAPO)) == 1) //DOMINGO
				nQtdx__++
			Endif
		
		EndIf

	nSq__++
	cChave := (ARWFRB->P8_FILIAL + ARWFRB->P8_MAT)
	ARWFRB->(dbSkip())
	EndDo
			
	If Select("ARWFRB") >0
		dbSelectArea("ARWFRB")
		dbCloseArea()
	EndIf   

Return      


Static Function fGrvSPB() 

Local nPos__	:= 0 
Local xnx 		:= 0
Local nHrsD_	:= 0 

dbSelectArea("SPB")
dbSetOrder(1)
dbGoTop()

For xnx := 1 To Len(aDomingo_)
	
	nHrsD_ := 0 
	nPos__ := 0 	     
	If (nPos__ := ASCAN(aTrn__,{|x| x[1]  == AllTrim(aDomingo_[xnx,4]) })) > 0   
		nHrsD_	:= aTrn__[nPos__,2]
	EndIf

	If nHrsD_ > 0 

		If dbSeek(aDomingo_[xnx,1]+aDomingo_[xnx,2] + "299") //PB_FILIAL, PB_MAT, PB_PD, PB_CC, PB_DEPTO, PB_POSTO, PB_CODFUNC, PB_CONVOC, R_E_C_N_O_, D_E_L_E_T_
			RecLock('SPB',.F.)
		Else                  
			RecLock('SPB',.T.)
		EndIf   

			SPB->PB_FILIAL 	:= aDomingo_[xnx,1]
			SPB->PB_MAT		:= aDomingo_[xnx,2]
			SPB->PB_PD	    := "299"
			SPB->PB_TIPO1   := "H"
			SPB->PB_HORAS	:= nHrsD_
			SPB->PB_DATA	:= StoD(cPerFim_)
			SPB->PB_CC		:= '0882480080'
			SPB->PB_TIPO2	:= "I"

		SPB->(MsUnLock())
		lFez_		:= .T.
	
	Else
		FWAlertWarning("Filial: " + aDomingo_[xnx,1] + " - Matricula: " + aDomingo_[xnx,2] + " sem carga horaria diaria !", "Atencao !")
	EndIf

Next

Return     

Static Function fLogx_()

Local nxn		:= 0 
Local cPathArq	:= "C:\TEMP\DOMINGO_GLOVO.XML"
Local oExcel 	:= FWMSEXCEL():NEW()  

//TRATAMENTO PARA CRIACAO DO ARQUIVO//
fErase(cPathArq)

If At(".",Alltrim(cPathArq)) > 0 
	cPathArq := Substr(cPathArq,1,At(".",Alltrim(cPathArq))) + "XML"
Else
	cPathArq := AllTrim(cPathArq) + ".XML"
EndIF  

OEXCEL:ADDWORKSHEET	("DOMINGO_GLOVO") 
OEXCEL:ADDTABLE 	("DOMINGO_GLOVO", "DETALHE")   
OEXCEL:ADDCOLUMN	("DOMINGO_GLOVO", "DETALHE",'FILIAL'	  	 			,1 ,1) 
OEXCEL:ADDCOLUMN	("DOMINGO_GLOVO", "DETALHE",'MATRICULA'		  			,1 ,1) 
OEXCEL:ADDCOLUMN	("DOMINGO_GLOVO", "DETALHE",'NOME'		 				,1 ,1) 

For nxn := 1 To Len(aDomingo_)
	oExcel:ADDROW		("DOMINGO_GLOVO", "DETALHE",{aDomingo_[nxn,1],;
												 	 aDomingo_[nxn,2],;
												     aDomingo_[nxn,3]})
Next

/*
CRIANDO E FECHANDO O ARQUIVO XML
*/                                              
oExcel:ACTIVATE()
oExcel:GETXMLFILE( cPathArq )
oExcel := FreeObj(oExcel)

FWAlertSuccess("LOG gerado no diretorio C:\TEMP\", "Arquivo Gerado!")

return


Static Function fCarSr6()

Local cQuy_	:= ""


	aTrn__		:= {}
	
	cQuy_ := ""
	cQuy_ += "SELECT R6_TURNO, R6_XHRSDIA FROM "
	cQuy_ += RetSqlName("SR6") + " SR6 "
	cQuy_ += "WHERE 1 = 1 "
	cQuy_ += "AND SR6.D_E_L_E_T_ <> '*' "
	cQuy_ += "ORDER BY R6_TURNO "
	cQuy_ := CHANGEQUERY(cQuy_)

	If Select("ARWFRC") > 0
		dbSelectArea("ARWFRC")
		dbCloseArea()
	EndIf

	TCQUERY cQuy_ NEW ALIAS "ARWFRC"

	DBSelectArea("ARWFRC")
	dbGoTop()

	While !ARWFRC->(EOF())
		aADd(aTrn__,{ARWFRC->R6_TURNO,ARWFRC->R6_XHRSDIA})
	ARWFRC->(dbSkip())
	EndDo
			
	If Select("ARWFRC") >0
		dbSelectArea("ARWFRC")
		dbCloseArea()
	EndIf   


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
