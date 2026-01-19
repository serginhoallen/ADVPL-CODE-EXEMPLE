#include "Protheus.ch"

user function ajuterc
  // Leef - machado - ch 62733
  // troca TES em SD1 e SD2 por TES que nao controle terceiros
  local cfilsd1  :=xfilial("SD1")
  local cfilsd2  :=xfilial("SD2")
  local cArqDeTer:="C:\temp\CH62733\DeTerc.csv"
  local cArqEmTer:="C:\temp\CH62733\EmTerc.csv"
  local aCampos  := {}
  local cDoc, cSer, cFor, cLoj, cPrd, cLine
  local cCodUsr  := retCodUsr()
  local nDoc, nSer, nFor, nLoj, nPrd
  if cfilsd2<>'020001'
     alert("esta função so pode ser executada na filial 020001")
     return
  endif   
  if !(cCodUsr$"000273/000269")
     alert("esta função so pode ser executada pelos usuarios 000273 ou 000269")
     return
  endif
   //
   // DESVIO PARA EFETUAR LIQUIDACAO POR DATA
   //
   FAZPORDATA()

   RETURN
   //
  if !file(cArqDeTer)
     alert("Nao existe "+cArqDeTer)
     return
  endif   
  if !file(cArqEmTer)
     alert("Nao existe "+cArqEmTer)
     return
  endif   
  dbselectarea("SD1")
  dbgotop()
  nDoc:=len(sd1->d1_doc)
  nSer:=len(sd1->d1_serie)
  nFor:=len(sd1->d1_fornece)
  nLoj:=len(sd1->d1_loja)
  nPrd:=len(sd1->d1_cod)
  CONOUT(REPLICATE("*",80))
  CONOUT(REPLICATE("*",80))
  CONOUT(REPLICATE("*",80))
  //------------------------------------------------------------- 
  // De Terceitos
  nHandle := FT_FUse(cArqDeTer)
  if nHandle = -1
    alert("Erro na abertura do "+cArqDeTer)
    return
  endif
  FT_FGoTop()
  dbselectarea("SD1")
  dbsetorder(1)  // FILIAL+DOC+SERIE+FORNECE+LOJA+COD
  While !FT_FEOF()
    cLine  := alltrim(FT_FReadLn())
    aCampos:=StrToKarr(cLine, ";")
    cDoc:=padr(aCampos[8],nDoc)
    cSer:=padr(aCampos[9],nSer)
    cFor:=padr(aCampos[5],nFor)
    cLoj:=padr(aCampos[6],nLoj)
    cPrd:=padr(aCampos[1],nPrd)
    dbselectarea("SD1")
    DBSEEK(cfilsd1+cDoc+cSer+cFor+cLoj+cPrd)
    if found()
       reclock("SD1", .f.)
       sd1->d1_tes:="096"
       msUnlock()
       conout("DE: "+"|"+cfilsd1+"|"+cDoc+"|"+cSer+"|"+cFor+"|"+cLoj+"|"+cPrd+"|"+" OK")
    else
       conout("DE: "+"|"+cfilsd1+"|"+cDoc+"|"+cSer+"|"+cFor+"|"+cLoj+"|"+cPrd+"|"+" FALHOU")
    endif   
    FT_FSKIP()
  End
  FT_FUSE()
  CONOUT(REPLICATE("*",80))
  CONOUT(REPLICATE("*",80))
  //------------------------------------------------------------- 
  // Em Terceiros 
  nHandle := FT_FUse(cArqEmTer)
  if nHandle = -1
    alert("Erro na abertura do "+cArqEmTer)
    return
  endif
  FT_FGoTop()
  dbselectarea("SD2")
  dbsetorder(3)  // FILIAL+DOC+SERIE+CLIENTE+LOJA+COD
  While !FT_FEOF()
    cLine  := alltrim(FT_FReadLn())
    aCampos:=StrToKarr(cLine, ";")
    cDoc:=padr(aCampos[8],nDoc)
    cSer:=padr(aCampos[9],nSer)
    cFor:=padr(aCampos[5],nFor)
    cLoj:=padr(aCampos[6],nLoj)
    cPrd:=padr(aCampos[1],nPrd)
    dbselectarea("SD2")
    DBSEEK(cfilsd2+cDoc+cSer+cFor+cLoj+cPrd)
    if found()
       reclock("SD2", .f.)
       sd2->d2_tes:="597"
       msUnlock()
       conout("EM: "+"|"+cfilsd1+"|"+cDoc+"|"+cSer+"|"+cFor+"|"+cLoj+"|"+cPrd+"|"+" OK")
    else
       conout("EM: "+"|"+cfilsd1+"|"+cDoc+"|"+cSer+"|"+cFor+"|"+cLoj+"|"+cPrd+"|"+" FALHOU")
    endif   
    FT_FSKIP()
  End
  FT_FUSE()
  //------------------------------------------------------------- 
  CONOUT(REPLICATE("*",80))
  CONOUT(REPLICATE("*",80))
  CONOUT(REPLICATE("*",80))
  ALERT("FIM DA ROTINA")
return
//***************************************************
//***************************************************
static function FAZPORDATA
   local cSaldo :=str(0.01,14,4)
   local cFilSB6:=xFilial("SB6")
   local cFilSD1:=xFilial("SD1")
   local cFilSD2:=xFilial("SD2")
   local dData  :=ctod("01/01/2021")
   ALERT("PROCESSA POR DATA")
   CONOUT(REPLICATE("*",80))
   CONOUT(REPLICATE("*",80))
   CONOUT(REPLICATE("*",80))
   //------------------------------------------------------------- 
   dbselectarea("SB6")
   dbsetorder(5)  // filial+saldo
   dbseek(cFilSB6+cSaldo, .t.)
   do while !eof() .and. sb6->b6_filial=='020001'
      if sb6->b6_emissao<dData
         cDoc:=sb6->b6_doc
         cSer:=sb6->b6_serie
         cFor:=sb6->b6_clifor
         cLoj:=sb6->b6_loja
         cPrd:=sb6->b6_produto
         cDat:=dtoc(sb6->b6_emissao)
         if sb6->b6_tipo=="E"  // em terceiros
            // saiu e nao voltou
            dbselectarea("SD2")
            DBSEEK(cfilsd2+cDoc+cSer+cFor+cLoj+cPrd)
            if found()
               /*
               reclock("SD2", .f.)
               sd2->d2_lojafa:=sd2->D2_TES
               sd2->d2_tes   :="597"
               msUnlock()
               dbselectarea("SB6")
               reclock("SB6",.f.)
               sb6->b6_segum:="*"
               dbdelete()
               msUnlock()
               */
               conout("EM: "+"|"+cfilsd2+"|"+cDat+"|"+cDoc+"|"+cSer+"|"+cFor+"|"+cLoj+"|"+cPrd+"|"+" OK")
            else
               conout("EM: "+"|"+cfilsd2+"|"+cDat+"|"+cDoc+"|"+cSer+"|"+cFor+"|"+cLoj+"|"+cPrd+"|"+" FALHOU")
            endif   
         else                  // de terceiros
            dbselectarea("SD1")
            DBSEEK(cfilsd1+cDoc+cSer+cFor+cLoj+cPrd)
            if found()
               /*
               reclock("SD1", .f.)
               SD1->D1_COMBUST:=SD1->D1_TES
               sd1->d1_tes    :="096"
               msUnlock()
               dbselectarea("SB6")
               reclock("SB6",.f.)
               sb6->b6_segum:="*"
               dbdelete()
               msUnlock()
               */
               conout("DE: "+"|"+cfilsd1+"|"+cDat+"|"+cDoc+"|"+cSer+"|"+cFor+"|"+cLoj+"|"+cPrd+"|"+" OK")
            else
               conout("DE: "+"|"+cfilsd1+"|"+cDat+"|"+cDoc+"|"+cSer+"|"+cFor+"|"+cLoj+"|"+cPrd+"|"+" FALHOU")
            endif   
         endif
      endif
      dbselectarea("SB6")
      dbskip()
   enddo
  //------------------------------------------------------------- 
  CONOUT(REPLICATE("*",80))
  CONOUT(REPLICATE("*",80))
  CONOUT(REPLICATE("*",80))
  ALERT("FIM DA ROTINA POR DATA")
return
