#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#include "TOTVS.ch"
//--------Leef - Douglas - Agosto/2022 ------------
//---- CH58435 ------------------------------------
//-------------------( Lógico, Título, valor, variável ref., módulo)
user Function Vsenha1(pRLog,cTit,xValor,pxret,cModulo) 
	Local lRet:=.f.
	Private cCSenha  := Space(8)
	Private nCAutoriz
	Private cLog     := cTit
    Private cJustif  := Space(250)
	Private nCPrEsp  := 0
	Private cXvalor  := xValor
	Default pRLOg    := .t.   // se espera retorno logico (não atribui campos)
	Default cModulo  := ''
	
	SetPrvt("oCDlg1","oCSay1","oCSay2","oCSay3","oCSay4","oCBtn1","oCBtn2","oCGet1","oCGet3","oCCBox1","oCCBox2")
			
	aChfCod:={}
	aChfNom:={}
	aChfSen:={}
	dbselectarea("Z04")
	dbsetorder(1)  // filial+nome
	dbgotop()
	do while !eof()
		if (ALLTRIM(Z04->Z04_MSBLQL) == '2' .AND. ALLTRIM(Z04->Z04_MODULO) == alltrim(cModulo) .or. empty(Z04->Z04_MODULO))
			aadd(aChfCod, Z04->Z04_CODPRT)
			aadd(aChfNom, Z04->Z04_NOME)
			aadd(aChfSen, Z04->Z04_SENHA)
		EndIf
		dbskip()
	enddo
	if len(aChfNom)==0
		msgAlert("Cadastre Administradores","Falta Z04")
		return .t.
	endif

    oCDlg1  := MSDialog():New( 092,232,348,578,cTit,,,.F.,,,,,,.T.,,,.T. )
	oCSay3  := TSay():New( 044,012,{||"Autorizado Por"},oCDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,052,008)
	oCSay4  := TSay():New( 064,012,{||"Senha"},oCDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
    //oCSay5  := TSay():New( 084,012,{||"Justificativa"},oCDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	if Valtype(cXvalor) <>"U"
	   oCSay2  := TSay():New( 024,012,{||"Novo Valor"},oCDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,048,008)	
	   cmsk:="@!"
	   if Valtype(cXvalor) =="N"
	      cmsk:="@E 999,999,999.99999"
	   endif
	    oCGet4  := TGet():New( 032,012,{|u| If(PCount()>0,cXvalor:=u,cXvalor)},oCDlg1,060,008,cmsk,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cXvalor",,) // CH58435
	endif
	oCCBox1 := TComboBox():New( 052,012,{|u| If(PCount()>0,nCAutoriz:=u,nCAutoriz)},aChfNom,144,010,oCDlg1,,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,nCAutoriz )
	oCGet3  := TGet():New( 072,012,{|u| If(PCount()>0,cCSenha:=u,cCSenha)},oCDlg1,060,008,'@K',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.T.,"","cCSenha",,)
	oCGet4  := TGet():New( 092,012,{|u| If(PCount()>0,cJustif:=u,cJustif)},oCDlg1,144,010,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cJustif",,) // CH58435
	oCBtn1  := TButton():New( 116,036,"Confirmar",oCDlg1,{||lRet:=u_cfmalt()},037,012,,,,.T.,,"",,,,.F. )
	oCBtn2  := TButton():New( 116,092,"Cancelar",oCDlg1,{||ocDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
	oCDlg1:Activate(,,,.T.)

	if lret
	   IF Valtype(cXvalor) <> "U"
          pxret:=cxvalor
	   ENDIF	  
	endif
	
Return lRet
//*****************************************
User function cfmalt()  
   // confirmação da alteração, valida senha e grava log na Z10010
   //Leef - Douglas - Agosto/2022
   local lret    :=.t.
   local cLogTxT := ''
   //if empty(cJustif)
   //   alert("informe a justificativa.")  // removido por ordem do cleiton 23/08/22
   //   return .f.
   //endif
   if achfsen[oCCBox1:nAt]<>cCSenha
      msgalert("Senha Invalida ","Acesso negado")
      lret:=.f.
   else
      cLogTxT := cLog +CValToChar(cXvalor)
	   //        USRADM              , USRCCN      , COTA       , ITEM  cbitem    , PROD  pProd   , HIST   , pJust
	   u_logccn( achfCod[oCCBox1:nAt], SUA->UA_VEND, c5Codigo   ,                 ,               , cLogTxT, cJustif )
   endif
   ocDlg1:End()
return lret
//*****************************************
