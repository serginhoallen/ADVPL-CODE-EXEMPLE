
#include 'protheus.ch'
#include 'TOTVS.CH'
#INCLUDE 'RWMAKE.CH'
#include 'topconn.ch'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE "TbiConn.ch"
#INCLUDE "AP5MAIL.CH"

User Function LFGPCBN()
	Private cNota		:= Space(len(SF2->F2_DOC) )
	Private cSerie		:= Space(len(SF2->F2_SERIE) )
	SetPrvt("oDlg1","oSay1","oSay2","oSay3","oSay4","oSay5","oSay6","oSay7","oSay8","oSay9","oSay10","oSay11")
	SetPrvt("oGet2","oGet3","oGet4","oGet5","oGet6","oGet7","oGet8","oGet9","oGet10","oGet11","oBtn1","oBtn2")
	SetPrvt("oGet12")
	oDlg1 	:= MSDialog():New( 092,232,350,594,"Gera PCBN",,,.F.,,,,,,.T.,,,.T. )
	oSay1 	:= TSay():New(008,016,{||"Nota.:"		},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oSay2 	:= TSay():New(020,016,{||"Serie:"		},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oGet1 	:= TGet():New(008,056,{|u| If(PCount()>0,cNota	 :=u,cNota	 	)},oDlg1,060,008,''			 ,	,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SF2"   ,"cNota"	,,)
	oGet2 	:= TGet():New(020,056,{|u| If(PCount()>0,cSerie	 :=u,cSerie 	)},oDlg1,060,008,''			 ,	,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,""		,"cSerie" 	,,)
	oBtn1 	:= TButton():New( 40,016,"Executar",oDlg1,{||carganf()}	,037,012,,,,.T.,,"",,,,.F. )
	oBtn2 	:= TButton():New( 40,064,"Limpar"  ,oDlg1,{||limpa()}		,037,012,,,,.T.,,"",,,,.F. )
	oBtn3 	:= TButton():New( 40,112,"Sair"    ,oDlg1,{||oDlg1:End()}	,037,012,,,,.T.,,"",,,,.F. )
	oDlg1:Activate(,,,.T.)
Return

static function carganf()
// Executará os teste da existencia de Nota 
	Local cMsgRet := ''
	SF2->(DbSetorder(1))
	if !(SF2->(dbseek(xFilial("SF2")+cNota+cSerie)))
       Alert ("Nota Fiscal não encontrada !")
    else 
       cMsgRet:=U_GERAPCBN(cNota,cSerie)   
    endif
	if len(alltrim(cMsgRet))>0
	    Alert(cMsgRet)
	endif
return(.t.)

static function limpa
	cNota		:= Space(len(SF2->F2_DOC) )
	cSerie		:= Space(len(SF2->F2_SERIE) )
return(.t.)
