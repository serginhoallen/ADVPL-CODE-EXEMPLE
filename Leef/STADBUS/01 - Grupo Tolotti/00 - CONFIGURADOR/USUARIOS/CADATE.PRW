#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
// Função em->Compras->Miscelanea->Restricao de Usuarios
//***************************************
User Function CADATE
    Local aRotAdic  :={} 
    Local cCadastro := "Restricao de Alteracao de Database Por Usuario"
    aadd(aRotAdic, {"Alteracao em Lote", "U_PLBLQUSR", 0, 4})  // altera em lote
    AxCadastro("ZLM", OemToAnsi(cCadastro),,, aRotAdic, ,,, , , ,, ,)
Return (.t.)
//***************************************
user function AfterLogin  // Seta ALT+D para alterar database
    SetKey(K_ALT_D, {|| u_GetDBase()})
return   
//**************************************************************************************
user function GETDBASE  // altera database
   local codusr := RetCodUsr()
   local rotina := FunName()
   Local aPergs := {}
   Local cPerg  := "Informe Nova Database"
   local zlmarea:= getarea()
   Local filzlm := xFilial("ZLM")
   Private dNData
   Private aRet
   DbSelectArea("ZLM")
   DbSetOrder(1)//filial/cod/rotina
   if !DBSeek(filzlm+CodUsr+'*') .and. !DBSeek(filzlm+CodUsr+Rotina)
      restarea(zlmarea)
       Alert("Usuário: "+codusr+" sem acesso a alterar a Database na rotina "+rotina+"")
      Return
   EndIf
   if ZLM->ZLM_MSBLQL == "1" .or. ZLM->ZLM_VALIDA <= date()  
      Alert("Validade da Autorização expirou. Solicite nova Autorização")
   else
      nAvan:= ZLM->ZLM_AVAN
      nRetr:= ZLM->ZLM_RETR
      aAdd(aPergs,{1,"Data" , date(), "", ".T.", "", ".T.", 80, .F.})
      If ParamBox(aPergs,cPerg,@aRet)
         dNData:=aret[1]
      else 
         restarea(zlmarea)
         return 
      Endif 
      // valida se dentro do range
      datamin:=date()-nRetr
      datamax:=date()+nAvan
      if dndata>=datamin .and. dndata<=datamax
         //se ok, seta database
         dDataBase:=dNData
         alert("Database agora eh : "+dtoc(dDatabase))
      else 
         alert("Database não pode se maior que "+dtoc(datamax)+" ou menor que "+dtoc(datamin)+".")    
      EndIf 
   EndIf   
   restarea(zlmarea)
return  
//******************************************************************************************************
User Function PLBLQUSR //
   local zlmarea  := getarea()
   Local aPergs   := {}
   Local filzlm   := xFilial("ZLM")
   Local ZLMCOD   := ZLM->ZLM_COD
   local ZLMVALIDA:= ZLM->ZLM_VALIDA
   Local ZLMMSBLQL:= VAL(ZLM->ZLM_MSBLQL)
   Private aRet
   aAdd(aPergs, {1, "Usuario"           ,ZLMCOD   , "@!"                      , ".T.","ZLM", ".T.", 80, .T.})
   aAdd(aPergs, {3, "Libera ou Bloqueia",ZLMMSBLQL, {"1=Bloqueia", "2=Libera"},090, ".T.", .t.})
   aAdd(aPergs, {1, "Valido até"        ,ZLMVALIDA, ""                        ,".T.","", ".T.", 80,  .t.})
   If !ParamBox(aPergs, "Informe os parâmetros", @aRet)
      return    
   EndIf
   ZLMCOD   :=aret[1]
   ZLMMSBLQL:=aret[2]
   ZLMVALIDA:=aret[3]
   DbSelectArea("ZLM")
   DbSetOrder(1)//filial/cod/rotina
   DbSeek(filzlm+ZLMCOD)
   do while !eof() .and. ZLMCOD==zlm->zlm_cod
      RecLock("ZLM", .F.)
	   ZLM->ZLM_MSBLQL:= str(ZLMMSBLQL,1,0)
	   ZLM->ZLM_VALIDA:= ZLMVALIDA
      ZLM->(MsUnlock())
	  dbskip()
   Enddo
   DbSeek(filzlm+ZLMCOD)
    restarea(zlmarea)
	alert("Alterações efetuadas com Sucesso !")
 Return .t.
 //************************************************************************************//
User Function ROTOK  // valida de rotina existe
   // chamado no valid do campo ZLM_ROTINA
   local lret:=.f.
   if alltrim(m->zlm_rotina)=="*"
      lret:=.t.
   elseif existblock(alltrim(m->zlm_rotina)) .or. Findfunction(alltrim(m->zlm_rotina)) .or. ;
          existblock("U_"+alltrim(m->zlm_rotina)) .or. Findfunction("U_"+alltrim(m->zlm_rotina))
      lret:=.t.
   else  
      alert("Rotina nao esta compilada no RPO !")
   Endif   
Return lret
//***************************************
