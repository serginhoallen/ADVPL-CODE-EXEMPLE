//{HT} ================================================================================
//{HT} 000011 = User Function MA010BUT()
//{HT} 000029 = User Function MT010BRW()
//{HT} 000056 = User Function MT010CAN
//{HT} 000102 = User Function MT010INC
//{HT} 000117 = User Function MT010ALT
//{HT} 000132 = User Function A010TOK
//{HT} 000181 = USER Function MMENS902
//{HT} 000190 = User Function OS010REJ
//{HT} ================================================================================
User Function MA010BUT()
   //=====================================================//
   //NOMEAR: PE_MT010.PRW
   //NOMEFU: MA010BUT()
   //INICIO: 00/00/00
   //APL001: Inclusão de Botões de usuário no Cadastro de Produtos
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local _aMyBtn := {}
   u_ponto("MA010BUT")
   Aadd(_aMyBtn,{"S4WB005N",{|| U_HELA120() },OemToAnsi("Exclui Tít/Fatores")})
   Aadd(_aMyBtn,{"S4WB005N",{|| U_HELA100() },OemToAnsi("Títulos e Fatores")})
Return( _aMyBtn )
//*******************************************************************
User Function MT010BRW()
   //=====================================================//
   //NOMEAR: PE_MT010.PRW
   //NOMEFU: MA010BRW()
   //INICIO: 15/05/15
   //APL001: Inclusão de Botões de usuário no Browse Cadastro de Produtos
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local aRotUser := {}//Define Array contendo as Rotinas a executar do programa
   // ----------- Elementos contidos por dimensao ------------
   // 1. Nome a aparecer no cabecalho
   // 2. Nome da Rotina associada
   // 3. Usado pela rotina
   // 4. Tipo de Transacao a ser efetuada
   //    1 - Pesquisa e Posiciona em um Banco de Dados
   //    2 - Simplesmente Mostra os Campos
   //    3 - Inclui registros no Bancos de Dados
   //    4 - Altera o registro corrente
   //    5 - Remove o registro corrente do Banco de Dados
   //    6 - Altera determinados campos sem incluir novos Regs
   AAdd( aRotUser, { 'Copia para filial:', 'U_COPIAB1()', 1, 2 } )
Return (aRotUser)
//*******************************************************************
User Function MT010CAN
   //=====================================================//
   //NOMEAR: PE_MT010.PRW
   //NOMEFU: MT010CAN
   //INICIO: 27/09/2016
   //APL001:
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local ARB1   :={}
   Local nOpc   := ParamIxb[1]
   Local ifil   :=0
   Local ListaFil :={'01','21','62','63'}
   Local vFilial :=xFilial('SB1')
   u_ponto("MT010CAN")
   if inclui .and. nOpc==1
      //copia para outras filiais
      // FAZ A IMAGEM do registro atual
      FOR F:=1 TO FCOUNT()
         AADD(ARB1,{FIELDGET(F),FIELDNAME(F)})
      NEXT
      for ifil:=1 to len(listafil)
         if listafil[ifil]<>vFilial
            ARB1[1][1]:=listafil[ifil] // ATRIBUI A NOVA FILIAL
            // GAVA NA FILIAL DESTINO
            DBSELECTAREA("SB1")
            RECLOCK("SB1",.T.)
            FOR F:=1 TO FCOUNT()
               IF     ARB1[F][2]="R_E_C_N_O_"
               ELSEIF ARB1[F][2]="D_E_L_E_T_"
               ELSEIF ARB1[F][2]="B1_USERLGA"
               ELSEIF ARB1[F][2]="B1_USERLGI"
               ELSE
                  FIELDPUT(F,ARB1[F][1])
               ENDIF
            NEXT
            MSUNLOCK()
            ALERT("Copiado para "+listafil[ifil])
         endif
      next
   endif
RETURN
//*******************************************************************
User Function A010TOK
   //=====================================================//
   //NOMEAR: PE_MT010.PRW
   //NOMEFU: MT010ALT
   //INICIO: 25/07/13
   //APL001:
   //CHM001: ANTES da gravação da alteração/inclusao em B1
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local lRetorno := .T.
   Local aInfo  := {}
   local HTb1Area := getarea()
   Local TipoVar
   Local cOld
   Local cNew
   u_ponto("A010TOK")
   IF ALTERA
      dbSelectArea("SB1")
      dbSetOrder(1)
      dbSeek(xFilial("SB1")+M->B1_COD)
      For j:=1 to FCount()
         If FieldGet(FieldPos(FieldName(j))) <> &("M->"+(FieldName(j)))
            If Len(aInfo) == 0
               aadd(aInfo , "902-Campos alterados no cadastro do Produto: " +M->B1_COD )
               aadd(aInfo , "pelo usuário: "+Substr(cUsuario,7,15) )
               aadd(aInfo , " " )
            Endif                                             
            tipovar:=ValType(FieldGet(FieldPos(FieldName(j))))  
            if tipovar=="U" .or. &("M->"+(FieldName(j)))==NIL
	            aadd(aInfo , FieldName(j)+"=>Não pôde ser avaliado")
            else
	            If  tipovar== "N"
	               cOld := Str(FieldGet(FieldPos(FieldName(j))))
	               cNew := Str(&("M->"+(FieldName(j))))
	            Elseif tipovar == "D"
	               cOld := DtoC(FieldGet(FieldPos(FieldName(j))))
	               cNew := DtoC(&("M->"+(FieldName(j))))
	            Elseif tipovar == "C"
	               cOld := FieldGet(FieldPos(FieldName(j)))
	               cNew := &("M->"+(FieldName(j)))
	            Else
	               cOld := ""
	               cNew := ""
	            Endif         
	            aadd(aInfo , FieldName(j) )
	            aadd(aInfo , "Conteúdo Anterior: "+cOld )
	            aadd(aInfo , "Novo Conteúdo....: "+cNew )
	         endif   
         Endif
      Next
      MEnviaMail("902",aInfo)  // ENVIA MENSAGEM POR EMAIL
      RestArea(HTb1Area)
   ENDIF
Return .T.
USER Function MMENS902
   Local cMens := ""
   Local aInfo := PARAMIXB
   For m:=1 to Len(aInfo[1])
      cMens += aInfo[1][m]+CHR(13)+CHR(10)
   Next
Return cMens
//*******************************************************************
User Function OS010REJ
   //=====================================================//
   //NOMEAR: PE_MT010.PRW
   //NOMEFU: OS010REJ
   //INICIO: 00/00/00
   //APL001: para alteração do preço de venda na rotina de reajuste do programa OMSA010. A tabela DA1 está posicionada no momento da chamada do ponto de entrada
   //CHM001: na rotina de reajuste do programa OMSA010
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   u_ponto("OS010REJ")
   aParam := ParamIXB
   If valtype(aParam) == "A"
      Alert(aParam[1])
      Alert(aParam[2])
   Endif
Return
//***************************************************
