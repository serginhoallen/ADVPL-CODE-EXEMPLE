#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#Include "Totvs.Ch"
#include "topconn.ch"

#ifdef SPANISH
		#define LEEF001 "Cambio exitoso de la fecha de finalización anticipada"
		#define LEEF002 "Cambiar campos de contrato"
		#define LEEF003 "Dt. Clausura"
		#define LEEF004 "Informar. Añadir Factura"

#else
	#ifdef ENGLISH
		#define LEEF001 "Successful Early End Date Change"
		#define LEEF002 "Changing contract fields"
		#define LEEF003 "Dt. Closing"
		#define LEEF004 "Inform. additional invoice"
    #else
		#define LEEF001 "Alteração da Data de Encerramento Antecipada realizada com sucesso"
		#define LEEF002 'Alterando campos do contrato'
		#define LEEF003 "Dt. Encerramento"
		#define LEEF004 "Infor Adic. Inv/NF"
   #endif
#endif



//--------------------------------------------------------------------------
User Function AltDataE()
//--------------------------------------------------------------------------

PRIVATE oDlg
Private dData:=CN9->CN9_DTECOR
Private cInfAd:=CN9->CN9_INFADI
PRIVATE oFont:= TFont():New("Arial",,14,.T.)
PRIVATE oSay

ShowTela()

Return NIL

//--------------------------------------------------------------------------
STATIC FUNCTION ShowTela()
//--------------------------------------------------------------------------
DEFINE MSDIALOG oDlg FROM 0,0 TO 180,750 PIXEL TITLE LEEF002

oSay := TSay():New( 20, 05, {|| LEEF003 },oDlg,, oFont,,,, .T., CLR_BLACK,CLR_WHITE )
oSay := TSay():New( 37, 05, {|| LEEF004},oDlg,, oFont,,,, .T., CLR_BLACK,CLR_WHITE )
oSay:lTransparent:= .F.                             

If POSICIONE("CN1",1,xFilial("CN1")+CN9->CN9_TPCTO,"CN1_ALTDT")=="1"
	@ 22,60 MSGET oData VAR dData PICTURE "@D" WHEN .T. SIZE 55, 10 OF oDlg PIXEL HASBUTTON
ELSE
	@ 22,60 MSGET oData VAR dData PICTURE "@D" WHEN .F. SIZE 55, 10 OF oDlg PIXEL HASBUTTON
end
@ 35,60 MSGET oInfAd VAR cInfAd SIZE 250, 10 OF oDlg PIXEL HASBUTTON

oSButton1 := SButton():New( 60,10,1,{||grvData()}  ,oDlg,.T.,,)
oSButton2 := SButton():New( 60,40,2,{||Close(oDlg)},oDlg,.T.,,)

ACTIVATE MSDIALOG oDlg CENTERED

RETURN NIL


//--------------------------------------------------------------------------
// Grava dados da alteracao
STATIC FUNCTION grvData()
//--------------------------------------------------------------------------
//local	nDiasTrab:=0
//local   nDiasUteis:=0
local   cQry := ""

cQuery:=" UPDATE "+RETSQLNAME("CN9")+" "
cQuery+=" SET CN9_DTECOR ='"+dToS(dData)+"',"
cQuery+=" CN9_INFADI = '"+cInfAd+"'" "
cQuery+=" WHERE CN9_FILIAL='"+xFilial("CN9")+"'"
cQuery+=" AND CN9_NUMERO ='"+CN9_NUMERO+"'"
cQuery+=" AND CN9_REVISA ='"+CN9_REVISA+"'"
cQuery+=" AND CN9_TIPREV ='"+CN9_TIPREV+"'"
cQuery+=" AND D_E_L_E_T_=''"

nRet:=TcSqlExec(cQuery)
If nRet<>0
	Alert(TCSQLERROR())
Else
	MSGINFO(LEEF001 + '!!!')
End

IF Posicione("CN1",1,xFilial("CN1")+CN9->CN9_TPCTO,"CN1_MEDTP")<>'A'
	RETURN NIL
End

cQry := " SELECT CNA_NUMERO, CNA.CNA_CRONOG,CNA.CNA_CLIENT,CNA.CNA_LOJACL,CN9.CN9_PIPEL,CN9_DTECOR, CN9_TPCTO,CNF.R_E_C_N_O_ RECCNF "
cQry += " FROM "+RetSQLName('CNF')+" CNF, "+RetSQLName('CNA')+" CNA,"+RetSQLName('CN9')+" CN9 "
cQry += " WHERE CNF.CNF_FILIAL = '"+xFilial('CNF')+"' AND "
cQry += " CNA.CNA_FILIAL = '"+xFilial('CNA')+"' AND "
cQry += " CN9.CN9_FILIAL = '"+xFilial('CN9')+"' AND "
cQry += " CN9.CN9_NUMERO = '"+CN9_NUMERO+"' AND "
cQry += " CN9.CN9_REVISA = '"+CN9_REVISA+"' AND "
cQry += " CNF.CNF_NUMERO = CNA.CNA_CRONOG AND  "
cQry += " CNF.CNF_CONTRA = CNA.CNA_CONTRA AND  "
cQry += " CNF.CNF_REVISA = CNA.CNA_REVISA AND  "
cQry += " CNF.CNF_CONTRA = CN9.CN9_NUMERO AND "
cQry += " CNF.CNF_REVISA = CN9.CN9_REVISA AND "
cQry += " CN9.D_E_L_E_T_ = ' ' AND  "
cQry += " CNA.D_E_L_E_T_ = ' ' AND "
cQry += " CNF.D_E_L_E_T_ = ' '  AND "
cQry += " CNF.CNF_DTREAL='' "
cQry += " ORDER BY CNF_NUMERO,CNF_PARCEL "

If Select("TMP") <> 0
	DBSelectArea("TMP")
	TMP->( DBCloseArea() )
EndIf

TCQUERY cQry NEW ALIAS "TMP"

//aqui usa CN9_DTECOR ao inves de CN9_DTFIME
aPeriods:=U_fCalPer(CN9->CN9_PIPEL,CN9->CN9_TRAIN,CN9->CN9_DTINIC,CN9->CN9_BILSTA,STOD(TMP->CN9_DTECOR))
nDifSald:=0

DbSelectArea("TMP")
WHILE !EOF()
	
	dbSelectArea("CNF")
	dbgoTo(TMP->RECCNF)
	
	DBSELECTAREA("CNB")
	dbSetOrder(1)
	dbSeek(xFilial("CNB")+CN9->CN9_NUMERO+CN9->CN9_REVISA+TMP->CNA_NUMERO) //CONTRATO+REVISA+NUMERO PLANILHA
	
	dbSelectArea("CNF")
	
	dDtIPipe:=IF(aPeriods[1,1]> CNF->CNF_DTAINI , aPeriods[1,1], CNF->CNF_DTAINI)
	dDtFPipe:=if(aPeriods[1,2]< CNF->CNF_DTAFIM , aPeriods[1,2] ,CNF->CNF_DTAFIM)
	
	dDtITrai:=IF(aPeriods[2,1]> CNF->CNF_DTAINI , aPeriods[2,1], CNF->CNF_DTAINI)
	dDtFTrai:=if(aPeriods[2,2]< CNF->CNF_DTAFIM , aPeriods[2,2] ,CNF->CNF_DTAFIM)
	
	dDtIFull:=IF(aPeriods[3,1]> CNF->CNF_DTAINI , aPeriods[3,1], CNF->CNF_DTAINI)
	dDtFFull:=if(aPeriods[3,2]< CNF->CNF_DTAFIM , aPeriods[3,2] ,CNF->CNF_DTAFIM)
	
	nPipeL := U_DiasUteis(dDtIPipe,dDtFPipe,CN9->CN9_CALEND)
	nTrain := U_DiasUteis(dDtITrai,dDtFTrai,CN9->CN9_CALEND)
	nFull  := U_DiasUteis(dDtIFull,dDtFFull,CN9->CN9_CALEND)
	
	//aqui usa CN9_DTECOR ao inves de CN9_DTFIME

	nUteis := U_DiasUteis(iF(CNF->CNF_DTAINI<CN9->CN9_DTINIC,CN9->CN9_DTINIC,CNF->CNF_DTAINI),IF(CNF->CNF_DTAFIM>CN9->CN9_DTFIME,CN9->CN9_DTFIME,CNF->CNF_DTAFIM ),CN9->CN9_CALEND) 
	///nUteis := U_DiasUteis(iF(CNF->CNF_DTAINI<CN9->CN9_DTINIC,CN9->CN9_DTINIC,CNF->CNF_DTAINI),IF(CNF->CNF_DTAFIM>STOD(TMP->CN9_DTECOR),STOD(TMP->CN9_DTECOR),CNF->CNF_DTAFIM ),CN9->CN9_CALEND)
	nVlrDUtil:= CNB->CNB_RATE / 2 /nUteis
	
	nValParc:= (nPipeL * 0) + Round(( nTrain * nVlrDUtil * CN9->CN9_RATEP/100 ) + ( nFull * nVlrDUtil ) ,2)
	
	nDifSald+=(CNF->CNF_SALDO-nValParc)
	nvalAnt:=CNF->CNF_VLPREV 

	RecLock("CNF",.f.)
	If Val(CNF->CNF_PARCEL)==CNF->CNF_MAXPAR
		CNF->CNF_VLPREV := nDifSald
		CNF->CNF_SALDO  := nDifSald       
	ELSE
		CNF->CNF_VLPREV := nValParc
		CNF->CNF_SALDO  := nValParc       
	END	
	MSUnlock()
	//alert('Alterei parcela '+CNF->CNF_PARCEL+" de "+Str( nvalAnt,11,2) + " para "+str(CNF->CNF_SALDO,11,2))
				MSGBOX(	'Pipeline = '+Dtoc(aPeriods[1,1])+" "+Dtoc(aPeriods[1,2])+chr(10)+chr(13)+;
			        'Training = '+Dtoc(aPeriods[2,1])+" "+Dtoc(aPeriods[2,2])+chr(10)+chr(13)+;
			        'Full = '+Dtoc(aPeriods[3,1])+" "+Dtoc(aPeriods[3,2])+chr(10)+chr(13)+;
			        'Parcela = '+CNF->CNF_PARCEL+' '+Dtoc(CNF->CNF_DTAINI)+" "+Dtoc(CNF->CNF_DTAFIM)+chr(10)+chr(13)+;
			        'Medição = '+Dtoc(CNF->CNF_PRUMED)+chr(10)+chr(13)+;
			        'Per Pipeline Parc = '+Dtoc(dDtIPipe)+" "+Dtoc(dDtFPipe)+"  Uteis="+str(nPipeL,2)+chr(10)+chr(13)+;
			        'Per Training Parc = '+Dtoc(dDtITrai)+" "+Dtoc(dDtFTrai)+"  Uteis="+str(nTrain,2)+chr(10)+chr(13)+;
			        'Per Full Parc = '+Dtoc(dDtIFull)+" "+Dtoc(dDtFFull)+"  Uteis="+str(nFull,2)+chr(10)+chr(13)+;
			        'Rate $ = '+Str(CNB->CNB_RATE,11,2)+'  % Train '+Str(CN9->CN9_RATEP,11,2)+ chr(10)+chr(13)+;
			        'Parcela = '+Str(CNF->CNF_VLPREV,11,2)+chr(10)+chr(13)+;
			        'Valor Anterior ='+Str(nvalAnt,11,2)         )

	
	dbSelectArea("TMP")
	dbskip()
Enddo


Close(oDlg)

RETURN NIL





User Function AjDtMd()
	Local cNumero	:= CN9->CN9_NUMERO
	Local cRevisa	:= CN9->CN9_REVISA
	Local ACNFDAT	:= {}
	Local dDataI	:= CN9->CN9_DTINIT
	Local dDataF	:= CN9->CN9_DTINIT
	Local aAreGet := getarea()
	CNA->(dbSetOrder(1)) //-- CNA_FILIAL+CNA_CONTRA+CNA_REVISA+CNA_NUMERO
	If CNA->(MsSeek(xFilial("CNA")+cNumero+cRevisa))
		While !CNA->(EOF()) .And. CNA->(CNA_CONTRA+CNA_REVISA) == cNumero+cRevisa
			CNF->(dbSetOrder(1)) //CNF_FILIAL+CNF_NUMERO+CNF_CONTRA+CNF_REVISA
			CNF->(MsSeek(xFilial("CNF")+CNA->CNA_CRONOG+cNumero+cRevisa))
			While !CNF->(EOF()) .And. CNA->CNA_CRONOG+cNumero+cRevisa == CNF->(CNF_NUMERO+CNF_CONTRA+CNF_REVISA)
				dDataMed:=CNF->CNF_PRUMED
				dDataI := CNF->CNF_DTAINI
				dDataF:= CNF->CNF_DTAFIM
				aadd(aCNFdat,{CNF->(Recno()),CNF->CNF_COMPET,dDataI,dDataF,dDataMed,CNF->CNF_PARCEL})
				CNF->(dbSkip())
			EndDo
			CNA->(dbSkip())
		EndDo
		if len(aCNFdat) >0
			SHOWPARC(aCNFdat,cNumero+'/'+cRevisa)
		endif
	endif
	restarea(aAreGet)
return

Static Function SHOWPARC( aOptions,CContr )
	Local oDlgPgt
	Local aListBox1 := {}
	Local oListBox1
	DEFINE MSDIALOG oDlgPgt TITLE "Parcelas de Medição Contrato : "+CContr FROM C(327),C(448) TO C(570),C(845) PIXEL
	aListBox1:= aOptions
	@ C(005),C(005) ListBox oListBox1 Fields HEADER "Parc.","Compt.","Dt.Ini","Dt.Fim","Dta.Prevista/Med." Size C(180),C(100) Of oDlgPgt Pixel ColSizes 10,10,10,15,15
	oListBox1:SetArray( aListBox1 )
	oListBox1:bLine := { || { aListBox1[ oListBox1:nAT, 06 ],aListBox1[ oListBox1:nAT, 02 ], dtoc(aListBox1[ oListBox1:nAT, 03 ]), dtoc(aListBox1[ oListBox1:nAT, 04 ]), dtoc(aListBox1[ oListBox1:nAT, 05 ]) } }
	oBtn1 := TButton():New( 140,004,"Ajustar",oDlgPgt,{|| U_TelAJDt(@aListBox1,oListBox1:nAT),oListBox1:refresh()},40,012,,,,.T.,,"",,,,.F. )
	oBtn2 := TButton():New( 140,055,"Gravar(CNF)",oDlgPgt,{|| GRVCMPCNF(aListBox1),oDlgPgt:End()},40,012,,,,.T.,,"",,,,.F. )
	ACTIVATE MSDIALOG oDlgPgt CENTERED
Return

Static function GRVCMPCNF(aDados)
	Local nK := 0
	For nk:=1 to len(aDados)
		nRecno:=aDados[nk,1] //  CNF->(Recno())
		dDataI:=aDados[nk,3] //  dDataI
		dDataF:=aDados[nk,4] //  dDataF
		dDataMed:=aDados[nk,5] //  dDataMed
		CNF->(DbGoto(nRecno))
		if (CNF->CNF_DTAINI<>dDataI .or. CNF->CNF_DTAFIM<>dDataF .or. CNF->CNF_PRUMED<>dDataMed)
			if Reclock("CNF",.f.)
				CNF->CNF_DTAINI:=dDataI
				CNF->CNF_DTAFIM:=dDataF
				CNF->CNF_PRUMED:=dDataMed
				CNF->(MSUNLOCK())
			endif
		endif
	Next
return

User Function TelAJDt(aDados,nOpc)
	Local dDtaIni	:= ctod('')
	Local dDtafim 	:= ctod('')
	Local cParc		:= "Parc. :" + aDados[nOpc,6]
	Local cCompt	:= "Compet:"+ aDados[nOpc,2]
	dDtaIni	:= aDados[nOpc,3]
	dDtafim := aDados[nOpc,4]
	SetPrvt("oDlg1","oSay1","oSay2","oSay3","oSay4","oBtn1","oBtn2","oGet1","oGet2")
	oDlg1      := MSDialog():New( 092,232,220,429,"Ajustar Datas",,,.F.,,,,,,.T.,,,.T. )
	oSay1      := TSay():New( 017,004,{||"Data Inicio :"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oSay2      := TSay():New( 002,005,{||cParc},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oSay3      := TSay():New( 002,044,{||cCompt},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,045,008)
	oSay4      := TSay():New( 029,004,{||"Data Final  :"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oBtn1      := TButton():New( 040,004,"Atualizar",oDlg1,{|| aDados[nOpc,3] := dDtaIni,aDados[nOpc,4] := dDtafim , oDlg1:End()},035,012,,,,.T.,,"",,,,.F. )
	oBtn2      := TButton():New( 040,052,"Sair",oDlg1,{||oDlg1:End()},033,012,,,,.T.,,"",,,,.F. )
	oGet1      := TGet():New( 016,045,{|u| If(PCount()>0,dDtaIni:=u,dDtaIni)},oDlg1,039,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","",,)
	oGet2      := TGet():New( 028,044,{|u| If(PCount()>0,dDtafim:=u,dDtafim)},oDlg1,040,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","",,)
	oDlg1:Activate(,,,.T.)
Return()
