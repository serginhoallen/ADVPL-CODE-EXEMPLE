//{HT} ================================================================================
//{HT} 000006 = User Function EspDup()
//{HT} 000240 = STATIC FUNCTION TOTFAT(pfat)
//{HT} ================================================================================
#include "protheus.ch"
User Function EspDup()
   //=====================================================//
   //NOMEAR: ESPDUP.PRX
   //NOMEFU: ESPDUP()
   //INICIO: 18/01/10
   //APL001: ESPELHO GRAFICO DE DUPLICATAS
   //CHM001: CHAMADO VIA MENUS
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   SetPrvt("TAMANHO,LIMITE,TITULO,CDESC1,CDESC2,CDESC3,CSTRING,ARETURN")
   SetPrvt("CPERG,NLASTKEY,LI,CSAVSCR1,CSAVCUR1,CSAVROW1")
   SetPrvt("CSAVCOL1,CSAVCOR1,WNREL")
   Private _oFont8    := Nil
   Private _oFont8n   := Nil
   Private _oFont10   := Nil
   Private _oFont10n  := Nil // usado somente para imprimir o valor liquido
   Private _oFont12   := Nil
   Private _oFont12n  := Nil
   Private _oFont16   := Nil
   Private _oFont16n  := Nil
   Private _oFont24   := Nil
   Private _oBrush    := Nil
   Private _oPrint
   tamanho := "P"
   limite  := 80
   titulo  := "ESPELHO DE DUPLICATAS"
   cDesc1  := "Emissao de espelho de duplicatas."
   cDesc2  := ""
   cDesc3  := ""
   cString := "SE1"
   aReturn := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
   cPerg   :="MTR750"
   nLastKey:= 0
   li    := 0
   _oFont8   := TFont():New("Courier New", 09, 08,   ,.F.,  ,   ,  ,    , .F.)
   _oFont8n  := TFont():New("Courier New", 09, 08,   ,.T.,  ,   ,  ,    , .F.)
   _oFont10  := TFont():New("Courier New", 09, 10,.T.,.F., 5,.T., 5, .T., .F.)
   _oFont10n := TFont():New("Courier New", 09, 10,.T.,.T., 5,.T., 5, .T., .F.)
   _oFont12  := TFont():New("Courier New", 09, 12,.T.,.F., 5,.T., 5, .T., .F.)
   _oFont12n := TFont():New("Courier New", 09, 12,.T.,.T., 5,.T., 5, .T., .F.)
   _oFont16  := TFont():New("Courier New", 09, 16,.T.,.F., 5,.T., 5, .T., .F.)
   _oFont16n := TFont():New("Courier New", 09, 16,.T.,.T., 5,.T., 5, .T., .F.)
   _oFont24  := TFont():New("Courier New", 09, 24,.T.,.T., 5,.T., 5, .T., .F.)
   _oBrush := TBrush():New("",4)
   //+---------------------------------------------+
   //¦ Variaveis utilizadas para parametros       ¦
   //¦ mv_par01  // Duplicata de           ¦
   //¦ mv_par02  // Duplicata ate             ¦
   //¦ mv_par03  // Serie                  ¦
   //  mv_par04  // TIPO VALOR
   //  MV_PAR05  // Nº VIAS
   //+---------------------------------------------+
   dbselectarea("SX1")
   dbsetorder(1)
   dbseek("MTR750    05")
   if !found()
      reclock("SX1",.t.)
      sx1->x1_grupo:="MTR750"
      sx1->x1_ordem:="05"
      sx1->x1_pergunt:="Nº Vias...?"
      sx1->x1_variavl:="mv_ch5"
      sx1->x1_tipo:="N"
      sx1->x1_tamanho:=1
      sx1->x1_gsc:="C"
      sx1->x1_var01:="mv_par05"
      sx1->x1_def01:="4"
      sx1->x1_def02:="2"
      msunlock()
   endif
   pergunte("MTR750",.T.)
   dbSelectArea("SE1")
   dbSetOrder(1)
   dbSeek(Xfilial()+mv_par03+MV_PAR01)
   wnrel :="DUPLI"
   _oPrint:= TMSPrinter():New( "Espelho de Duplicatas" )
   _oPrint:Setup()
   _oPrint:SetPortrait() // ou SetLandscape()
   *******************************
   *** inicia variaveis usada
   ******************************
   nlin:=40
   ncol:=112
   While E1_PREFIXO == mv_par03 .and. SE1->E1_NUM<=MV_PAR02 .AND. !Eof()
      //Cabeçalho do Espelho
      viadup:=1
      cPlaca:=""
      cMotor:=""
      if se1->e1_prefixo=="0  "
         // DESCUBRO A VIAGEM
         DBSELECTAREA("DT6")
         DBSETORDER(1)  // FILIAL+FILDOC+DOC+SERIE
         DBSEEK(SE1->E1_FILIAL+SE1->E1_FILIAL+SE1->E1_NUM+SE1->E1_PREFIXO)
         // ACHO O VEICULO
         DBSELECTAREA("DUP")
         DBSETORDER(1)  //
         DBSEEK(XFILIAL("DUP")+SE1->E1_FILIAL+DT6->DT6_NUMVGA)
         cPlaca:=DUP->DUP_CODVEI
         // AGORA O MOTORISTA
         DBSELECTAREA("DA4")
         DBSETORDER(1) // FILIAL+CODIGO
         DBSEEK(XFILIAL("DA4")+DUP->DUP_CODMOT)
         cMotor:=DA4->DA4_NOME
         DBSELECTAREA("SE1")
      endif
      FOR NPAG:=1 TO if(mv_par05==1,2,1)
         ntopo:=50
         _oPrint:StartPage()
         FOR NVIA:=1 TO 2
            _oPRINT:SAY(ntopo+nlin*3,ncol*00.4,ALLTRIM(SM0->M0_NOMECOM )                ,_oFONT10n)
            _oPRINT:SAY(ntopo+nlin*3,ncol*13.5,"DUPLICATA DE VENDA MERCANTIL"           ,_oFONT12n)
            _oPRINT:SAY(ntopo+nlin*4,ncol*00.4, AllTrim(SM0->M0_ENDCOB) + " - " + AllTrim(SM0->M0_CIDCOB)+ " - " + AllTrim(SM0->M0_ESTCOB) ,_oFONT10n)
            _oPRINT:SAY(ntopo+nlin*4,ncol*13.5,"NR.: " +  SE1->E1_NUM+" / "+SE1->E1_PREFIXO  ,_oFONT12n)
            _oPRINT:SAY(ntopo+nlin*5,ncol*00.4,"FONE/FAX: " + AllTrim(SM0->M0_TEL) + " - CEP: " + AllTrim(SM0->M0_CEPCOB),_oFONT10)
            _oPRINT:SAY(ntopo+nlin*5,ncol*13.5,"VIA "+STR(VIADUP,1,0)+"/4",_oFONT10)
            _oPRINT:SAY(ntopo+nlin*6,ncol*00.4,"CNPJ: " + AllTrim(SM0->M0_CGC)+ " - IE.: " + AllTrim(SM0->M0_INSC),_oFONT10)
            _oPRINT:SAY(ntopo+nlin*6,ncol*13.5,"Emissão : "+dtoc(SE1->E1_EMISSAO),_oFONT12n)
            _oPRINT:SAY(ntopo+nlin*8,ncol*02.5,"FATURA",_oFONT10n)
            _oPRINT:SAY(ntopo+nlin*8,ncol*08.5,"DUPLICATA",_oFONT10n)
            _oPRINT:SAY(ntopo+nlin*8,ncol*12.7,"VENCIMENTO",_oFONT10n)
            _oPRINT:SAY(ntopo+nlin*8,ncol*15.2,"RELACAO DE NOTAS FISCAIS",_oFONT10n)
            _oPRINT:SAY(ntopo+nlin*10,ncol*01.6,"VALOR",_oFONT10n)
            _oPRINT:SAY(ntopo+nlin*10,ncol*04.5,"NUMERO",_oFONT10n)
            _oPRINT:SAY(ntopo+nlin*10,ncol*07.4,"VALOR R$",_oFONT10n)
            _oPRINT:SAY(ntopo+nlin*10,ncol*10.0,"Nº DE ORDEM",_oFONT10n)
            _oPRINT:SAY(ntopo+nlin*10,ncol*15.3,"NUMERO",_oFONT10)
            _oPRINT:SAY(ntopo+nlin*10,ncol*17.8,"VALOR R$",_oFONT10)
            lApresentacao := .F.
            dbSelectArea("SF2")
            dbSetOrder(1)
            If dbSeek(Xfilial("SF2")+SE1->E1_NUM+SE1->E1_PREFIXO)
               If SF2->F2_COND == "044"
                  lApresentacao := .T.
               Endif
               nTotNF := TOTFAT(SE1->E1_FILIAL+SE1->E1_NUM+SE1->E1_PREFIXO+SE1->E1_CLIENTE)
               //SF2->F2_VALBRUT
            Else
               nTotNF := 0
            Endif
            If nTotNF > 0
               _oPRINT:SAY(ntopo+nlin*12,ncol*01.5,TRANSFORM(NTOTNF,"@E 999,999.99"),_oFONT10)
            Endif
            _oPRINT:SAY(ntopo+nlin*12,ncol*04.3,SE1->E1_NUM,_oFONT8)
            //If SE1->E1_MOEDA == 1
            //_oPRINT:SAY(ntopo+nlin*12,ncol*07.0,TRANSFORM(SE1->E1_VALOR,"@E 999,999.99"),_oFONT10) 
           //	Else  
         	_oPRINT:SAY(ntopo+nlin*12,ncol*07.0,TRANSFORM(SE1->E1_VLCRUZ,"@E 999,999.99"),_oFONT10)   
          //	Endif
         	_oPRINT:SAY(ntopo+nlin*12,ncol*11.0,SE1->E1_PARCELA,_oFONT10)
            If lApresentacao
               _oPRINT:SAY(ntopo+nlin*11,ncol*12.8,"APRESENTACAO",_oFONT10)
            Else
               _oPRINT:SAY(ntopo+nlin*11,ncol*12.8,dtoc(SE1->E1_VENCREA),_oFONT10)
            Endif
            If nTotNF > 0
               _oPRINT:SAY(ntopo+nlin*12,ncol*15.0,SE1->E1_NUM,_oFONT8)
               _oPRINT:SAY(ntopo+nlin*12,ncol*17.5,TRANSFORM(NTOTNF,"@E 999,999.99"),_oFONT10)
            Endif
            //linhas horizontais
            _oPRINT:LINE(ntopo+nlin*02 ,ncol*00.4,ntopo+nlin*02,ncol*20.0)
            _oPRINT:LINE(ntopo+nlin*07 ,ncol*00.4,ntopo+nlin*07,ncol*20.0)
            _oPRINT:LINE(ntopo+nlin*11 ,ncol*00.4,ntopo+nlin*11,ncol*12.5)
            _oPRINT:LINE(ntopo+nlin*11 ,ncol*14.8,ntopo+nlin*11,ncol*20.0)
            _oPRINT:LINE(ntopo+nlin*13 ,ncol*00.4,ntopo+nlin*13,ncol*14.8)
            _oPRINT:LINE(ntopo+nlin*19 ,ncol*00.4,ntopo+nlin*19,ncol*14.8)
            _oPRINT:LINE(ntopo+nlin*23 ,ncol*00.4,ntopo+nlin*23,ncol*20.0)
            _oPRINT:LINE(ntopo+nlin*28 ,ncol*00.4,ntopo+nlin*28,ncol*20.0)
            //linhas verticais
            _oPRINT:LINE(ntopo+nlin*02 ,ncol*13.0,ntopo+nlin*07,ncol*13.0)
            _oPRINT:LINE(ntopo+nlin*07 ,ncol*06.0,ntopo+nlin*13,ncol*06.0)
            _oPRINT:LINE(ntopo+nlin*07 ,ncol*12.5,ntopo+nlin*13,ncol*12.5)
            _oPRINT:LINE(ntopo+nlin*07 ,ncol*14.8,ntopo+nlin*28,ncol*14.8)
            _oPRINT:LINE(ntopo+nlin*09 ,ncol*00.4,ntopo+nlin*09,ncol*20.0)
            _oPRINT:LINE(ntopo+nlin*09 ,ncol*04.0,ntopo+nlin*13,ncol*04.0)
            _oPRINT:LINE(ntopo+nlin*09 ,ncol*09.7,ntopo+nlin*13,ncol*09.7)
            _oPRINT:LINE(ntopo+nlin*09 ,ncol*16.6,ntopo+nlin*23,ncol*16.6)
            _oPRINT:LINE(ntopo+nlin*19 ,ncol*02.7,ntopo+nlin*23,ncol*02.7)
            DbSelectArea("SA1")
            DbSetOrder(1)
            DbSeek(Xfilial()+SE1->E1_CLIENTE+SE1->E1_LOJA)
            _oPRINT:SAY(ntopo+nlin*14,ncol*02.0,"NOME.......: "+SA1->A1_NOME ,_oFONT10)
            _oPRINT:SAY(ntopo+nlin*15,NCOL*02.0,"ENDERECO...: "+SA1->A1_END ,_oFONT10)
            _oPRINT:SAY(ntopo+nlin*16,NCOL*02.0,"MUNICIPIO..: "+SA1->A1_MUN ,_oFONT10)
            _oPRINT:SAY(ntopo+nlin*16,NCOL*08.5,"CEP.: "+SA1->A1_CEP  ,_oFONT10)
            _oPRINT:SAY(ntopo+nlin*16,NCOL*11.5,"ESTADO.:"+SA1->A1_EST ,_oFONT10)
            _oPRINT:SAY(ntopo+nlin*17,NCOL*02.0,"PRACA PGTO.: "+SA1->A1_ENDCOB ,_oFONT10)
            _oPRINT:SAY(ntopo+nlin*18,NCOL*02.0,"CNPJ/CPF...: "+SA1->A1_CGC  ,_oFONT10)
            _oPRINT:SAY(ntopo+nlin*18,NCOL*09.3,"INSC.ESTADUAL.: "+SA1->A1_INSCR ,_oFONT10)
            DbSelectArea("SE1")
            _oPRINT:SAY(ntopo+nlin*18,NCOL*09.3,"INSC.ESTADUAL.: "+SA1->A1_INSCR ,_oFONT10)
            _oPRINT:SAY(ntopo+nlin*20,NCOL*01.0," VALOR" ,_oFONT10n)
            _oPRINT:SAY(ntopo+nlin*21,NCOL*01.0,"  POR " ,_oFONT10n)
            _oPRINT:SAY(ntopo+nlin*22,NCOL*01.0,"EXTENSO",_oFONT10n)
            _oPRINT:SAY(ntopo+nlin*20,ncol*03.0,Subs(RTRIM(SUBS(EXTENSO(SE1->E1_VLCRUZ),001,71)) + REPLICATE("*",71),1,71),_oFONT8)
            _oPRINT:SAY(ntopo+nlin*21,ncol*03.0,Subs(RTRIM(SUBS(EXTENSO(SE1->E1_VLCRUZ),072,71)) + REPLICATE("*",71),1,71),_oFONT8)
            _oPRINT:SAY(ntopo+nlin*22,ncol*03.0,Subs(RTRIM(SUBS(EXTENSO(SE1->E1_VLCRUZ),144+71)) + REPLICATE("*",71),1,71),_oFONT8)
            if !empty(cmotor)
               _oPRINT:SAY(ntopo+nlin*24,ncol*01.0,"Motorista: "+cMotor,_oFONT10)
            endif
            _oPRINT:SAY(ntopo+nlin*24,ncol*16.0,"Repres: "+ E1_vend1,_oFONT10)
            if !empty(cPlaca)
               _oPRINT:SAY(ntopo+nlin*25,ncol*01.0,"Placa....: "+cPlaca,_oFONT10)
            endif
            _oPRINT:SAY(ntopo+nlin*25,ncol*16.0,"Comiss: "+ transform(E1_comis1,"999.99%"),_oFONT10)
            _oPRINT:LINE(ntopo+nlin*26,ncol*03.5,ntopo+nlin*26,ncol*10.0)
            _oPRINT:SAY(ntopo+nlin*26,ncol*16.0,"....R$: "+ transform(((E1_vlcruz-E1_frtinc)*e1_comis1)/100,"@E 999,999.99"),_oFONT10)
            _oPRINT:SAY(ntopo+nlin*27,ncol*04.5,"ASSINATURA DO EMITENTE",_oFONT10)
            _oPRINT:SAY(ntopo+nlin*27,ncol*16.0,"FrtInc: "+ transform(E1_frtinc,"@E 999,999.99"),_oFONT10)
            // aceite
            vaceite:="       Reconheço(emos) a exatidão desta DUPLICATA DE VENDA MERCANTIL, na importância acima, que pagarei(emos) à "
            vaceite:=vaceite+alltrim(SM0->M0_NOMECOM)+"., ou a sua ordem, na praça e vencimento acima indicados. Em caso de mora, a contar da data do vencimento, serão acrescidos "
            vaceite:=vaceite+"juros moratórios à razão de 1% ao mês e correção monetária pelo IGP-M(FGV) ou outro índice que venha a ser estabelecido pelo Governo Federal."
            _oPRINT:SAY(ntopo+nlin*29,ncol*0.5,memoline(vaceite,140,1),_oFONT8)
            _oPRINT:SAY(ntopo+nlin*30,ncol*0.5,memoline(vaceite,140,2),_oFONT8)
            _oPRINT:SAY(ntopo+nlin*31,ncol*0.6,memoline(vaceite,140,3),_oFONT8)
            _oPRINT:SAY(ntopo+nlin*33,ncol*09.0,"ACEITE EM    /   /",_oFONT10n)
            _oPRINT:LINE(ntopo+nlin*33.8,ncol*14.0,ntopo+nlin*33.8,ncol*20.0)
            _oPRINT:SAY(ntopo+nlin*34,ncol*15.0,"Assinatura do Sacado",_oFONT10n)
            // PONTILHADO MEIA PAGINA
            _oPRINT:SAY(ntopo+nlin*40,ncol*00.4,replicate("- ",60),_oFONT10)
            ntopo+=1650
            VIADUP+=1
         NEXT
         _oPRINT:ENDPAGE()
      NEXT
      DbSelectArea("SE1")
      DBSKIP()
   EndDO
   _oPRINT:END()
   _oPRINT:PREVIEW()
   DbSelectArea("SE1")
   DbSetOrder(1)
   DbSelectArea("SA1")
   DbSetOrder(1)
return
//--------------------------------------------------------------------------------------------------//
STATIC FUNCTION TOTFAT(pfat)
   // OBTEM O VALOR TOTAL DA DIVIDA independente do valor da nota - machado 08/05/13 (ref nf 01-4-000009647)
   local fatarea:=getarea()
   xQuery:="SELECT SUM(E1_VLCRUZ) AS VTOTAL FROM SE1010 WHERE D_E_L_E_T_=' ' AND"
   xQuery+=" E1_FILIAL+E1_NUM+E1_PREFIXO+E1_CLIENTE='"+pfat+"'"
   xQuery:= ChangeQuery(xQuery)
   dbUseArea( .T., 'TOPCONN', TCGENQRY(,,xQuery), "FAT", .F., .T.)
   dbgotop()
   nRet:=fat->vtotal
   dbselectarea("FAT")
   dbclosearea()
   restarea(fatarea)
return nRet
//--------------------------------------------------------------------------------------------------//
