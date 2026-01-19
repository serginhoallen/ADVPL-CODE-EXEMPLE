//{IX} ================================================================================
//{IX} 000013 = User Function DevEmp  // Ferramenta para retorno de materiais ondem de produção
//{IX} 000066 = user function DevDel  // exclui registro
//{IX} 000074 = user function DevLeg  // apresenta legendas
//{IX} 000082 = user function DevBai  // baixa chamada pelo outras acoes
//{IX} 000086 = user function DevAltSc(aParam)  // baixa chamada pelo schedule
//{IX} 000110 = User Function DevAltEm(cDevFil, cDevOp, cDevCod, cDevInc)  // executa ajuste de empenho
//{IX} 000199 = static function lfconout(cMens)
//{IX} ================================================================================
#INCLUDE "Protheus.ch"
#INCLUDE "TopConn.ch"
//***********************************************
User Function DevEmp
   // Leef - Machado - CH. 62015 - 15/11/2022
   // tela para inclusao de intenção de devolução de empenho
   Private cCadastro  := "Devolução de Empenho - SCHALTER - 26/01/23"
   Private aRotina    := {}
   Private aColors    := {}
    //
   aadd(aRotina, {"Pesquisar" ,"AxPesqui",0,1})
   aadd(aRotina, {"Visualizar","AxVisual",0,2})
   aadd(aRotina, {"Incluir"   ,"AxInclui",0,3})
   aadd(aRotina, {"Excluir"   ,"u_DevDel",0,2})
   aadd(aRotina, {"Legenda"   ,"u_DevLeg",0,2})
   aadd(aRotina, {"Baixa"     ,"u_DevBai",0,2})
   //
   //
   MsgAlert('Os Empenhos serão baixados após a confirmação de recebimento pelo almoxarifado.', "Devolução de Empenho - SCHALTER")
   dbSelectArea("SZ1")
   dbSetOrder(1)
   oBrowse := fwMBrowse():New()
   oBrowse:SetAlias('SZ1')
   oBrowse:SetDescription( cCadastro )
   oBrowse:AddLegend( "empty(sz1->z1_dtcon)"                            , "DISABLE"   ,"Sem Confirmacao")
   oBrowse:AddLegend( "!empty(sz1->z1_dtcon) .and. empty(sz1->z1_dtbai)", "BR_AMARELO","Confirmado, não efetivado")
   oBrowse:AddLegend( "!empty(sz1->z1_dtbai)"                           , "ENABLE"    ,"Efetivado no Protheus")
   oBrowse:Activate()
Return
//**********************************************
user function DevDel  // exclui registro
   if !empty(sz1->z1_dtcon)
      alert("O produto já foi recebido pelo almoxarifado em "+sz1->z1_dtcon, "Não pode Excluir")
      return
   endif
   AxDeleta("SZ1", sz1->(recno()), 5)
return
//**********************************************
user function DevLeg  // apresenta legendas
   Local aLegenda := {}
   aAdd(aLegenda,{"DISABLE"   ,"Não Confirmada"})
   aAdd(aLegenda,{"BR_AMARELO","Confirmada Mas Não Baixada"})
   aAdd(aLegenda,{"ENABLE"    ,"Baixada"})
   BrwLegenda("Legendas", "Legendas", aLegenda)
return
//**********************************************
user function DevBai  // baixa chamada pelo outras acoes
   u_DevAltEm(sz1->z1_filial, sz1->z1_op, sz1->z1_codigo, sz1->z1_dtinc)
return
//**********************************************
user function DevAltSc(aParam)  // baixa chamada pelo schedule
   local cqry     := ""
   local aTables  := {"SD4","SB1","SC2","SB2","SDC","SG2","SHY","SB8","SZ1"}
   default aParam := {'01','01'}
   if rpcSetEnv(aParam[1],aParam[2], ""    , "" , "EST", "MATA381", aTables, , , ,  )
      cqry:="SELECT * FROM "+retsqlname("SZ1")+" WHERE Z1_DTCON<>'' AND Z1_DTBAI='' AND D_E_L_E_T_<>'*' AND Z1_FILIAL='"+aParam[2]+"'"
      conout(replicate("=",80))
      conout("INICIO SCHEDULE DEVALTSC "+time())
      conout(cqry)
      tcquery cqry new alias "XSZ1"
      dbgotop()
      do while !eof()
         u_DevAltEm(xsz1->z1_filial, xsz1->z1_op, xsz1->z1_codigo, xsz1->z1_dtinc)
         DbSelectArea("XSZ1")
         dbskip()
      ENDDO
      DbSelectArea("XSZ1")
      dbclosearea()
      conout("FIM SCHEDULE DEVALTSC")
      conout(replicate("=",80))
      rpcClearEnv()
   endif
return
//**********************************************
User Function DevAltEm(cDevFil, cDevOp, cDevCod, cDevInc)  // executa ajuste de empenho
   Local nX         := 0
   Local aCab       := {}
   Local aLine      := {}
   Local aItens     := {}
   local aArea381   := getarea()
   local nRecnoDev  := 0
   PRIVATE lMsErroAuto := .F.
   //
   conout(replicate("*",80))
   conout("DevAltEm cDevFil : "+cDevFil)
   conout("         cDevOp  : "+cDevOp)
   conout("         cDevCod : "+cDevCod)
   conout("         cDevInc : "+cDevInc)
   dbselectarea("SZ1")
   dbsetorder(1) // filial+op+codigo
   dbseek(cDevFil+cDevOp+cDevCod)
   if !found()
      lfconout("Erro Ao buscar em SZ1 = "+cDevFil+cDevOp+cDevCod+cDevInc)
      restarea(aArea381)
      RETURN
   endif
   nRecnoDev:=0
   do while !eof() .and. cDevFil+cDevOp+cDevCod==sz1->z1_filial+sz1->z1_op+sz1->z1_codigo
      if empty(sz1->z1_dtbai) .and. sz1->z1_dtinc==cDevInc .and. !empty(sz1->z1_dtcon)
         nRecnoDev:=sz1->(recno())
         exit
      ENDIF
      DBSKIP()
   ENDDO
   if nRecnoDev==0
      lfconout("Ja Baixado ou Nao Confirmado : "+cDevFil+cDevOp+cDevCod+cDevInc)
      restarea(aArea381)
      RETURN
   endif
   //
   aCab := {{"D4_OP",sz1->z1_op,NIL},{"INDEX",2,Nil}}
   SDC->(dbSetOrder(2))
   DbSelectArea("SD4")
   dbSetOrder(2)  // filial+op+cod+local
   dbSeek(sz1->z1_filial+sz1->z1_op+sz1->z1_codigo)
   if found()
      aLine := {}
      nD4Quant  :=sd4->D4_QUANT  -sz1->z1_quant
      ND4QTDEORI:=sd4->D4_QTDEORI-sz1->z1_quant
      For nX := 1 To SD4->(FCount())
         cD4Field:=AllTrim( SD4->(Field(nX)) )
         If     cd4field == "D4_QUANT"
            aAdd( aLine, { SD4->(Field(nX)), nd4Quant, NIL } )
         elseif cd4field == "D4_QTDEORI"
            aAdd( aLine, { SD4->(Field(nX)), nd4qtdeori, NIL } )
         Else
            aAdd( aLine, { SD4->(Field(nX)), SD4->(FieldGet(nX)), NIL } )
         EndIf
      Next nX
      aAdd(aLine,{"LINPOS","D4_COD+D4_TRT+D4_LOTECTL+D4_NUMLOTE+D4_LOCAL+D4_OPORIG+D4_SEQ",;
      SD4->D4_COD,;
      SD4->D4_TRT,;
      SD4->D4_LOTECTL,;
      SD4->D4_NUMLOTE,;
      SD4->D4_LOCAL,;
      SD4->D4_OPORIG,;
      SD4->D4_SEQ})
      //
      if nD4Quant==0 .or. ND4QTDEORI==0
         aAdd(aLine,{"AUTDELETA","S",Nil})
      endif   
      //
      aAdd(aItens,aLine)
      //Executa o MATA381, com a operação de Alteração.
      conout("Chama MATA381")
      MSExecAuto({|x,y,z| mata381(x,y,z)},aCab,aItens,4)
      conout("Retornou "+if(lMsErroAuto, "Com ERRO", " OK"))
      If lMsErroAuto
         //Se ocorrer erro.
         conout("Erro Ao ajustar empenho")
         conout(varinfo("CAB", aCab))
         conout(varinfo("ITE", aItens))
         MostraErro()
      Else
         dbselectarea("SZ1")
         MsUnlock()
         dbgoto(nRecnoDev)
         reclock("SZ1", .f.)
         sz1->z1_dtbai:=dtos(date())+" "+time()
         msunlock()
         lfconout("Alterado com sucesso.")
      EndIf
   else
      lfconout("Falha no ajuste de empenho !")
      lfconout("Não localizei SD4 : "+sz1->z1_filial+sz1->z1_op+sz1->z1_codigo)
   endif
   restarea(aArea381)
Return
//**********************************************
static function lfconout(cMens)
   conout(cMens)
   if !IsBlind()
      alert(cMens)
   endif
return
//**********************************************
