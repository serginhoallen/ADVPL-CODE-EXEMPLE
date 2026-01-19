//{IX} ================================================================================
//{IX} 000009 = user function AfterLogin
//{IX} 000058 = static function fecha
//{IX} 000065 = user function Anivers
//{IX} ================================================================================
#INCLUDE "Protheus.ch"
#include "TopConn.ch"
//******************************************
user function AfterLogin
   // leef - Machado - 63706 - 31/01/23
   local cQry   := ""
   local cMes   := padl(month(date()),2,'0')
   local cDia   := padl(day(date()),2,'0')
   local aRaArea:= getarea()
   local aNivers:= {}
   private cDirRA := "C:\ZANIV"
   private lCheck := .f.
   dbselectarea("SZ3")
   IF !EXISTDIR(cDirRA)
      MAKEDIR(cDirRA)
   endif
   cDirRA:=cDirRA+"\d"+dtos(date())+".blq"
   if file(cDirRA)
      restarea(aRaArea)
      RETURN
   endif
   cqry:="SELECT Z3_NOME, Z3_MES, Z3_DIA, Z3_DEPTO"
   cqry+=" FROM "+retsqlname("SZ3")+" Z3"
   cqry+=" WHERE Z3_DIA='"+cDia+"' AND Z3_MES='"+cMes+"' AND Z3_ATIVO<>'2'"
   cqry+=" AND D_E_L_E_T_<>'*'"
   cqry+=" ORDER BY Z3_NOME"
   tcquery cqry alias "QSZ3" new
   dbgotop()
   if eof()
      DBCLOSEAREA()
      restarea(aRaArea)
      RETURN
   endif
   do while !eof()
      aadd(aNivers, "Nome          : "+qsz3->z3_nome)
      aadd(aNivers, "Aniversario : "+qsz3->z3_dia+"/"+qsz3->z3_mes)
      aadd(aNivers, "Setor            : "+qsz3->z3_depto)
      aadd(aNivers, "")
      dbskip()
   enddo
   DBCLOSEAREA()
   //----------------------------
   SetPrvt("oDlg1","oLBox1","oBtn1","oCBox1")
   oDlg1      := MSDialog():New( 092,232,441,735,"Aniversariantes do Dia !",,,.F.,,,,,,.T.,,,.T. )
   oLBox1     := TListBox():New( 004,004,,,236,140,,oDlg1,,CLR_BLACK,CLR_WHITE,.T.,,,,"",,,,,,, )
   oCBox1     := TCheckBox():New( 148,004,"Não Mostrar Novamente Hoje",{|u| If(PCount()>0,lCheck:=u,lCheck)},oDlg1,104,008,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
   oBtn1      := TButton():New( 148,200,"OK",oDlg1,{||fecha()},037,012,,,,.T.,,"",,,,.F. )
   oLBox1:aItems:=aNivers
   oDlg1:Activate(,,,.T.)
   restarea(aRaArea)
RETURN
//******************************************
static function fecha
   if lCheck
      memowrite(cDirRA, "Nao mostrar avisos de aniversario em "+dtoc(date()))
   endIf
   oDlg1:End()
return
//******************************************
user function Anivers
   // leef - Machado - 63706 - 31/01/23
   Private cAlias  :="SZ3"
   Private cTitle  :="Cadastro de Aniversariantes"
   Private cDel    :=NIL   // "U_DelOk()" // Função a ser executada ao deletar o registro. Pode-se utilizar ExecBlock.
   Private cOk     :=NIL   // "U_COK()"   // Função a ser executada ao clicar no botão OK para gravar o registro(inclusão e alteração). Pode-se utilizar ExecBlock.
   Private aRotAdic:=NIL   // {{ "Adicional","U_Adic", 0 , 6 }}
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
//******************************************
