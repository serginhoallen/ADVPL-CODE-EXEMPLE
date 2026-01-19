
#INCLUDE 'PROTHEUS.CH'
#INCLUDE "TOPCONN.CH"
//********************************************
User Function LfFacil
   Local aPergs     := {}
   Local cArquivo   := space(150)
   Private dDatLanc := date()
   Private cTipoOp  := ''
   //
   aAdd( aPergs ,{2, "Tipo Mov" ,"Apontamento",{"Apontamento Full", "Transferencia", "Apontamento Norm", "Incluir OP" },60,"",.T.})
   aAdd( aPergs, {1, "Data Lanc",  dDatLanc,  "",             ".T.",        "",    ".T.", 80,  .F.})
   aAdd( aPergs ,{2, "Tipo OP" ,cTipoOp,{"F=Firme", "P=Prevista" },60,"",.T.})
   aAdd( aPergs ,{6, "Arquivo",cArquivo,"",,"", 90 ,.T.,"Arquivos .CSV |*.CSV","C:\",GETF_LOCALHARD+GETF_LOCALFLOPPY+GETF_NETWORKDRIVE})
   //
   If !ParamBox(aPergs ,"Parametros  v.20230620")
      RETURN
   EndIf
   cArquivo:=alltrim(MV_PAR04)
   dDatLanc:=MV_PAR02
   nTipoMov:=MV_PAR01
   cTipoOp :=MV_PAR03
   //
   nHandle := FT_FUse(cArquivo)
   if nHandle = -1
      alert("Arquivo não pode ser aberto")
      return
   endif
   FT_FGoTop()
   MsAguarde({|| Importa()}, "Aguarde...", "Processando Registros...")
   FT_FUSE()
RETURN
static function Importa   
   local nNumLin:=1
   cTotLin:=cValToChar(FT_FLastRec())
   do While !FT_FEOF()
      cLine  := FT_FReadLn()
      MsProcTxt("Importando Linha " + cValToChar(nNumLin) + " de " + cTotLin + "...")
      aLine:=strtokarr2(cLine,";",.t.)
      if nTipoMov=="Apontamento Full"
         aponta(aLine,dDatLanc)
      elseif nTipoMov=="Transferencia"
         transfere(aLine)
      elseif nTipoMov=="Apontamento Norm"
         apontaop(aline,dDatLanc)
      elseif nTipoMov=="Incluir OP"
         cria_op(aline,dDatLanc)   
      endif
      FT_FSKIP()
      nNumLin:=nNumLin+1
   Enddo
   FT_FUSE()
Return .T.
//********************************************
static function aponta(aLine, dDatLanc)
   // formato esperado : PN;OP         ;DESCRIÇÃO DO PRODUTO;QTD;ENDEREÇO ORIGEM;ENDEREÇO DESTINO
   //            3010437402;28649701001;...........         ;999;CONFORMACAO    ;SOLDA
   // roteiro :
   // Aponta em OP, Se OP não tiver saldo, Busca outras OPs com saldo pelo PN, se nao for suficiente, inclui nova OP
   // Se OP em branco, Busca outras OPs com saldo pelo PN, se nao for suficiente, inclui nova OP e aponta.
   Local cC2PRODUTO:=padr(PADL(ALLTRIM(aLine[1]), 10, '0'), LEN(sb1->b1_cod))
   Local cC2NUM    :=left(aLine[2],6)
   Local cC2ITEM   :=substr(aLine[2],7,2)
   Local cC2SEQUEN :=substr(aLine[2],9,3)
   local cC2LOCAL  := ""
   local nD3QUANT  :=val(aLine[4])
   local nSaldoOp  :=0
   local cFilSC2   :=xFilial("SC2")
   local cFilSB1   :=xFilial("SB1")
   local cFilSH6   :=xFilial("SH6")
   local cFilSG2   :=xFilial("SG2")
   Local aVetor    := {}
   Local nOpc      := 3
   local nRec      := 0
   local cQry      := ""
   local aOpera    := {}
   local nVez
   Private lMsErroAuto := .F.
   // MATA650 = ordens de producao (pra incluir, se necessario)
   //           https://tdn.totvs.com/pages/releaseview.action?pageId=323618122
   // MATA681 = apont producao mod 2
   //           https://tdn.totvs.com/pages/releaseview.action?pageId=379307276
   
   if dDatLanc<dDataBase
      alert("Data Lancamento deve ser maior ou igual a Data do Protheus.")
      return
   endif
   //
   dbselectarea("SB1")
   dbsetorder(1)
   dbseek(cFilSB1+cC2PRODUTO)
   if !found()
      aVetor := {	{"NAO LOCALIZADO", cC2PRODUTO}}
      Log_ZZ(aVetor)
      return
   endif
   //
   // OBTEM O ULTIMO REGISTRO DE APONTAMENTO PARA ESTE PRODUTO
   conout(replicate("*", 80))
   cQry:= "SELECT MAX(R_E_C_N_O_) AS ULTREG"
   CqRY+= " FROM "+retsqlname("SH6")+" H6 "
   cqry+= " WHERE H6_PRODUTO='"+cC2PRODUTO+"' "
   cqry+= " AND H6_FILIAL='"+cFilSH6+"' AND H6.D_E_L_E_T_<>'*'"
   cQry := ChangeQuery( cQry )
   dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQry),"QSH6",.F.,.T. )
   conout(cqry)
   dbgotop()
   nH6RECNO:=QSH6->ULTREG
   DBCLOSEAREA(  )
   //
   // BASEADO NELE, OBTEM O ROTEIRO ATIVO PARA ESTE PRODUTO.
   DBSELECTAREA( "SH6")
   dbgoto(nH6RECNO)
   cH6ROTOP:=sh6->h6_rotop
   conout("Roteiro "+cH6ROTOP)
   //
   // OBTEM OPERACOES DO PRODUTO
   dbselectarea("SG2")
   DBSETORDER( 1 )  // filial+produto+codigo+operac
   dbseek(cFilSG2+cC2PRODUTO+cH6ROTOP)
   do while !eof() .and. sg2->g2_filial==cFilSG2 .and. sg2->g2_produto==cC2PRODUTO .and. sg2->G2_CODIGO==cH6ROTOP
      aadd(aOpera, {"", sg2->g2_operac, 0 , 0})  // recurso/operacao/H6RECNO/H6QTDPROD
      dbskip()
   enddo
   //
   // AGORA PARA CADA OPERAÇÃO, OBTEM O ULTIMO RECURSO QUE FOI USADO PARA CADA OPERACAO
   for nRec:=1 to len(aOpera)
      CqRY:= "SELECT MAX(R_E_C_N_O_) AS ULTREG, H6_RECURSO"
      CqRY+= " FROM SH6010 H6"
      CqRY+= " WHERE H6_PRODUTO='"+cC2PRODUTO+"'"
      CqRY+= " AND H6_FILIAL='"+cFilSH6+"'"
      CqRY+= " AND H6_ROTOP='"+cH6ROTOP+"'"
      cQry+= " AND H6_OPERAC='"+ aOpera[nRec][2]+"'"
      cQry+= " AND H6.D_E_L_E_T_<>'*'"
      CqRY+= " GROUP BY H6_RECURSO"
      cQry := ChangeQuery( cQry )
      dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQry),"QSH6",.F.,.T. )
      dbselectarea("QSH6")
      dbgotop()
      aOpera[nRec][1]:=QSH6->H6_RECURSO
      dbclosearea()
   next
   //
   //-----------------------------------------------------------------------
   // OBTEM OPERACOES E RECURSOS USADOS NOS APONTAMENTOS ANTERIORES
   //CqRY:= "SELECT MAX(R_E_C_N_O_) AS ULTREG, H6_OPERAC"
   //CqRY+= " FROM SH6010 H6"
   //CqRY+= " WHERE H6_PRODUTO='"+cC2PRODUTO+"'"
   //CqRY+= " AND H6_FILIAL='"+cFilSH6+"'"
   //CqRY+= " AND H6_ROTOP='"+cH6ROTOP+"'"
   //CqRY+= " AND H6.D_E_L_E_T_<>'*'"
   //CqRY+= " GROUP BY H6_OPERAC"
   //CqRY+= " ORDER BY H6_OPERAC"
   //cQry := ChangeQuery( cQry )
   //dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQry),"QSH6",.F.,.T. )
   //dbselectarea("QSH6")
   //dbgotop()
   //do while !eof()
   //   SH6->(DBGOTO(QSH6->ULTREG))
   //   aadd(aOpera, {sh6->h6_RECURSO, sh6->h6_OPERAC})
   //   dbselectarea("QSH6")
   //   dbskip()
   //enddo
   //DBCLOSEAREA(  )
   //-----------------------------------------------------------------------
   //*******************************************************
   // PRIMEIRA PARTE - VERIFICA E ENCERRA OPERACOES PENDENTES NAS OPS
   //*******************************************************
   cqry:="SELECT C2_NUM, C2_ITEM, C2_SEQUEN, C2_QUANT-C2_QUJE AS C2SALDO, C2_LOCAL, C2_QUANT"
   cqry+=" ,CASE C2_NUM WHEN '"+cC2NUM+"' THEN 0 ELSE R_E_C_N_O_ END AS C2ORDEM"
   cqry+=" FROM "+retsqlname("SC2")+" C2"
   cqry+=" WHERE C2_FILIAL='"+cFilSC2+"'"
   cqry+=" AND C2_PRODUTO='"+cC2PRODUTO+"'"
   cqry+=" AND C2_QUANT>C2_QUJE"
   cqry+=" AND C2_DATRF='' AND C2_TPOP='F' AND C2.D_E_L_E_T_<>'*'"
   cqry+=" ORDER BY C2ORDEM"
   cQry := ChangeQuery( cQry )
   dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQry),"QSC2",.F.,.T. )
   dbgotop()
   count to NRecs
   dbgotop()
   aQSC2:={}
   do while !eof()
      aadd(aQSC2, {qsc2->C2_NUM, qsc2->C2_ITEM, qsc2->C2_SEQUEN, qsc2->C2SALDO, qsc2->C2_LOCAL, qsc2->C2_QUANT, qsc2->C2ORDEM})
      dbskip()
   enddo
   dbgotop()
   //
   do while nD3QUANT>0 .and. !QSC2->(eof())
      DbSelectArea("QSC2")
      nSaldoOP  :=QSC2->C2SALDO
      cC2NUM    :=qsc2->c2_num
      cC2ITEM   :=qsc2->c2_item
      cC2SEQUEN :=qsc2->c2_sequen   
      cC2LOCAL  :=qsc2->c2_local
      for nRec:=1 to len(aOpera)
         aOpera[nRec][3]:=0
         aOpera[nRec][4]:=0
      next  // nRec
      if nSaldoOP>0
         // AGORA VERIFICA SE ESTA OP TEM OPERACOES PENDENTES
         for nRec:=1 to len(aOpera)
            CqRY:= "SELECT SUM(H6_QTDPROD) AS H6QTDPROD, H6_OPERAC"
            CqRY+= " FROM SH6010 H6"
            CqRY+= " WHERE H6_PRODUTO='"+cC2PRODUTO+"'"
            CqRY+= " AND H6_FILIAL='"+cFilSH6+"'"
            CqRY+= " AND H6_ROTOP='"+cH6ROTOP+"'"
            cQry+= " AND H6_OP='"+cC2NUM+cC2ITEM+cC2SEQUEN+"'"
            cQry+= " AND H6_OPERAC='"+ aOpera[nRec][2]+"'"
            cQry+= " AND H6.D_E_L_E_T_<>'*'"
            CqRY+= " GROUP BY H6_OPERAC"
            cQry := ChangeQuery( cQry )
            dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQry),"QSH6",.F.,.T. )
            dbselectarea("QSH6")
            dbgotop()
            aOpera[nRec][4]:=QSH6->H6QTDPROD
            dbclosearea()
         next  // nRec
         //
      ENDIF
      nvez      :=len(aOpera)
      nPreciso:=0
      do while nVez>0
         if nVez==len(aOpera)
            // o ultimo é que decide quanto vai ser apontado na OS
            if aOpera[nVez][4]+nD3QUANT>=qsc2->c2_quant
               // nao tem saldo suficiente
               nPreciso:=qsc2->c2_quant
               aOpera[nVez][4]:=qsc2->c2_quant-aOpera[nVez][4]
            else
               // tem saldo
               nPreciso:=aOpera[nVez][4]+nD3QUANT
               aOpera[nVez][4]:=nD3QUANT
            endif   
            nD3QUANT:=nD3QUANT-aOpera[nVez][4]
         else
            if aOpera[nVez][4]<nPreciso
               aOpera[nVez][4]:=nPreciso-aOpera[nVez][4]
            else
               aOpera[nVez][4]:=0
            endif   
         endif    
         nVez:=nVez-1
      ENDDO
      for nVez:=1 to len(aOpera)   
         if aOpera[nVez][4]>0  
            conout(cC2NUM+cC2ITEM+cC2SEQUEN+ " opera "+aOpera[nVez][2])
            aVetor := {;
            {"H6_OP"      ,cC2NUM+cC2ITEM+cC2SEQUEN,NIL},;
            {"H6_PRODUTO" ,cC2PRODUTO           ,NIL},;
            {"H6_OPERAC"  ,aOpera[nVez][2]      ,NIL},;
            {"H6_RECURSO" ,aOpera[nVez][1]      ,NIL},;
            {"H6_DTAPONT" ,dDatLanc           ,NIL},;
            {"H6_DATAINI" ,dDatLanc           ,NIL},;
            {"H6_HORAINI" ,time()             ,NIL},;
            {"H6_DATAFIN" ,dDatLanc           ,NIL},;
            {"H6_DATAPONT",dDataBase          ,NIL},;
            {"H6_HORAFIN" ,time()             ,NIL},;
            {"H6_PT"      ,'P'                ,NIL},;
            {"H6_LOCAL"   ,cC2Local           ,NIL},;
            {"H6_OBSERVA" ,"APO_168"         ,NIL},;
            {"H6_QTDPROD" ,aOpera[nVez][4]   ,NIL}}
            MSExecAuto({|x| mata681(x)},aVetor, nOpc)
            If lMsErroAuto
               conout(replicate("-",80))
               conout("[ERROAPO] OP H6: "+aLine[2]+" Produto : "+cC2PRODUTO+" Faltou apontar : "+str(nD3QUANT))
               MostraErro()
               Log_ZZ(aVetor, cC2NUM+cC2ITEM+cC2SEQUEN, aOpera[nVez][2])
            EndIf
         endif   
      next
      DbSelectArea("QSC2")
      dbskip()
   enddo   
   DbSelectArea("QSC2")
   DBCLOSEAREA(  )
   cC2NUM:="" 
   //*******************************************************
   // TERCEIRA PARTE - INCLUI NOVA
   //*******************************************************
   if nD3QUANT>0
      // inclui nova OP para apontar o residuo
      conout("precisa incluir nova OP")
      if empty(cC2Local)
         // obtem o ultimo local que foi usado para este produto.
         cqry:="SELECT C2_LOCAL"
         cqry+=" FROM "+retsqlname("SC2")+" C2"
         cqry+=" WHERE C2_FILIAL='"+cFilSC2+"'"
         cqry+=" AND C2_PRODUTO='"+cC2PRODUTO+"'"
         cqry+=" AND C2_TPOP='F' AND C2.D_E_L_E_T_<>'*'"
         cqry+=" ORDER BY R_E_C_N_O_"
         cQry := ChangeQuery( cQry )
         dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQry),"QLOC",.F.,.T. )
         // NAO SEI SE O GOBOTTOM FUNCIONA NO ORACLE, ENTAO VOU MANUALMENTE ATE O FIM
         dbselectarea("QLOC")
         dbgotop()
         do while !eof()
            cC2Local:= qloc->c2_local
            dbskip()
         enddo
         dbselectarea("QLOC")
         dbclosearea()
      endif
      lMsErroAuto := .F.
	   aVetor := {	{"C2_NUM"    , GetNumSC2()		, Nil},; 
		{"C2_ITEM"   , "01"				, Nil},;
		{"C2_SEQUEN" , "001"			   , Nil},;
		{"C2_PRODUTO", cC2PRODUTO	   , Nil},;
		{"C2_QUANT"  , nD3QUANT			, Nil},;
		{"C2_LOCAL"  , cC2Local    	, Nil},;
      {"C2_UM"     , sb1->b1_UM	   , Nil},;
      {"C2_TPOP"   , "F"	         , Nil},;
      {"C2_TPPR"   , "I"	         , Nil},;
		{"C2_DATPRI" , dDatLanc		   , Nil},;
		{"C2_DATPRF" , dDatLanc		   , Nil},;
		{"C2_EMISSAO", dDatLanc		   , Nil},;
		{"AUTEXPLODE", "S"				, Nil}  }
	   MSExecAuto({|x, y| mata650(x, y)}, aVetor, 3)	// Inclusao
      If lMsErroAuto
         conout(replicate("-",80))
         conout("[ERROAPO] C2 NAO INCLUIDA : "+aLine[2]+" Produto : "+cC2PRODUTO+" Faltou apontar : "+str(nD3QUANT))
		   MostraErro()
		   DisarmTransaction()
         Log_ZZ(aVetor)
      else
         cC2NUM    :=sc2->c2_num
         cC2ITEM   :=sc2->c2_item
         cC2SEQUEN :=sc2->c2_sequen   
         for nVez:= 1 to len(aOpera)
            conout(cC2NUM+cC2ITEM+cC2SEQUEN+ " opera "+aOpera[nVez][2])
            aVetor := {;
            {"H6_OP"      ,cC2NUM+cC2ITEM+cC2SEQUEN,NIL},;
            {"H6_PRODUTO" ,cC2PRODUTO           ,NIL},;
            {"H6_OPERAC"  ,aOpera[nVez][2]      ,NIL},;
            {"H6_RECURSO" ,aOpera[nVez][1]      ,NIL},;
            {"H6_DTAPONT" ,dDatLanc           ,NIL},;
            {"H6_DATAINI" ,dDatLanc           ,NIL},;
            {"H6_HORAINI" ,time()             ,NIL},;
            {"H6_DATAFIN" ,dDatLanc           ,NIL},;
            {"H6_HORAFIN" ,time()             ,NIL},;
            {"H6_DATAPONT",dDataBase          ,NIL},;
            {"H6_PT"      ,'P'                ,NIL},;
            {"H6_LOCAL"   ,cC2Local     ,NIL},;
            {"H6_OBSERVA" ,"APO_232"      ,NIL},;
            {"H6_QTDPROD" ,nD3QUANT        ,NIL}}
            MSExecAuto({|x| mata681(x)},aVetor, nOpc)
            If lMsErroAuto
               conout(replicate("-",80))
               conout("[ERROAPO] OP H6: "+aLine[2]+" Produto : "+cC2PRODUTO+" Faltou apontar : "+str(nD3QUANT))
               MostraErro()
               Log_ZZ(aVetor, cC2NUM+cC2ITEM+cC2SEQUEN,aOpera[nVez][2] )
            EndIf
         next   
      Endif
   endif
   if nD3QUANT>0
      conout(replicate("-",80))
      conout("[ERROAPO] OP 156 : "+aLine[2]+" Produto : "+cC2PRODUTO+" Faltou apontar : "+str(nD3QUANT))
   endif   
   conout(replicate("*",80))
RETURN
//********************************************
static function transfere(aLine)
   // formato esperado : PRODUTO;CODIGO    ;QTD;ENDERECO;ENDERECO DESTINO;DATA
   //             TRASEIRO IVECO;0820103401;32 ;ENTRADA ;SOLDAGERAL      ;03/04/23
   // MATA261
   //       https://tdn.totvs.com/pages/releaseview.action?pageId=379292916
   Local aAuto := {}
   Local aLinha := {}
   Local nOpcAuto := 0
   Local cDocumen := ""
   local cFilSB1:=xFilial("SB1")
   Local cD3COD    :=padr(aLine[2], LEN(sb1->b1_cod))
   local nD3QUANT  :=val(aLine[3])
   LOCAL cD3END_ORI:=aLine[4]
   LOCAL cD3END_DST:=aLine[5]
   LOCAL dD3EMISSAO:=CTOD(aLine[6])
   Private lMsErroAuto := .F.
   //
   INCLUI:=.T.
   //
   dbselectarea("SB1")
   dbsetorder(1)
   dbseek(cFilSB1+cD3COD)
   if !found()
      return
   endif  
   cDocumen := GetSxeNum("SD3","D3_DOC")
   aLinha := {}
   //Origem
   aadd(aAuto,{cDocumen,dD3EMISSAO})
   aadd(aLinha,{"ITEM"      ,'001'          , Nil})
   aadd(aLinha,{"D3_COD"    , SB1->B1_COD   , Nil})
   aadd(aLinha,{"D3_DESCRI" , SB1->B1_DESC  , Nil})
   aadd(aLinha,{"D3_UM"     , SB1->B1_UM    , Nil})
   aadd(aLinha,{"D3_LOCAL"  , SB1->B1_LOCPAD, Nil})
   aadd(aLinha,{"D3_LOCALIZ", cD3END_ORI    ,Nil })
    
   //Destino
   aadd(aLinha,{"D3_COD"    , SB1->B1_COD   , Nil})
   aadd(aLinha,{"D3_DESCRI" , SB1->B1_DESC  , Nil})
   aadd(aLinha,{"D3_UM"     , SB1->B1_UM    , Nil})
   aadd(aLinha,{"D3_LOCAL"  , SB1->B1_LOCPAD, Nil})
   aadd(aLinha,{"D3_LOCALIZ", cD3END_DST    , Nil})
   
   aadd(aLinha,{"D3_NUMSERI", ""      , Nil})
   aadd(aLinha,{"D3_LOTECTL", ""      , Nil})
   aadd(aLinha,{"D3_NUMLOTE", ""      , Nil})
   aadd(aLinha,{"D3_DTVALID", ''      , Nil})
   aadd(aLinha,{"D3_POTENCI", 0       , Nil})
   aadd(aLinha,{"D3_QUANT"  , nD3QUANT, Nil})
   aadd(aLinha,{"D3_QTSEGUM", 0       , Nil})
   aadd(aLinha,{"D3_ESTORNO", ""      , Nil})
   aadd(aLinha,{"D3_NUMSEQ" , ""      , Nil})
    
   aadd(aLinha,{"D3_LOTECTL", ""      , Nil})
   //aadd(aLinha,{"D3_NUMLOTE", ""      , Nil})
   aadd(aLinha,{"D3_DTVALID", ''      , Nil})
   aadd(aLinha,{"D3_SERVIC", ""      , Nil})
   aadd(aLinha,{"D3_ITEMGRD", ""      , Nil})
    
   aadd(aLinha,{"D3_IDDCF", ""       , Nil})
   //aadd(aLinha,{"D3_CODLAN", ""       , Nil})
    
   aAdd(aAuto,aLinha)

   nOpcAuto := 3
   MSExecAuto({|x,y| mata261(x,y)},aAuto,nOpcAuto)

   if lMsErroAuto
      conout(replicate("-",80))
      conout("[ERROTRA] OP : "+aLine[2]+" Produto : "+cD3COD+" De : "+ cD3END_ORI+" Para "+ cD3END_DST+" Qtd : "+str(nD3QUANT))
      MostraErro()
   EndIf
RETURN
//********************************************
STATIC FUNCTION LOG_ZZ(aVetor, cOp, cOpera)
   local aArea   :=getarea()
   local cFilSzz :=xfilial("SZZ")
   local czzusu  :=RETCODUSR()
   local czzlinha:=""
   local cTipo   :=""
   local nlog    :=0
   default cOp   :=""
   default cOpera:=""
   DBSELECTAREA( "SZZ" )
   reclock("SZZ", .t. )
   szz->ZZ_FILIAL:=cFilSzz 
   szz->ZZ_DATA  :=date()
   szz->ZZ_HORA  :=time()
   szz->ZZ_USU   :=czzusu
   szz->zz_linha :=replicate("*",100)
   szz->zz_op    := cOp
   szz->zz_opera := cOpera
   msunlock()
   for nLog:=1 to len(avetor)
      czzlinha:=aVetor[nLog][1]+"="
      cTipo:=valtype(aVetor[nLog][2])
      if cTipo=="D"
         czzlinha+=dtoc(aVetor[nLog][2])
      elseif cTipo=="N"
         czzlinha+=str(aVetor[nLog][2])
      else
         czzlinha+=aVetor[nLog][2]
      endif
      reclock("SZZ", .t. )
      szz->ZZ_FILIAL:=cFilSzz 
      szz->ZZ_DATA  :=date()
      szz->ZZ_HORA  :=time()
      szz->ZZ_USU   :=czzusu
      szz->zz_linha :=czzlinha
      szz->zz_op    := cOp
      szz->zz_opera :=cOpera
      msunlock()
   next
   restarea(aArea)   
return
//********************************************
user function axSZZ
    Private cAlias  :="SZZ"
    Private cTitle  :="Log De Transferencias/Apontamentos"
    Private cDel    :=".F."   // "U_DelOk()" // Função a ser executada ao deletar o registro. Pode-se utilizar ExecBlock.
    Private cOk     :=".F." //NIL   // "U_COK()"   // Função a ser executada ao clicar no botão OK para gravar o registro(inclusão e alteração). Pode-se utilizar ExecBlock.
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
RETURN
//********************************************
static function apontaop(aLine, dDatLanc)
   // Formato esperado : Produto;Ordem de produção;Quantidade
   //                 3010437402;28649701001      ;999
   Local cC2PRODUTO:=padr(PADL(ALLTRIM(aLine[1]), 10, '0'), LEN(sb1->b1_cod))
   Local cC2NUM    :=left(aLine[2],6)
   local nD3QUANT  :=val(aLine[3])
   local nSaldoOp  :=0
   local cFilSC2   :=xFilial("SC2")
   local cFilSB1   :=xFilial("SB1")
   local cFilSH6   :=xFilial("SH6")
   local cFilSG2   :=xFilial("SG2")
   Local aVetor    := {}
   Local nOpc      := 3
   local nRec      := 0
   local cQry      := ""
   local aOpera    := {}
   local nVez
   Private lMsErroAuto := .F.
   // MATA681 = apont producao mod 2
   //           https://tdn.totvs.com/pages/releaseview.action?pageId=379307276
   dbselectarea("SB1")
   dbsetorder(1)
   dbseek(cFilSB1+cC2PRODUTO)
   if !found()
      aVetor := {	{"NAO LOCALIZADO", cC2PRODUTO}}
      Log_ZZ(aVetor)
      return
   endif
   //
   // OBTEM O ULTIMO REGISTRO DE APONTAMENTO PARA ESTE PRODUTO
   conout(replicate("*", 80))
   cQry:= "SELECT MAX(R_E_C_N_O_) AS ULTREG"
   CqRY+= " FROM "+retsqlname("SH6")+" H6 "
   cqry+= " WHERE H6_PRODUTO='"+cC2PRODUTO+"' "
   cqry+= " AND H6_FILIAL='"+cFilSH6+"' AND H6.D_E_L_E_T_<>'*'"
   cQry := ChangeQuery( cQry )
   dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQry),"QSH6",.F.,.T. )
   conout(cqry)
   dbgotop()
   nH6RECNO:=QSH6->ULTREG
   DBCLOSEAREA(  )
   //
   // BASEADO NELE, OBTEM O ROTEIRO ATIVO PARA ESTE PRODUTO.
   DBSELECTAREA( "SH6")
   dbgoto(nH6RECNO)
   cH6ROTOP:=sh6->h6_rotop
   conout("Roteiro "+cH6ROTOP)
   //
   // OBTEM OPERACOES DO PRODUTO
   dbselectarea("SG2")
   DBSETORDER( 1 )  // filial+produto+codigo+operac
   dbseek(cFilSG2+cC2PRODUTO+cH6ROTOP)
   do while !eof() .and. sg2->g2_filial==cFilSG2 .and. sg2->g2_produto==cC2PRODUTO .and. sg2->G2_CODIGO==cH6ROTOP
      aadd(aOpera, {"", sg2->g2_operac, 0 , 0})  // recurso/operacao/H6RECNO/H6QTDPROD
      dbskip()
   enddo
   //
   // AGORA PARA CADA OPERAÇÃO, OBTEM O ULTIMO RECURSO QUE FOI USADO PARA CADA OPERACAO
   for nRec:=1 to len(aOpera)
      CqRY:= "SELECT MAX(R_E_C_N_O_) AS ULTREG, H6_RECURSO"
      CqRY+= " FROM SH6010 H6"
      CqRY+= " WHERE H6_PRODUTO='"+cC2PRODUTO+"'"
      CqRY+= " AND H6_FILIAL='"+cFilSH6+"'"
      CqRY+= " AND H6_ROTOP='"+cH6ROTOP+"'"
      cQry+= " AND H6_OPERAC='"+ aOpera[nRec][2]+"'"
      cQry+= " AND H6.D_E_L_E_T_<>'*'"
      CqRY+= " GROUP BY H6_RECURSO"
      cQry := ChangeQuery( cQry )
      dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQry),"QSH6",.F.,.T. )
      dbselectarea("QSH6")
      dbgotop()
      aOpera[nRec][1]:=QSH6->H6_RECURSO
      dbclosearea()
   next
   //-----------------------------------------------------------------------
   //*******************************************************
   // VERIFICA E ENCERRA OPERACOES PENDENTES NA OP
   //*******************************************************
   cqry:="SELECT C2_NUM, C2_ITEM, C2_SEQUEN, C2_QUANT-C2_QUJE AS C2SALDO, C2_LOCAL, C2_QUANT"
   cqry+=" FROM "+retsqlname("SC2")+" C2"
   cqry+=" WHERE C2_FILIAL='"+cFilSC2+"'"
   cqry+=" AND C2_PRODUTO='"+cC2PRODUTO+"'"
   cqry+=" AND C2_NUM='"+cC2NUM+"'"
   cqry+=" AND C2_DATRF='' AND C2_TPOP='F' AND C2.D_E_L_E_T_<>'*'"
   cQry := ChangeQuery( cQry )
   dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQry),"QSC2",.F.,.T. )
   dbgotop()
   aQSC2:={}
   do while !eof()
      aadd(aQSC2, {qsc2->C2_NUM, qsc2->C2_ITEM, qsc2->C2_SEQUEN, qsc2->C2SALDO, qsc2->C2_LOCAL, qsc2->C2_QUANT})
      dbskip()
   enddo
   dbgotop()
   //
   do while nD3QUANT>0 .and. !QSC2->(eof())
      DbSelectArea("QSC2")
      nSaldoOP  :=QSC2->C2SALDO
      cC2NUM    :=qsc2->c2_num
      cC2ITEM   :=qsc2->c2_item
      cC2SEQUEN :=qsc2->c2_sequen   
      cC2LOCAL  :=qsc2->c2_local
      for nRec:=1 to len(aOpera)
         aOpera[nRec][3]:=0
         aOpera[nRec][4]:=0
      next  // nRec
      if nSaldoOP>0
         // AGORA VERIFICA SE ESTA OP TEM OPERACOES PENDENTES
         for nRec:=1 to len(aOpera)
            CqRY:= "SELECT SUM(H6_QTDPROD) AS H6QTDPROD, H6_OPERAC"
            CqRY+= " FROM SH6010 H6"
            CqRY+= " WHERE H6_PRODUTO='"+cC2PRODUTO+"'"
            CqRY+= " AND H6_FILIAL='"+cFilSH6+"'"
            CqRY+= " AND H6_ROTOP='"+cH6ROTOP+"'"
            cQry+= " AND H6_OP='"+cC2NUM+cC2ITEM+cC2SEQUEN+"'"
            cQry+= " AND H6_OPERAC='"+ aOpera[nRec][2]+"'"
            cQry+= " AND H6.D_E_L_E_T_<>'*'"
            CqRY+= " GROUP BY H6_OPERAC"
            cQry := ChangeQuery( cQry )
            dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQry),"QSH6",.F.,.T. )
            dbselectarea("QSH6")
            dbgotop()
            aOpera[nRec][4]:=QSH6->H6QTDPROD
            dbclosearea()
         next  // nRec
         //
      ENDIF
      nvez    :=len(aOpera)
      nPreciso:=0
      do while nVez>0
         if nVez==len(aOpera)
            // o ultimo é que decide quanto vai ser apontado na OS
            if aOpera[nVez][4]+nD3QUANT>=qsc2->c2_quant
               // nao tem saldo suficiente
               nPreciso:=qsc2->c2_quant
               aOpera[nVez][4]:=qsc2->c2_quant-aOpera[nVez][4]
            else
               // tem saldo
               nPreciso:=aOpera[nVez][4]+nD3QUANT
               aOpera[nVez][4]:=nD3QUANT
            endif   
            nD3QUANT:=nD3QUANT-aOpera[nVez][4]
         else
            if aOpera[nVez][4]<nPreciso
               aOpera[nVez][4]:=nPreciso-aOpera[nVez][4]
            else
               aOpera[nVez][4]:=0
            endif   
         endif    
         nVez:=nVez-1
      ENDDO
      for nVez:=1 to len(aOpera)   
         if aOpera[nVez][4]>0  
            cH6PT:=if(nD3QUANT==0,'T','P')
            conout(cC2NUM+cC2ITEM+cC2SEQUEN+ " opera "+aOpera[nVez][2])
            aVetor := {;
            {"H6_OP"      ,cC2NUM+cC2ITEM+cC2SEQUEN,NIL},;
            {"H6_PRODUTO" ,cC2PRODUTO           ,NIL},;
            {"H6_OPERAC"  ,aOpera[nVez][2]      ,NIL},;
            {"H6_RECURSO" ,aOpera[nVez][1]      ,NIL},;
            {"H6_DTAPONT" ,dDatLanc           ,NIL},;
            {"H6_DATAINI" ,dDatLanc           ,NIL},;
            {"H6_HORAINI" ,time()             ,NIL},;
            {"H6_DATAFIN" ,dDatLanc           ,NIL},;
            {"H6_DATAPONT",dDataBase          ,NIL},;
            {"H6_HORAFIN" ,time()             ,NIL},;
            {"H6_PT"      ,cH6PT              ,NIL},;
            {"H6_LOCAL"   ,cC2Local           ,NIL},;
            {"H6_OBSERVA" ,"APO_168"         ,NIL},;
            {"H6_QTDPROD" ,aOpera[nVez][4]   ,NIL}}
            MSExecAuto({|x| mata681(x)},aVetor, nOpc)
            If lMsErroAuto
               conout(replicate("-",80))
               conout("[ERROAPO] OP H6: "+aLine[2]+" Produto : "+cC2PRODUTO+" Faltou apontar : "+str(nD3QUANT))
               MostraErro()
               aVetor:={{"Erro no Apontamento de OP [l:669]", ""},;
               {"H6_OP"      ,cC2NUM+cC2ITEM+cC2SEQUEN,NIL},;
               {"H6_OPERAC"  ,aOpera[nVez][2]      ,NIL},;
               {"H6_RECURSO" ,aOpera[nVez][1]      ,NIL},;
               {"H6_PT"      ,cH6PT              ,NIL},;
               {"H6_LOCAL"   ,cC2Local           ,NIL},;
               {"H6_QTDPROD" ,aOpera[nVez][4]   ,NIL}}
               Log_ZZ(aVetor, cC2NUM+cC2ITEM+cC2SEQUEN, aOpera[nVez][2])
            EndIf
         endif   
      next
      DbSelectArea("QSC2")
      dbskip()
   enddo   
   DbSelectArea("QSC2")
   DBCLOSEAREA(  )
   if nD3QUANT>0
      conout(replicate("-",80))
      conout("[ERROAPO] OP 681 : "+aLine[2]+" Produto : "+cC2PRODUTO+" Faltou apontar : "+str(nD3QUANT))
   endif   
   conout(replicate("*",80))
RETURN
//********************************************
static function cria_op(aline,dDatLanc)   
   // formato esperado : PN;QTD;DTENTREGA
   //            3010437402;999;25/12/2023
   Local cC2PRODUTO:= padr(PADL(ALLTRIM(aLine[1]), 10, '0'), LEN(sb1->b1_cod))
   local nD3QUANT  := val(aLine[2])
   local dC2DATPRF := ctod(aLine[3])
   local cObs      := aLine[4]
   local cClaOp    := aLine[5]
   local cFilSB1   := xFilial("SB1")
   Local aVetor    := {}

   Private lMsErroAuto := .F.
   // MATA650 = ordens de producao (pra incluir, se necessario)
   //           https://tdn.totvs.com/pages/releaseview.action?pageId=323618122
   dbselectarea("SB1")
   dbsetorder(1)
   dbseek(cFilSB1+cC2PRODUTO)
   if !found()
      aVetor := {	{"NAO LOCALIZADO", cC2PRODUTO}}
      Log_ZZ(aVetor)
      return
   endif
   cC2Local:= sb1->B1_LOCPAD
   lMsErroAuto := .F.
   aVetor := {	{"C2_NUM"    , GetNumSC2()		, Nil},; 
   {"C2_ITEM"   , "01"				, Nil},;
	{"C2_SEQUEN" , "001"			   , Nil},;
	{"C2_PRODUTO", cC2PRODUTO	   , Nil},;
	{"C2_QUANT"  , nD3QUANT			, Nil},;
	{"C2_LOCAL"  , cC2Local    	, Nil},;
   {"C2_UM"     , sb1->b1_UM	   , Nil},;
   {"C2_TPOP"   , cTipoOp	         , Nil},;
   {"C2_TPPR"   , "I"	         , Nil},;
	{"C2_DATPRI" , dDatLanc		   , Nil},;
	{"C2_DATPRF" , dC2DATPRF      , Nil},;
	{"C2_EMISSAO", dDatLanc		   , Nil},;
	{"C2_CLASPRD", cClaOp		   , Nil},;
	{"C2_OBS", cObs		   , Nil},;
	{"AUTEXPLODE", "S"				, Nil}  }
	MSExecAuto({|x, y| mata650(x, y)}, aVetor, 3)	// Inclusao
   If lMsErroAuto
      conout(replicate("-",80))
      conout("[ERROAPO] C2 NAO INCLUIDA : "+aLine[2]+" Produto : "+cC2PRODUTO+" Faltou apontar : "+str(nD3QUANT))
	   MostraErro()
		DisarmTransaction()
      aVetor:={{"Erro na Inclusao de OP [l:726]", ""},{"Produto", cC2PRODUTO},{"Quantidade", nD3QUANT},{"Entrega", dC2DATPRF}}
      Log_ZZ(aVetor)
   Endif
   conout(replicate("*",80))
RETURN
//********************************************
