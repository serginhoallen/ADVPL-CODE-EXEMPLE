//{IX} ================================================================================
//{IX} 000008 = user function F240TIT
//{IX} 000015 = User function AvisaNDF(pForn, pLoj, ptr)  // avisa a existencia de NDFs a Compensar
//{IX} ================================================================================.
#Include "Protheus.ch"
#INCLUDE 'TOPCONN.CH'

user function F240TIT
   // O ponto de entrada F240TIT sera executado durante a marcação dos títulos que irão compor o borderô de pagamento.
   // machado - 12/11/19
   // avisa existencia de NDF a compensar.
   u_avisaNDF(e2_fornece, e2_loja, 2)
return .t.
//******************************************************************************
User function AvisaNDF(pForn, pLoj, ptr)  // avisa a existencia de NDFs a Compensar
   // chamado no VALID do C7_LOJA
   // chamado no VALID do F1_LOJA
   // machado - 12/11/19
   // ptr = ptipo retorno = 1=valor total 2=interface  3=array
   local areandf:=getarea()
   local retorno
   local cpobro
   local vTot:=0
   local aRet:={}
   local cQuery:="SELECT E2_PREFIXO, E2_NUM, E2_PARCELA, CAST(E2_EMISSAO AS DATETIME) AS E2_EMISSAO, E2_SALDO, E2_NDFSLDD FROM "+RetSQLName("SE2")+" E2 WHERE E2_TIPO='NDF'"
   cQuery+=" AND D_E_L_E_T_=' ' AND E2_FORNECE='"+pForn+"' AND E2_LOJA='"+ploj+"' AND E2_FILIAL='"+xFilial("SE2")+"' AND E2_SALDO>0"
   TCQUERY CQUERY NEW ALIAS "ASE2"
   dbgotop()
   do while !eof()
      vTot:=vtot+ase2->e2_saldo
      aadd(aret, {ase2->e2_prefixo, ase2->e2_num, ase2->e2_parcela, ase2->e2_emissao, ase2->e2_saldo, ase2->e2_ndfsldd})
      dbskip()
   enddo
   dbgotop()
   if vtot<>0 .and. ptr==2 .and. !ISBLIND()
      oaDlg1      := MSDialog():New( 092,232,445,869,"NDFs a Compensar",,,.F.,,,,,,.T.,,,.T. )
      oaSay1      := TSay():New( 004,004,{||"Fornecedor: "+pForn+"/"+pLoj+"-"+posicione("SA2",1,xFilial("SA2")+pforn+ploj,"A2_NOME")},oaDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,208,008)
      oaSay2      := TSay():New( 152,200,{||"Total : "+transform(vtot,"@E 999,999,999.99")},oaDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,104,008)
      DbSelectArea("ASE2")
      CpoBro := {{ "E2_PREFIXO",, "Prefixo"    ,"@!"},;
      { "E2_NUM"   ,, "Numero"   ,"@!"},;
      { "E2_PARCELA"  ,, "Parcela"  ,"@!"},;
      { "E2_EMISSAO"  ,, "Emissao"  ,"@!"},;
      { "E2_SALDO"  ,, "Saldo NDF","@E 99,999,999.99"},;
      { "E2_NDFSLDD"  ,, "Lib Em PC","@E 99,999,999.99"}}
      oaBrw1      := MsSelect():New( "ASE2","","",CpoBro,.F.,,{016,004,144,308},,, oaDlg1 )
      oaBtn1      := TButton():New( 152,084,"Ciente",oaDlg1,{||oaDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
      oaDlg1:Activate(,,,.T.)
   endif
   dbselectarea("ASE2")
   dbclosearea("ASE2")
   restarea(areandf)
   if ptr==1
      retorno:=vTot
   elseif ptr==2
      retorno:=.t.
   elseif ptr==3
      retorno:=aclone(aret)
   endif
return retorno
//******************************************************************************
