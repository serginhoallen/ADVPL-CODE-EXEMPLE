#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#include "TOTVS.ch"

user Function valSenha(cVSTit, cModulo)  
   // Autonomo - Katieli - Novembro/2019 : função ajustada para uso em outras rotinas para validar apenas a autorização de alteração.
   // função usada como padrão é a PrcEsp do fonte T11(Leef Tecnologia - Paulo Machado - Dezembro/2018)
   // --------------------------------------------------------------------------------------------------------------------------------
   local lRetVS:=.f.
   Private aCVShfNom:={}
   Private aCVShfSen:={}
   Private aCVSMtCod:={}
   Private aCVSMtDsc:={}
   Private oCVSSenha  := Space(8)
   Private oCVSAutor 
   Private oCVSMotivo 
   Private ok 
   Default cModulo = ''
   
   //Default cVSTit := 'Titulo Padrao'
   SetPrvt("oDSenha","oCVSSay1","oCVSSay2","oCVSSay3","oCVSBtn2","oCVSGet1","oCVSGet2","oCVSBox1","oCVSBox2")
   u_CrgX5(aCVSMtDsc, aCVSMtCod, "1X")
   dbselectarea("Z04")
   dbsetorder(1)  // filial+nome
   dbgotop()
   do while !eof()
	if ALLTRIM(Z04->Z04_MSBLQL) == '2' .AND. (ALLTRIM(Z04->Z04_MODULO) == alltrim(cModulo) .or. ALLTRIM(Z04->Z04_MODULO) == '' )//ALLTRIM(Z04->Z04_CODPRT) <> '000136' .and. ALLTRIM(Z04->Z04_CODPRT) <> '000422'
      aadd(aCVShfNom, Z04->Z04_NOME)
      aadd(aCVShfSen, Z04->Z04_SENHA)
	endIf 
      dbskip()
	  
   enddo
   if len(aCVShfNom)==0 .or. len(aCVSMtDsc)==0
      msgAlert("Cadastre Administradores e Motivos","Falta Z04 e SX5(1X)")
      return .t.
   endif
   oDSenha  := MSDialog():New( 092,232,348,578,cVSTit,,,.F.,,,,,,.T.,,,.T. )
   oCVSSay2  := TSay():New( 024,012,{||"Autorizado Por"},oDSenha,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,052,008)
   oCVSSay3  := TSay():New( 044,012,{||"Senha"},oDSenha,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oCVSBox1 := TComboBox():New( 032,012,{|u| If(PCount()>0,oCVSAutor:=u,oCVSAutor)},aCVShfNom,144,010,oDSenha,,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,oCVSAutor )
   oCVSGet2  := TGet():New( 052,012,{|u| If(PCount()>0,oCVSSenha:=u,oCVSSenha)},oDSenha,060,008,'@K',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.T.,"","oCVSSenha",,)
   //oCVSBox2 := TComboBox():New( 072,012,{|u| If(PCount()>0,oCVSMotivo:=u,oCVSMotivo)},aCVSMtDsc,144,010,oDSenha,,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,oCVSMotivo )
   oCVSBtn1  := TButton():New( 096,036,"Confirmar",oDSenha,{||lRetVS:=u_cfmpresp()},037,012,,,,.T.,,"",,,,.F. )
   oCVSBtn2  := TButton():New( 096,092,"Cancelar",oDSenha,{||oDSenha:End()},037,012,,,,.T.,,"",,,,.F. )
   
   oDSenha:Activate(,,,.T.)
   
Return lRetVS


//*****************************************
user function cfmpresp 
   local lret:=.t.
   if aCVShfSen[oCVSBox1:nAt]<>oCVSSenha
      msgalert("Senha Invalida ","Acesso negado")
      lret:=.f.
   else
      lret := .t.
   endif
   oDSenha:End()
return lret