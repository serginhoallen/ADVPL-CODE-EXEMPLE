//{HT} ================================================================================
//{HT} 000005 = User Function M521DNFS
//{HT} ================================================================================
#INCLUDE 'PROTHEUS.CH'
User Function M521DNFS()
   //=====================================================//
   //NOMEAR: PE_M52~1.PRW
   //NOMEFU: M521DNFS
   //INICIO: 03/09/09
   //APL001: permitir que os numeros de uma nota sejam reaproveitados
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local _aArea := GetArea()
   u_ponto("M521DNFS")
   IF SF2->F2_SERIE='0  '// CT-e
      cLoteNfc:=DT6->DT6_LOTNFC
      // atualiza o lote
      dbselectarea("DTP")
      dbsetorder(1)
      dbseek(xfilial("DTP")+cLoteNfc)
      cViagem:=dtp->dtp_viagem
      alert("Anote os Seguintes dados : ")
      alert("Lote...: "+cLoteNfc +"  Viagem.: "+cViagem)
      alert("CT-e nº: "+sf2->f2_doc+'/'+sf2->f2_serie)
      alert("Execute o Desbloqueio de CTE após o Estorno.")
   endif
   If MsgYesno( "Deseja Reaproveitar o Número da NF "+alltrim(SF2->F2_DOC)+" Série "+alltrim(SF2->F2_SERIE)+" ?") // .and. empty(sf2->f2_chvnfe) 18/11/17 nao valida campo chvnfe para cte. machado
      DbSelectArea("SD9")
      DbSetOrder(2)
      If DbSeek(SF2->F2_FILIAL+SF2->F2_SERIE+SF2->F2_DOC)
         If Reclock("SD9",.F.)
            SD9->D9_DTUSO   := CtoD( "" )
            SD9->D9_HORA    := Pad( "", Len( SD9->D9_HORA    ) ) // space(6)
            SD9->D9_USUARIO := Pad( "", Len( SD9->D9_USUARIO ) ) // space(25)
            SD9->D9_SDOC    := ''
            SD9->D9_DOCEXCL := ''
            SD9->(MsUnlock())
         Endif
      Endif
      // limpa SX5 - obrigatorio apartir de fevereiro/2017 - machado
      DBSELECTAREA("SX5")
      DBSETORDER(1)  // FILIAL+TABELA+CHAVE
      DBSEEK(xFilial("SF2")+"01"+sf2->f2_serie)
      RECLOCK("SX5",.F.)
      SX5->X5_DESCRI :=PADL(val(sf2->f2_doc),9,"0")
      SX5->X5_DESCSPA:=PADL(val(sf2->f2_doc),9,"0")
      SX5->X5_DESCENG:=PADL(val(sf2->f2_doc),9,"0")
      MSUNLOCK()
      //
      dbselectarea("SF3")
      dbsetorder(5) // filial+serie+nfiscal+cliefor
      dbseek(sf2->f2_filial+sf2->f2_serie+sf2->f2_doc+sf2->f2_cliente)
      if found()
         reclock("SF3")
         delete
         msunlock()
         dbselectarea("SFT")
         dbsetorder(1) // filial+tipomov+serie+nfiscal+cliefor
         dbseek(sf2->f2_filial+'S'+sf2->f2_serie+sf2->f2_doc+sf2->f2_cliente)
         do while !eof() .and. ((sf2->f2_filial+'S'+sf2->f2_serie+sf2->f2_doc+sf2->f2_cliente)==(sft->ft_filial+'S'+sft->ft_serie+sft->ft_nfiscal+sft->ft_cliefor))
            reclock("SFT")
            delete
            msunlock()
            dbskip()
         enddo
      endif
   Endif
   RestArea(_aArea)
Return
