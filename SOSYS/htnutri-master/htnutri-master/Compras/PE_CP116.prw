//{HT} ================================================================================
//{HT} 000008 = User Function MT116AGR()
//{HT} 000128 = User Function MT116OK
//{HT} 000149 = User Function MT116TOK
//{HT} ================================================================================
#INCLUDE "Protheus.ch"
#include "tbiconn.ch"
User Function MT116AGR()
   //=====================================================//
   //NOMEAR: PE_MT116AGR.PRW
   //NOMEFU: MT116AGR
   //INICIO: 29/04/10
   //APL001:
   //CHM001: após a gravação do recibo de frete, fora da transação. (O se2 fica posicionado na nota de frete.)
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   u_ponto("MT116AGR")
   IF Inclui
      //======================================================================
      wponteiro:=se2->e2_filial+se2->e2_prefixo+se2->e2_num+se2->e2_parcela+se2->e2_tipo+se2->e2_fornece
      dbselectarea("SE2")
      RECLOCK("SE2",.F.)
      SE2->E2_DATAINC:=DATE()  // utilizado para relatorio por data de digitação ( 25/09/12 )
      // ver tambem Mt100agr, mt116agr, F050INC, FA290 - machado
      MSUNLOCK()
      //======================================================================
      DBClearFilter()
      dbselectarea("SF1")
      //set filter to
      //dbgotop()
      DBClearFilter()
      dbsetorder(1)  // filial+doc+serie+fornece
      dbgotop()
      dbseek(SE2->E2_FILIAL+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE)
      // verifica e popula campos de Origem e destino do serviço para CTE - elton/machado 07/03/18
	   if sf1->f1_especie=="CTE  " .and. (empty(sf1->f1_mudestr) .or. empty(sf1->f1_muoritr))
		   ponteiro:=sf1->f1_filial+sf1->f1_doc+sf1->f1_serie+sf1->f1_fornece
		   reclock("SF1",.f.)
		   if empty(sf1->f1_tpfrete)
		      sf1->f1_tpfrete:='F'
		   endif
		   if empty(sf1->f1_tpcte)
		   	sf1->f1_tpcte:='N'
		   endif
		   if empty(sf1->f1_modal)
		      sf1->f1_modal:='01'
		   endif
		   msunlock()   	   
		 	dbselectarea("SA1")
			dbsetorder(1)      
		   dbselectarea("SF8")
		   dbsetorder(1)  // filial+nfdifre+sedifre+fornece
			dbselectarea("SA2")
			dbsetorder(1)
		   dbselectarea("SD1")
	   	dbseek(ponteiro)
		   if !empty(sd1->d1_nforigi)
			   // cte sobre venda
			   vnf:=sd1->d1_nforigi
		   	vse:=sd1->d1_serinfv
			   dbselectarea("SF2")
			   dbseek(sf1->f1_filial+vnf+vse)
		   	vcl:=sf2->f2_cliente
		   	dbselectarea("SA1")
		   	dbseek("  "+vcl)
		   	dbselectarea("SF1")
		   	reclock("SF1",.f.)
		   	sf1->f1_mudestr:=sa1->a1_cod_mun
		   	sf1->f1_ufdestr:=sa1->a1_est
		   	sf1->f1_muoritr:='03509'
		   	sf1->f1_uforitr:='RS'
		   	msunlock()
		   else	
			   // cte sobre compra    
			   dbselectarea("SF8")
		   	dbseek(sd1->d1_filial+sd1->d1_doc+sd1->d1_serie)
		   	dbselectarea("SA2")
		   	dbseek("  "+sf8->f8_fornece)
		   	dbselectarea("SF1")
		   	dbseek(ponteiro)
		   	reclock("SF1",.f.)
	   		sf1->f1_mudestr:='03509'
		   	sf1->f1_ufdestr:='RS'
		   	sf1->f1_muoritr:=sa2->a2_cod_mun
		   	sf1->f1_uforitr:=sa2->a2_est
		   	msunlock()
		   endif                 
		   alert("Origem e Destino do Transporte Ajustados !(MT116AGR)")
		   dbselectarea("SF1")
	   endif
	   dbgotop()
      dbseek(SE2->E2_FILIAL+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE)
      IF found()
         // ajusta valores do sf1 para igualar ao do se2.
         // troca para SPED se formulario=S ( pois é nota de complemento )
         reclock("SF1",.f.)
         SF1->F1_VALSEST:=SE2->E2_SEST
         SF1->F1_IRRF   :=SE2->E2_IRRF
         SF1->F1_INSS   :=SE2->E2_INSS
         if SF1->F1_ESPECIE='CTR  ' .AND. SF1->F1_FORMUL='S'
            SF1->F1_ESPECIE:='SPED'
         ENDIF
         msunlock()
         dbselectarea("SD1")
         dbsetorder(1)// filial+doc+serie+fornece
         dbseek(sf1->f1_filial+sf1->f1_doc+sf1->f1_serie+sf1->f1_fornece)
         CTES:=SD1->D1_TES         //
         DBSELECTAREA('SF4')       //ESTAS LINHAS POUPAM PROCESSAMENTO
         DBSETORDER(1)           //PORQUE GERALMENTE FAZEM APENAS UMA BUSCA
         DBSEEK(XfILIAL('SF4')+CTES)   //PARA VARIOS ITENS
         CCF:=SF4->F4_CF               //
         CORRIGIRCF:=.F.
         DBSELECTAREA('SD1')
         do while !eof() .and. (sf1->f1_doc+sf1->f1_serie+sf1->f1_fornece)==(sd1->d1_doc+sd1->d1_serie+sd1->d1_fornece)
            if sd1->d1_cf='1352' .and. SD1->D1_SERIE=='5  '
               CORRIGIRCF:=.T.
               if ctes<>sd1->d1_tes
                  // bom, se for diferente tem que fazer a busca e novo
                  CTES:=SD1->D1_TES
                  DBSELECTAREA('SF4')
                  DBSETORDER(1)
                  DBSEEK(XfILIAL('SF4')+CTES)
                  CCF:=SF4->F4_CF
                  DBSELECTAREA('SD1')
               endif
               reclock("SD1",.f.)
               SD1->D1_CF:=CCF
               MSUNLOCK()
            ENDIF
            DBSKIP()
         enddo
         IF CORRIGIRCF
            // OBTEM AS NOTAS COMPLEMENTADAS
            cQuery:="SELECT F8_NFORIG FROM SF8010 WHERE D_E_L_E_T_=' '
            cQuery+=" AND F8_SEDIFRE='"+SF1->F1_SERIE+"' AND F8_NFDIFRE='"+SF1->F1_DOC+"'"
            cQuery+=" AND F8_FILIAL='"+SF1->F1_FILIAL+"'"
            cQuery:= ChangeQuery( cQuery )
            dbUseArea(.t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TW9', .t., .t. )
            dbgotop()
            relnfs:=""
            do while !eof()
               relnfs:=relnfs+alltrim(str(val(tw9->f8_nforig),9,0))+"/"
               dbskip()
            enddo
            dbclosearea()
            if len(relnfs)>16
               // nao vai caber
               relnfs:=""
            endif
            // corrige o livro fiscal
            dbselectarea("sf3")
            dbsetorder(5) // filial+SERIE+NFISCAL+CLIEFOR
            dbseek(sf1->f1_filial+sf1->f1_serie+sf1->f1_doc+sf1->f1_fornece)
            if found()
               reclock("SF3",.f.)
               SF3->F3_CFO  :=CCF
               sf3->f3_observ :=IF(SF1->F1_CONTSOC>0,"CONT.SEG.SOCIAL: "+ALLTRIM(TRANSFORM(SF1->F1_CONTSOC,"@E 9999.99")),"")+;
               if(empty(relnfs)," CMPL.VLR.NF DIVS"," NF:"+relnfs)
               SF3->F3_ESPECIE:="SPED"
               msunlock()
            endif
            // corrige os itens do livro fiscal (que vao para o sped fiscal)
            dbselectarea("SFT")
            dbsetorder(1) // filial+TIPOMOV+SERIE+NFISCAL+CLIEFOR
            dbseek(sf1->f1_filial+"E"+sf1->f1_serie+sf1->f1_doc+sf1->f1_fornece)
            DO WHILE !EOF() .AND. sf1->f1_filial+"E"+sf1->f1_serie+sf1->f1_doc+sf1->f1_fornece==SFT->FT_FILIAL+"E"+SFT->FT_SERIE+SFT->FT_NFISCAL+SFT->FT_CLIEFOR
               reclock("SFT",.f.)
               SFT->FT_CFOP :=CCF
               sfT->FT_TIPO   :=" "
               SFT->FT_ESPECIE:="SPED"
               msunlock()
               DBSKIP()
            ENDDO
         ENDIF
      else
         ALERT("Opa !, o Ponteiro saiu do lugar DE NOVO. avise o MACHADO !")
      endif
      cNumContra:="" // para evitar erro na compensação (HT100COMP)
      U_HT100COMP()  // rotina de compensação automática.
   endif
Return
//***********************************************************************//
User Function MT116OK
   //=====================================================//
   //NOMEAR: PE721B~1.PRW
   //NOMEFU: MT116OK
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   //Este Ponto de Entrada tem por objetivo confirmar a exclusão da Nota de Conhecimento do Frete ou não.
   //Machado - 30/03/2010
   Local lExclusao := PARAMIXB[1]
   u_ponto("MT116OK")
   IF lExclusao
      RETURN .T.
   ENDIF
Return .T.
//***************************************************************************
User Function MT116TOK
   //=====================================================//
   //NOMEAR: PE721B~1.PRW
   //NOMEFU: MT116TOK
   //INICIO: 29/04/10
   //APL001: ponto de entrada executado no botão OK da rotina de conhecimento de frete - valida dados e permite ou não a gravação.
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   u_ponto("MT116TOK")
   if SA2->A2_TIPO=="F" .AND. SED->ED_CALCSES<>"S" .and. alltrim(m->cespecie)=="RF"
      alert("RF para Pessoa Fisica Deve Reter SEST, Ajuste a Natureza !")
      return .F.
   endif
   IF EMPTY(CESPECIE)
      alert("Informe a Especie do Documento !")
      return .F.
   endif
   if alltrim(m->CESPECIE)=="CTE" .and. empty(aNfeDanfe[18])  // tipo de CTE obrigado a partir de 30/08/13 - machado/gilberto
      ALERT("Informe o tipo de CTE !")
      return .f.
   endif
   cnatureza:=mafisret(,"NF_NATUREZA")
   IF !EMPTY(CNATUREZA)
      if SED->ED_CALCSES=='S' .OR. SED->ED_CALCINS=='S'
         IF EMPTY(SA2->A2_CODINSS) .AND. SA2->A2_TIPO=='F'
            alert("FORNECEDOR SEM CODIGO DE INSS!")
            return .f.
         ENDIF
      endif
   ENDIF
return .t.
//***************************************************************************
