//{HT} ================================================================================
//{HT} 000006 = USER FUNCTION C5POS
//{HT} 000039 = USER FUNCTION C5CLIENTE
//{HT} ================================================================================
#Include "PROTHEUS.CH"
USER FUNCTION C5POS
   //=====================================================//
   //NOMEAR: SC5.PRW
   //NOMEFU: C5POS
   //INICIO:
   //APL001: utilizada no browser dos pedidos de vendas
   //CHM001: CAMPO VIRTUAL C5_NOMCLIE
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   IF SC5->C5_TIPO=="D"
      RETURN Posicione("SA2",1,xFilial("SA2")+SC5->C5_CLIENTE+SC5->C5_LOJACLI,"A2_NOME")
   ELSE
      RETURN Posicione("SA1",1,xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI,"A1_NOME")
   ENDIF
RETURN

USER FUNCTION C5CLIENTE
   //=====================================================//
   //NOMEAR: SC5.PRW
   //NOMEFU: C5CLIENTE
   //INICIO: 21/12/12
   //APL001: AVISA SE CLIENTE COM ATRAZO
   //CHM001: VALID DO CAMPO C5_CLIENTE
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   LOCAL C5AREA:=GETAREA()
   c5Query :="SELECT * FROM SE1010 WHERE D_E_L_E_T_=' ' AND E1_CLIENTE='"+M->C5_CLIENTE+"' AND E1_SALDO>0 AND E1_VENCTO<='"+DTOS(DATE()-2)+"'"
   // EM 230115 REIMER MANDOU DIMINUIR A TOLERANCIA DE 5 PARA 2 DIAS.
   c5Query := ChangeQuery(c5Query)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,c5Query),"C5Q",.T.,.T.)
   dbgotop()
   IF C5Q->E1_VALOR>0
      ALERT("O cliente tem titulos em aberto !!!")
      ALERT("TITULO : "+C5Q->E1_NUM+" VENC: "+DTOC(STOD(C5Q->E1_VENCREA))+" na Filial: "+c5q->e1_filial)
      ALERT("O cliente tem titulos em aberto !!!")
      ALERT("TITULO : "+C5Q->E1_NUM+" VENC: "+DTOC(STOD(C5Q->E1_VENCREA))+" na Filial: "+c5q->e1_filial)
   endif
   DBCLOSEAREA()
   RESTAREA(C5AREA)
RETURN .T.
