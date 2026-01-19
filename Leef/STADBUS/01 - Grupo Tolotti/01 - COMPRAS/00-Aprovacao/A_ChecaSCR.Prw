#include 'Protheus.ch'
#include 'RwMake.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'TBICONN.CH'

User function pxapvatv( cc7filial, cc7num)     // retorna proximo aprovador ativo
   // substitui pelo coringa se necessario
   // retorno scr->(filial+tipo+num+nivel)
   // ou "" quando impossivel prosseguir
   local areascr   :=getarea()
   local cfilSAK   :=xfilial("SAK")
   local calvo     :=""
   local cquery    :=""
   local cAfast    :=""
   local cRet      :=""
   // posiciona pedido
   //---------------------
   dbselectarea("SC7")
   dbsetOrder(1)  // filial+num+item+sequen
   dbSeek( cc7filial + cc7num)
   // verifica o proximo nivel a ser aprovado
   //---------------------
   dbselectarea("SCR")
   dbsetorder(1)  // filial+tipo+num+nivel
   calvo:=cc7filial+"PC"+padr(cc7num,len(scr->cr_num))
   dbseek( calvo)  // posiciona no primeiro
   do while !eof() .and. calvo==scr->cr_filial+"PC"+scr->cr_num .and. !empty(scr->cr_datalib)
      dbskip()
   enddo
   if eof() .or. alltrim(cc7num)<>alltrim(scr->cr_num)
      //nao ha pendencias de aprovacao em SCR
      restarea(areascr)
      return ""
   endif
   // pega matricula do aprovador do nivel
   //---------------------
   dbselectarea('SAK')
   DbSetOrder(2)  //FILIAL+USER
   if DbSeek(cfilsak+SCR->CR_USER)
      // verifica se o aprovador da vez estah disponivel
      if sak->ak_ignsra=="S"
         // ignora SR8, considera que o aprovador esteja sempre presente
      else
         // consulta se aprovador afastado
         cquery:= "SELECT R8_FILIAL,R8_MAT, R8_DATAINI, R8_DATAFIM"
         cquery+= " FROM "+RETSQLNAME("SR8")+" R8"
         cquery+= " WHERE R8_FILIAL='"+SAK->AK_FILMAT+"' AND R8_MAT='"+sak->ak_mat+"'"
         cquery+= " AND ( '"+dtos(dDatabase)+"' BETWEEN R8_DATAINI AND R8_DATAFIM OR R8_DATAFIM='')"
         cquery+= " AND R8.D_E_L_E_T_=' '"
         TCQUERY cquery NEW ALIAS 'XSR8'
         dbgotop()
         if !empty(XSR8->R8_MAT)
            cAfast:=DTOC(STOD(XSR8->R8_DATAINI))+" ATE "+DTOC(STOD(XSR8->R8_DATAFIM))
         endif
         dbclosearea()
      endif
   else
      //nao ha aprovador valido
      restarea(areascr)
      return ""
   endif
   if Empty(cAfast)
      // o aprovador atual eh valido.
      dbSelectArea('SCR')
      RecLock('SCR',.F.)
      SCR->CR_STATUS  := "02" // Gravacao com status 02 proximo aprovador
      MsUnLock()
      cRet:=scr->cr_filial+scr->cr_tipo+scr->cr_num+scr->cr_nivel
   else
      // se aprovador do nivel for invalido, ja faz a substituicao.
      // pega o nome do ausente
      dbselectarea("SRA")
      dbsetorder(1)
      dbseek(SAK->AK_FILMAT + SAK->AK_MAT,.F.)
      // faco uma copia do registro atual (que esta ausente)
      CRfilial :=scr->cr_filial
      CRnum    :=scr->cr_num
      crtipo   :=scr->cr_tipo
      cruser   :=""
      craprov  :=""
      crnivel  :=scr->cr_nivel
      crstatus :="02"
      crtotal  :=scr->cr_total
      cremissao:=scr->cr_emissao
      crmoeda  :=scr->cr_moeda
      crtxmoeda:=scr->cr_txmoeda
      crssolici:=scr->cr_ssolici
      crobs    :=scr->cr_obs
      crgrupo  :=scr->cr_grupo
      // obtem o codigo do aprovador "coringa" chamado 48082
      CRUSER:=alltrim(SUPERgetmv("LF_APVMST",.f.,""))
      // marco atual como ausente
      dbselectarea("SCR")
      reclock("scr",.f.)
      scr->cr_sjustif:="Ausente de "+cAfast+" Subst por "+cruser
      scr->cr_STATUS :='05'
      msunlock()
      reclock("SCR",.f.)   // apaga para nao ser usado.
      dbdelete()
      msunlock()
      //
      if empty(CRUSER) .or. empty(craprov:=posicione("SAK",2,cfilsak+cruser,"AK_COD"))
         // nao tem substituto valido, nao tem o que fazer
         cAvisaTi:=cAvisaTi+"Filial:"+SCR->CR_FILIAL+" Pedido:"+ALLTRIM(SCR->CR_NUM)+" Aprovador :"+alltrim(SRA->RA_NOME)+"<br>"
         cAvisaTi:=cAvisaTi+"*****   SEM SUBSTITUTO VALIDO !   ********    <br>"
      else
         reclock("SCR",.t.)   // cria novo registro substituindo o aprovador ausente
         scr->cr_filial :=crfilial
         scr->cr_num    :=crnum
         scr->cr_tipo   :=crtipo
         scr->cr_user   :=cruser
         scr->cr_aprov  :=craprov
         scr->cr_nivel  :=crnivel
         scr->cr_status :="02"
         scr->cr_total  :=crtotal
         scr->cr_emissao:=cremissao
         scr->cr_moeda  :=crmoeda
         scr->cr_txmoeda:=crtxmoeda
         scr->cr_ssolici:=crssolici
         scr->cr_obs    :=crobs
         scr->cr_grupo  :=crgrupo
         scr->cr_sjustif:="APROVADOR SUBSTITUTO"
         msunlock()
         cRet:=scr->cr_filial+scr->cr_tipo+scr->cr_num+scr->cr_nivel
      endif
   endif
   restarea(areascr)
return cRet
//***********************************************