//{HT} ================================================================================
//{HT} 000008 = User Function SF2460I()
//{HT} 000130 = USER FUNCTION M460FIM
//{HT} 000164 = User Function MA030TOK()
//{HT} 000211 = USER Function MMENS901
//{HT} ================================================================================
#INCLUDE "PROTHEUS.CH"
User Function SF2460I()
   //=====================================================//
   //NOMEAR: PE_FT460.PRW
   //NOMEFU: SF2460I()
   //INICIO: 22/03/2010
   //APL001:
   //CHM001: apos a atualizacao de todos os arquivos, e antes de contabilizar os lancamentos contabeis.
   //DEP001: Na função que gera registros em SF2 (Cabeçalho das Notas Ficais de Saída) e acumula valores.
   //PAR001:
   //ALT01:
   //=====================================================//
   Local aArea     := GetArea()
   Local lModificar := .f.
   local alvo
   local notaant
   Local i := 0
   
   u_ponto("SF2460I")
   if sf2->f2_serie=='0  '  // ctrc/crte
      return .t.
   endif                                                               
   ALVO  :=sf2->f2_filial + SF2->F2_DOC + SF2->F2_SERIE
   // VERIFICA QUEBRA DE SEQUENCIA - PEDIDO POR ELTON 22/09/17 - MACHADO
   notaant:=sf2->f2_filial+padl(val(sf2->f2_doc)-1,9,'0')+sf2->f2_serie
   DbSelectArea("SF2")
   DbSetOrder(1)
   DbSeek( notaant )
   IF !FOUND()
   	ALERT('ATENÇÃO ! VERIFIQUE A SEQUENCIA DAS NOTAS FISCAIS !')
   	ALERT('ATENÇÃO ! VERIFIQUE A SEQUENCIA DAS NOTAS FISCAIS !')
   	ALERT('ATENÇÃO ! VERIFIQUE A SEQUENCIA DAS NOTAS FISCAIS !')
   ENDIF            
   DbSeek( alvo )  // reposiciona
   
   // NOVO TRATAMENTO PARA O CASO DA NOTA TER COMO ORIGEM MAIS DE UM PEDIDO.
   // MACHADO 06/01/2015
   VFRTINC :=0
   VNUMPED :=0
   CTRLPED  :=""
   DADOSEXP :={} // PARA POPULAR A CDL
   DbSelectArea("SD2")
   DbSetOrder(3)
   DbSeek( ALVO )
   DO WHILE !EOF() .AND. ALVO==SD2->D2_FILIAL + SD2->D2_DOC + SD2->D2_SERIE
      If !Empty( SD2->D2_Pedido )
         IF CTRLPED<>SD2->D2_Pedido+SD2->D2_ITEM
            VNUMPED:=VNUMPED+1
            CTRLPED:=SD2->D2_Pedido+SD2->D2_ITEM
         ENDIF
         DbSelectArea("SC5")
         DbSetOrder(1)
         DbSeek( xFilial("SC5") + SD2->D2_Pedido )
         VFRTINC:=VFRTINC+((SC5->C5_FrtInc*SF2->F2_PBRUTO)/1000)
         if !empty(sc5->c5_locembA)
            aadd(dadosexp,{SC5->C5_UFEMBAR ,SC5->C5_LOCEMBA, SD2->D2_ITEM,SD2->D2_COD})
         ENDIF
         // seta o pedido de venda como lido POR TODOS para uso pela planilha de producao - 23/10/14
         DbSelectArea("SC6")
         DbSetOrder(1)
         DbSeek( xFilial("SC6") + SD2->D2_Pedido )
         do while !eof() .and. sd2->d2_pedido==sc6->c6_num
            reclock("SC6",.f.)
            sc6->c6_htlido:="ABCDEFGHIJKLMNOPQRSTUVWXYZ"
            msunlock()
            dbskip()
         enddo
      ENDIF
      DbSelectArea("SD2")
      DBSKIP()
   ENDDO
   DbSelectArea("SD2")
   DbSeek( ALVO )
   If VNUMPED>0
      // REPOSICIONA NO (PRIMEIRO) PEDIDO
      DbSelectArea("SC5")
      DbSetOrder(1)
      DbSeek( xFilial("SC5") + SD2->D2_Pedido )
      DBSelectArea("SF2")
      RecLock("SF2",.f.)
      SF2->F2_FrtInc := (VFRTINC/VNUMPED)   // FRETE POR TONELADA MACHADO 12/01/2010
      SF2->F2_TICKET := SC5->C5_TICKET
      SF2->F2_CLIMEN := SC5->C5_CLIMEN
      SF2->F2_FRIICM := SC5->C5_FRIICM
      SF2->F2_FRIALI := SC5->C5_FRIALI
      SF2->F2_FRIBAS := SC5->C5_FRIBAS
      SF2->F2_FRIVAL := SC5->C5_FRIVAL
      SF2->F2_SMEN  := SC5->C5_SMEN
      SF2->F2_DMEN  := SC5->C5_DMEN
      SF2->F2_LACRE  := SC5->C5_LACRE
      SF2->F2_CONTAIN:= SC5->C5_CONTAIN
      SF2->F2_INVOICE:= SC5->C5_INVOICE
      SF2->F2_TRANSP := SC5->C5_TRANSP
      MsUnLock()
   ENDIF
   IF SF2->F2_FrtInc>0
      cNum    := SF2->F2_CLIENTE+ SF2->F2_LOJA + SF2->F2_PREFIXO + SF2->F2_DUPL
      aDupli  := Condicao(SF2->F2_VALMERC,SF2->F2_COND,,SF2->F2_EMISSAO)
      nValParc:= ( SF2->F2_FrtInc / Len( aDupli ) )
      DbSelectArea("SE1")
      DbSetOrder(2)
      DbSeek(xFilial("SE1") + cNum )
      While !Eof() .And. SE1->E1_CLIENTE + SE1->E1_LOJA + SE1->E1_Prefixo + SE1->E1_Num == cNum
         RecLock("SE1",.f.)
         If SE1->E1_TIPO=="NF " .AND. SF2->F2_FrtInc>0
            SE1->E1_FRTINC:=nValParc
         EndIf
         MsUnLock()
         DbSkip()
      EndDo
   ENDIF
   RestArea(aArea)
   // ATUALIZA CDL (EXPORTAÇÕES)
   if !empty(SC5->C5_LOCEMBA)
      dbselectarea("CDL")
      dbsetorder(2) // filial+doc+serie+cliente+loja+itemnf+numde+....
      FOR I:=1 TO LEN(DADOSEXP)
         reclock("CDL",.t.)
         cdl->cdl_filial :=sf2->f2_filial
         cdl->cdl_doc  :=sf2->f2_doc
         cdl->cdl_serie :=sf2->f2_serie
         cdl->cdl_espec :=sf2->f2_especie
         cdl->cdl_client :=sf2->f2_cliente
         cdl->cdl_loja  :=sf2->f2_loja
         cdl->cdl_inddoc :="0"
         cdl->cdl_natexp :="0"
         cdl->cdl_pais  :=sa1->a1_pais
         cdl->cdl_ufemb :=dadosexp[i][1]
         cdl->cdl_locemb :=dadosexp[i][2]
         cdl->cdl_itemnf :=dadosexp[i][3]
         cdl->cdl_prodnf :=dadosexp[i][4]
         msunlock()
      NEXT
   endif
   //----------------------------------------RESTAURA PRA COMECAR OUTRO PROCESSO  MACHADO 22/03/10
   RestArea(aArea)
Return
//*******************************************************************
USER FUNCTION M460FIM
   //=====================================================//
   //NOMEAR: PE_M46~1.PRW
   //NOMEFU: M460FIM
   //INICIO: 00/00/00
   //APL001: chama dados complementares ( INFNFSAI )
   //CHM001: Este P.E. e' chamado apos a Gravacao da NF de Saida, e fora da transação
   //DEP001: CMPNFS
   //PAR001:
   //ALT001:
   //=====================================================//
   LOCAL M460AREA:=GETAREA()
   u_ponto("M460FIM")
   if sf2->f2_serie=='0  '  // ctrc/crte
      return .t.
   endif
   // como nem sempre o monitor grava os campos na hora (as vezes demora precisamos cancelar a nf)
   // entao gravo eu mesmo, manualmente. = machado 03/06/12
   dbselectarea("SF2")
   dbsetorder(1)
   DBSEEK(XfILIAL("SF2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE)
   if found()
      if empty(sf2->f2_dautnfe)
         reclock("SF2",.f.)
         sf2->f2_dautnfe:=date()
         sf2->f2_hautnfe:=time()
         msunlock()
      endif
   endif
   u_CmpNFS(SF2->F2_DOC, SF2->F2_SERIE, SF2->F2_CLIENTE)
   RESTAREA(M460AREA)
RETURN
//*******************************************************************
User Function MA030TOK()
   //=====================================================//
   //NOMEAR: PE_FT460.PRW
   //NOMEFU: MA030TOK
   //INICIO:
   //APL001: Função de Validação alteração cliente
   //CHM001: Nas validações após a confirmação, antes da gravação do cliente,
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local lRetorno := .T.
   Local aInfo  := {}
   Local j := 0
   local HTa1Area := getarea()
   u_ponto("MA030TOK")
   dbSelectArea("SA1")
   dbSetOrder(1)
   dbSeek(xFilial("SA1")+M->A1_COD)
   For j:=1 to FCount()
      If FieldGet(FieldPos(FieldName(j))) <> &("M->"+(FieldName(j)))
         If Len(aInfo) == 0
            aadd(aInfo , "901-Campos alterados no cadastro do Cliente: " +M->A1_COD )
            aadd(aInfo , "pelo usuário: "+Substr(cUsuario,7,15) )
            aadd(aInfo , " " )
         Endif   
			tipovar:=ValType(FieldGet(FieldPos(FieldName(j))))  
         if tipovar=="U" .or. &("M->"+(FieldName(j)))==NIL
	         aadd(aInfo , FieldName(j)+"=>Não pôde ser avaliado")
         else         
         	If tipovar== "N"
	            cOld := Str(FieldGet(FieldPos(FieldName(j))))
	            cNew := Str(&("M->"+(FieldName(j))))
	         Elseif tipovar== "D"
	            cOld := DtoC(FieldGet(FieldPos(FieldName(j))))
	            cNew := DtoC(&("M->"+(FieldName(j))))
	         Elseif tipovar== "C"
	            cOld := FieldGet(FieldPos(FieldName(j)))
	            cNew := &("M->"+(FieldName(j)))
	         Else
	            cOld := ""
	            cNew := ""
	         Endif
	         aadd(aInfo , FieldName(j) )
	         aadd(aInfo , "Conteúdo Anterior: "+cOld )
	         aadd(aInfo , "Novo Conteúdo....: "+cNew )
	      Endif
	   endif   
   Next
   MEnviaMail("901",aInfo)  // ENVIA MENSAGEM POR EMAIL
   RestArea(HTa1Area)
Return .T.
USER Function MMENS901
   Local m := 0
   Local cMens := ""
   Local aInfo := PARAMIXB
   For m:=1 to Len(aInfo[1])
      cMens += aInfo[1][m]+CHR(13)+CHR(10)
   Next
Return cMens
//*******************************************************************
