//{HT} ================================================================================
//{HT} 000009 = USER FUNCTION RETCODNEW()
//{HT} 000048 = user function copiab1
//{HT} 000164 = user function b1b1A()
//{HT} 000223 = user function b1b1B()
//{HT} ================================================================================
#INCLUDE "PROTHEUS.CH"
//***********************************************************
USER FUNCTION RETCODNEW()
   //=====================================================//
   //NOMEAR: SB1.PRW
   //NOMEFU: RETCODNEW()
   //INICIO: 00/00/00
   //APL001:
   //CHM001: GATILHO EM B1_SUBGRUP
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cRetorno := " "
   Local cArea    := GetArea()
   If Empty(M->B1_FAMILI)
      MsgStop("Falta informar a Familia !")
   ElseIf Empty(M->B1_GRUP)
      MsgStop("Falta informar o Grupo !")
   ElseIf Empty(M->B1_SUBGRUP)
      MsgStop("Falta informar o SubGrupo !")
   Else
      cRetorno:=M->B1_FAMILI+B1_GRUP+B1_SUBGRUP+'001'
      cQuery:=" SELECT MAX(B1_COD) AS MAXIMO "
      cQuery+=" FROM "+RetSqlName('SB1')
      cQuery+=" WHERE B1_FILIAL = '"+xFilial('SB1') +"' AND "
      cQuery+="    B1_FAMILI    = '"+ M->B1_FAMILI  +"' AND "
      cQuery+="    B1_GRUP      = '"+ M->B1_GRUP    +"' AND "
      cQuery+="    B1_SUBGRUP   = '"+ M->B1_SUBGRUP +"' AND "
      cQuery+=" D_E_L_E_T_ <> '*' "
      cQuery:=changequery(cquery)
      DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"PROX",.F.,.T.)
      if !Prox->(eof()) // se nao estiver vazio, procura sequencial
         nMax :=  Val(SubStr( PROX->MAXIMO ,5,3) ) + 1
         cRetorno:= Substr(cRetorno,1,4)+StrZero(nMax,3)
      End If
      Prox->(DbCloseArea())
   EndIf
   RestArea(cArea)
Return(cRetorno)
//***********************************************************
user function copiab1
   //=====================================================//
   //NOMEAR: SB1.PRW
   //NOMEFU: COPIAB1
   //INICIO: 14/05/15
   //APL001:
   //CHM001: MA010BUT()
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   local aPerg  :={}
   local cPerg  :="COPIAB1FIL"
   Local AB1COPIA := GetArea()
   Local ARB1  :={}
   //               1          2                          3     4   5    6      7       8
   //..   Grupo    Ordem    Perguntas                 Variavel  Tipo Tam Dec  Variavel GSC
   aAdd( aPerg , { "01", "Copiar Para Filial...?"  , "mv_ch1", "C",  2 , 0 ,"MV_PAR01","G"})
   DbSelectArea("SX1")
   DbSetOrder(1)
   nn:=1
   If !DbSeek(cPerg + aPerg[nn,1] )
      RecLock("SX1",.t.)
      Replace X1_GRUPO   With cPerg  ,  X1_ORDEM   With aPerg[nn,01],;
      X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
      X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
      X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
      X1_GSC     With aPerg[nn,08]
      MsUnlock()
   Endif
   if !pergunte(cPerg,.T.)
      RestArea(AB1COPIA)
      return .t.
   endif
   dbselectarea("SB1")
   if !empty(MV_PAR01)
      // FAZ A IMAGEM do registro atual
      FOR F:=1 TO FCOUNT()
         AADD(ARB1,{FIELDGET(F),FIELDNAME(F)})
      NEXT
      ARB1[1][1]:=MV_PAR01 // ATRIBUI A NOVA FILIAL
      // verifica se é uma filial válida usa o se2 para testar
      dbselectarea("SE2")
      dbsetorder(1)
      dbseek(mv_par01)
      if !found()
         RestArea(AB1COPIA)
         alert(mv_par01+"Não é uma filial válida !")
         return .t.
      endif
      // VERIFICA SE NÃO TEM MESMO no B1
      B1DSC  :=SB1->B1_DESC
      B1FAMILI :=SB1->B1_FAMILI
      B1GRUP :=SB1->B1_GRUP
      B1SUBGRUP:=SB1->B1_SUBGRUP
      B1COD  :=B1FAMILI+B1GRUP+B1SUBGRUP+'001' // CODIGO TEMPORARIO PARA O ITEM NA FILIAL
      DBSELECTAREA("SB1")
      SB1->(DBSETORDER(1)) //B1_FILIAL+B1_COD
      SB1->(DBSEEK(MV_PAR01+SB1->B1_COD))
      IF FOUND()
         RestArea(AB1COPIA)
         ALERT("TEM CADASTRO NA FILIAL "+MV_PAR01+": "+SB1->B1_COD)
         RETURN .T.
      ENDIF
      do while .t.
         //OBTEM O PROXIMO NUMERO SEQUENCIAL NA FILIAL DESTINO
         cQuery:=" SELECT MAX(B1_COD) AS MAXIMO "
         cQuery+=" FROM "+RetSqlName('SB1')
         cQuery+=" WHERE B1_FILIAL = '"+MV_PAR01  +"' AND "
         cQuery+="    B1_FAMILI    = '"+B1FAMILI  +"' AND "
         cQuery+="    B1_GRUP      = '"+B1GRUP    +"' AND "
         cQuery+="    B1_SUBGRUP   = '"+B1SUBGRUP +"' AND "
         cQuery+=" D_E_L_E_T_ <> '*' "
         cQuery:=changequery(cquery)
         DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"PROX",.F.,.T.)
         if Prox->(eof())
            ALERT('ERRO NA SEQUENCIA, NAO É POSSIVEL COPIAR !')
            Prox->(DbCloseArea())
            RETURN .T.
         ELSE
            // se nao estiver vazio, procura sequencial
            nMax :=  Val(SubStr( PROX->MAXIMO ,5,3) ) + 1
            if nmax>999
               // sequencial estourou, avanca b1_subgrup
               B1SUBGRUP:=STR(VAL(B1SUBGRUP)+1,1,0)
               Prox->(DbCloseArea())
               LOOP
            ELSE
               B1COD:= Substr(B1COD,1,3)+B1SUBGRUP+StrZero(nMax,3)
               EXIT
            ENDIF
         EndIf
      ENDDO
      Prox->(DbCloseArea())
      // GAVA NA FILIAL DESTINO
      DBSELECTAREA("SB1")
      RECLOCK("SB1",.T.)
      FOR F:=1 TO FCOUNT()
         IF     ARB1[F][2]="R_E_C_N_O_"
         ELSEIF ARB1[F][2]="D_E_L_E_T_"
         ELSEIF ARB1[F][2]="B1_USERLGA"
         ELSEIF ARB1[F][2]="B1_USERLGI"
         ELSEIF ARB1[F][2]="B1_COD"
            SB1->B1_COD:=B1COD
         ELSEIF ARB1[F][2]="B1_SUBGRUP"
            SB1->B1_SUBGRUP:=B1SUBGRUP
         ELSE
            FIELDPUT(F,ARB1[F][1])
         ENDIF
      NEXT
      MSUNLOCK()
      ALERT("Copiado para "+mv_par01+" com numero "+b1cod)
   endif
   RestArea(AB1COPIA)
return .t.
//***********************************************************
user function b1b1A()
   lOCAL CAMPOS :=""
   dbselectarea("SB1")
   CAMPOS:="O."+FIELDNAME(1)
   FOR I:=2 TO FCOUNT()
      CAMPOS:=CAMPOS+",O."+FIELDNAME(I)
   NEXT
   for VEZ:=1 to 2
      dbselectarea("SB1")
      dbsetorder(1)
      if VEZ=1
         fo:='01'
         fd:='21'
      else
         fo:='21'
         fd:='01'
      endif
      ALERT(FO+'->'+FD)
      cQuery:="SELECT "+CAMPOS
      cQuery+=" FROM SB1010 O "
      cQuery+=" WHERE O.B1_FILIAL = '"+FO+"' "
      cQuery+=" AND O.B1_TIPO NOT IN ('PA','PP','PI','MP','SP','MO')"
      cQuery+=" AND O.D_E_L_E_T_ =' ' "
      cQuery+=" AND O.B1_MSBLQL<>'1'"
      cQuery+=" AND O.B1_COD NOT IN (SELECT D.B1_COD FROM SB1010 D WHERE D.D_E_L_E_T_=' ' AND D.B1_FILIAL='"+FD+"')"
      cQuery:=changequery(cquery)
      DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"ORIG",.F.,.T.)
      DBGOTOP()
      DO WHILE !EOF()
         AO:={}
         DBSELECTAREA("ORIG")
         FOR F:=1 TO fcount()
            AADD(AO,{FIELDGET(F),FIELDNAME(F)})
         NEXT
         DBSELECTAREA("SB1")
         RECLOCK("SB1",.T.)
         FOR F:=1 TO FCOUNT()
            IF     AO[F][2]="R_E_C_N_O_"
            ELSEIF AO[F][2]="D_E_L_E_T_"
            ELSEIF AO[F][2]="B1_USERLGA"
            ELSEIF AO[F][2]="B1_USERLGI"
            ELSEIF AO[F][2]="B1_FABRIC"
               SB1->B1_FABRIC:="_="+ORIG->B1_COD
            ELSEIF AO[F][2]="B1_FILIAL"
               SB1->B1_FILIAL:=FD
            ELSE
               FIELDPUT(F,AO[F][1])
            ENDIF
         NEXT
         MSUNLOCK()
         DBSELECTAREA("ORIG")
         DBSKIP()
      ENDDO
      DBSELECTAREA("ORIG")
      DBCLOSEAREA()
   NEXT
   ALERT("fim B1B1A")
RETURN .T.
//***********************************************************
user function b1b1B()
   lOCAL CAMPOS :=""
   dbselectarea("SB1")
   for VEZ:=1 to 2
      dbselectarea("SB1")
      dbsetorder(1)
      if VEZ=1
         fo:='01'
         fd:='21'
      else
         fo:='21'
         fd:='01'
      endif
      ALERT(FO+'->'+FD)
      cQuery:="SELECT O.B1_COD "
      cQuery+=" FROM SB1010 O "
      cQuery+=" INNER JOIN SB1010 D ON (O.B1_COD=D.B1_COD AND D.B1_FILIAL='"+FD+"' AND D.D_E_L_E_T_=' ' AND D.B1_MSBLQL<>'1')"
      cQuery+=" WHERE O.B1_FILIAL = '"+FO+"' "
      cQuery+=" AND O.B1_TIPO NOT IN ('PA','PP','PI','EM','MP','SP','MO')"
      cQuery+=" AND O.D_E_L_E_T_ =' ' "
      cQuery+=" AND O.B1_ESPECIF <> D.B1_ESPECIF"
      cQuery+=" AND O.B1_MSBLQL<>'1'"
      cQuery:=changequery(cquery)
      DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"ORIG",.F.,.T.)
      DBGOTOP()
      DO WHILE !EOF()
         // FAZ A IMAGEM do registro atual
         dbselectarea("SB1")
         dbsetorder(1)
         //----------------------------------------------------
         dbseek(FO+orig->b1_cod)
         AO  :={}
         FOR F:=1 TO fcount()
            AADD(AO,{FIELDGET(F),FIELDNAME(F)})
         NEXT
         CANT  :=SB1->B1_COD
         OCOD  :=SB1->B1_COD
         OFAMILI :=SB1->B1_FAMILI
         OGRUP  :=SB1->B1_GRUP
         OSUBGRUP :=SB1->B1_SUBGRUP
         reclock("SB1",.f.)
         sb1->b1_msblql:="1"
         sb1->b1_fabric:="BLOQ"
         msunlock()
         //----------------------------------------------------
         dbseek(FD+orig->b1_cod)
         AD  :={}
         FOR F:=1 TO fcount()
            AADD(AD,{FIELDGET(F),FIELDNAME(F)})
         NEXT
         DCOD  :=SB1->B1_COD
         DFAMILI :=SB1->B1_FAMILI
         DGRUP  :=SB1->B1_GRUP
         DSUBGRUP :=SB1->B1_SUBGRUP
         reclock("SB1",.f.)
         sb1->b1_msblql:="1"
         sb1->b1_fabric:="BLOQ"
         msunlock()
         //----------------------------------------------------
         //pego novo codigo
         do while .t.
            cQuery:=" SELECT MAX(B1_COD) AS MAXIMO "
            cQuery+=" FROM "+RetSqlName('SB1')
            cQuery+=" WHERE B1_FILIAL = '"+FO        +"' AND "
            cQuery+="    B1_FAMILI    = '"+OFAMILI  +"' AND "
            cQuery+="    B1_GRUP      = '"+OGRUP    +"' AND "
            cQuery+="    B1_SUBGRUP   = '"+OSUBGRUP +"' AND "
            cQuery+=" D_E_L_E_T_ <> '*' "
            cQuery:=changequery(cquery)
            DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"PROX",.F.,.T.)
            if Prox->(eof())
               ALERT('ERRO NA SEQUENCIA, NAO É POSSIVEL COPIAR !')
               Prox->(DbCloseArea())
               RETURN .T.
            ELSE
               // se nao estiver vazio, procura sequencial
               nMax :=  Val(SubStr( PROX->MAXIMO ,5,3) ) + 1
               if nmax>999
                  // sequencial estourou, avanca b1_subgrup
                  OSUBGRUP:=STR(VAL(OSUBGRUP)+1,1,0)
                  Prox->(DbCloseArea())
               ELSE
                  OCOD:= Substr(OCOD,1,3)+OSUBGRUP+StrZero(nMax,3)
                  EXIT
               ENDIF
            EndIf
         ENDDO
         Prox->(DbCloseArea())
         // INCLUI NAS DUAS COM A DESCRIÇÃO DA ORIGEM
         FOR X:=1 TO 2
            DBSELECTAREA("SB1")
            RECLOCK("SB1",.T.)
            FOR F:=1 TO FCOUNT()
               IF     AO[F][2]="R_E_C_N_O_"
               ELSEIF AO[F][2]="D_E_L_E_T_"
               ELSEIF AO[F][2]="B1_USERLGA"
               ELSEIF AO[F][2]="B1_USERLGI"
               ELSEIF AO[F][2]="B1_FABRIC"
                  SB1->B1_FABRIC:="B="+CANT
               ELSEIF AO[F][2]="B1_FILIAL"
                  SB1->B1_FILIAL:=IF(X==1,FO,FD)
               ELSEIF AO[F][2]="B1_COD"
                  SB1->B1_COD:=OCOD
               ELSEIF AO[F][2]="B1_SUBGRUP"
                  SB1->B1_SUBGRUP:=OSUBGRUP
               ELSE
                  FIELDPUT(F,AO[F][1])
               ENDIF
            NEXT
            MSUNLOCK()
         NEXT
         //***********************************************************************************************
         //pego novo codigo
         do while .t.
            cQuery:=" SELECT MAX(B1_COD) AS MAXIMO "
            cQuery+=" FROM "+RetSqlName('SB1')
            cQuery+=" WHERE B1_FILIAL = '"+FO        +"' AND "
            cQuery+="    B1_FAMILI    = '"+OFAMILI  +"' AND "
            cQuery+="    B1_GRUP      = '"+OGRUP    +"' AND "
            cQuery+="    B1_SUBGRUP   = '"+OSUBGRUP +"' AND "
            cQuery+=" D_E_L_E_T_ <> '*' "
            cQuery:=changequery(cquery)
            DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"PROX",.F.,.T.)
            if Prox->(eof())
               ALERT('ERRO NA SEQUENCIA, NAO É POSSIVEL COPIAR !')
               Prox->(DbCloseArea())
               RETURN .T.
            ELSE
               // se nao estiver vazio, procura sequencial
               nMax :=  Val(SubStr( PROX->MAXIMO ,5,3) ) + 1
               if nmax>999
                  // sequencial estourou, avanca b1_subgrup
                  OSUBGRUP:=STR(VAL(OSUBGRUP)+1,1,0)
                  Prox->(DbCloseArea())
               ELSE
                  OCOD:= Substr(OCOD,1,3)+OSUBGRUP+StrZero(nMax,3)
                  EXIT
               ENDIF
            EndIf
         ENDDO
         Prox->(DbCloseArea())
         // INCLUI NAS DUAS COM A DESCRIÇÃO DO DESTINO
         FOR X:=1 TO 2
            DBSELECTAREA("SB1")
            RECLOCK("SB1",.T.)
            FOR F:=1 TO FCOUNT()
               IF     AD[F][2]="R_E_C_N_O_"
               ELSEIF AD[F][2]="D_E_L_E_T_"
               ELSEIF AD[F][2]="B1_USERLGA"
               ELSEIF AD[F][2]="B1_USERLGI"
               ELSEIF AO[F][2]="B1_FABRIC"
                  SB1->B1_FABRIC:="C="+CANT
               ELSEIF AD[F][2]="B1_FILIAL"
                  SB1->B1_FILIAL:=IF(X==1,FO,FD)
               ELSEIF AD[F][2]="B1_COD"
                  SB1->B1_COD:=OCOD
               ELSEIF AD[F][2]="B1_SUBGRUP"
                  SB1->B1_SUBGRUP:=OSUBGRUP
               ELSE
                  FIELDPUT(F,AD[F][1])
               ENDIF
            NEXT
            MSUNLOCK()
         NEXT
         //***********************************************************************************************
         dbselectarea("ORIG")
         dbskip()
      enddo
      dbselectarea("ORIG")
      dbclosearea()
   next
   ALERT('FIM B1B1B !')
return .t.
//***********************************************************
