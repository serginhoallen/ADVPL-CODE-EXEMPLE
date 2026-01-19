#INCLUDE "Protheus.ch"
#include "TopConn.ch"

user function pmpf
   Private cAlias  :="SZS"
   Private cTitle  :="Tabela PMPF"
   Private cDel    :=NIL   // "U_DelOk()" // Função a ser executada ao deletar o registro. Pode-se utilizar ExecBlock.
   Private cOk     :=NIL   // "U_COK()"   // Função a ser executada ao clicar no botão OK para gravar o registro(inclusão e alteração). Pode-se utilizar ExecBlock.
   Private aRotAdic:={{ "Importa Tabela","U_PMPF01", 0 , 3 }} 
   Private bPre    :=NIL   // {||MsgAlert('Chamada antes da função')}
   Private bOK     :=NIL   // {||MsgAlert('Chamada ao clicar em OK'), .T.}
   Private bTTS    :=NIL   // {||MsgAlert('Chamada durante transacao')}
   Private bNoTTS  :=NIL   // {||MsgAlert('Chamada após transacao')}    
   Private aAuto   :=NIL 
   Private nOpcAuto:=NIL 
   Private aButtons:=NIL   // {{ "PRODUTO", {|| MsgAlert("Teste")}, "Teste", "Botão Teste" }}
   Private aACS    :=NIL 
   Private cTela   :=NIL 
   Private lMenuDef:=NIL   // .t.
   AxCadastro(cAlias, cTitle, cDel, cOk, aRotAdic, bPre, bOK, bTTS, bNoTTS, aAuto, nOpcAuto, aButtons, aACS, cTela, lMenuDef)
 return
 //****************************************
user function PMPF01
   Local aPergs   := {}
   Local cArquivo := space(150)
   Local aRet	   := {}
   local cArq     := ""
   Local nHandle
   aAdd( aPergs ,{6,"Arquivo",cArquivo,"",,"", 90 ,.T.,"Arquivos .CSV |*.CSV","C:\",GETF_LOCALHARD+GETF_LOCALFLOPPY+GETF_NETWORKDRIVE})
   If !ParamBox(aPergs ,"Importar Arquivo",aRet)
      Aviso("Processo cancelado")
      RETURN
   EndIf
   cArq:=alltrim(aRet[1])
   nHandle := FT_FUse(cArq)
   if nHandle = -1
      aviso("Arquivo Invalido")
      return
   endif
   //---------------------------
   cqry:="UPDATE "+RetSqlName("SZS")+" SET D_E_L_E_T_='*' WHERE ZS_FILIAL='"+xFilial("SZS")+"' AND D_E_L_E_T_<>'*'"
   tcsqlexec(cqry)
   DbSelectArea("SZS")
   dbgotop()
   MsAguarde({|| PMPF02()}, "Aguarde...", "Processando Registros...")
   //---------------------------
return    
//****************************************
static function PMPF02
   local aCampos  := {}
   local zsultalt := dtos(date())+" "+time()
   local zsfilial := xfilial("SZS")
   local nAtual   := 1
   FT_FGoTop()
   cLast := str(FT_FLastRec(),5,0)
   do While !FT_FEOF()
      MsProcTxt("Importando " + str(nAtual,5,0) + " de " + cLast + "...")
      nAtual++
      cLine   := FT_FReadLn()
       nRecno  := FT_FRecno()
       aCampos := StrToKarr(cLine,";")
       zsgtin  := AllTrim(    aCampos[1])
       if zsgtin=="GTIN"
          FT_FSKIP()
          loop
       endif   
       zsdescri:= AllTrim(    aCampos[2])
       zsmultip:= val(strtran(aCampos[3],",","."))
       zspmpf  := val(strtran(aCampos[4],",","."))
       DbSelectArea("SZS")       
       reclock("SZS",.t.)
       szs->zs_filial:=zsfilial
       szs->zs_gtin  :=zsgtin
       szs->zs_descri:=zsdescri
       szs->zs_multip:=zsmultip
       szs->zs_pmpf  :=zspmpf
       szs->zs_ultalt:=zsultalt
       MsUnlock()
       FT_FSKIP()
    Enddo
    FT_FUSE()
    DbSelectArea("SZS")
    DbSetOrder(1)
    dbgotop()
 return
//****************************************
