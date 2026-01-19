//{HT} ================================================================================
//{HT} 000006 = User Function F402SRA()
//{HT} 000052 = user function sra_sa2
//{HT} ================================================================================
#include "PROTHEUS.CH"
User Function F402SRA()
   //=====================================================//
   //NOMEAR: PE_F40~1.PRW
   //NOMEFU: F402SRA()
   //INICIO: 17/06/10
   //APL001: ponto de entrada para inclusão de informações no cadastro de funcionários, da rotina "Gerar dados da Sefip" do Financeiro para Folha
   //CHM001: Esse ponto de entrada está sendo executado no momento do cadastramento de autônomo e é gerado pela integração com o SIGAFIN.
   //        Ele é executado antes do MSUnLOCK, o que possibilita a inclusão de adicionais ao cadastro.
   //        No padrão, nesse momento são cadastrados: RA_FILIAL, RA_MAT, RA_CIC, RA_NOME, RA_TIPOPGT
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   u_ponto("F402SRA")
   If !Paramixb[1]       // .F. FOI INCLUID NOVO CADASTRO NO SRA //  .T. NÃO FOI INCLUIDO
      // 01/07/16 - POSICIONA NO CADASTRO DE FORNECEDORES
      DBSELECTAREA("SA2")
      DBSETORDER(3)  // FILIAL+CNPJ
      DBSEEK("  "+SRA->RA_CIC)
      IF SRA->RA_CIC==LEFT(SA2->A2_CGC,11)
         reclock("SRA",.f.)
         SRA->RA_PIS   := SA2->A2_CODINSS
         SRA->RA_NUMINSC:= SA2->A2_CODINSS
         SRA->RA_CODFUNC:= "00057"
         SRA->RA_CATEG  := "15"
         SRA->RA_OCORREN:= "05"
         // campos a partir de 15/05/2012
         SRA->RA_CEP  :=SA2->A2_CEP
         SRA->RA_TIPOPGT:='S'
         SRA->RA_SINDICA:='00'
         SRA->RA_HOPARC :='2'
         SRA->RA_COMPSAB:='2'
         SRA->RA_RG  :=SA2->A2_PFISICA
         SRA->RA_CODRET :=if(sa2->a2_tipo='F','0588','0588A')
         SRA->RA_FORNECE:=SA2->A2_COD
         SRA->RA_DEPIR :=PADL(SA2->A2_NUMDEP,2,'0')
         if empty(SRA->RA_NASC)
            SRA->RA_NASC :=SA2->A2_DTNASC    // 12/07/16 P/E-SOCIAL
         endif
         MSUNLOCK()
      ELSE
         ALERT("MATRICULA :"+SRA->RA_MAT+ " FICOU SEM PIS")
      ENDIF
   ENDIF
return .t.
user function sra_sa2
   // SINCRONIZA SRA E SA2
   // MACHADO 15/05/12
   // CHAMADO DE FORMULAS
   DBSELECTAREA("SRA")
   DBSETORDER(1)
   dbgotop()
   do while !eof()
      if sra->ra_mat<'900000'
         dbskip()
         loop
      endif
      dbselectarea("SA2")
      dbsetorder(3) // filial+cgc
      dbseek("  "+sra->ra_cic)
      if found()
         dbselectarea("SRA")
         reclock("SRA",.f.)
         SRA->RA_PIS   := SA2->A2_CODINSS
         SRA->RA_NUMINSC:= SA2->A2_CODINSS
         SRA->RA_CODFUNC:= "00057"
         SRA->RA_CATEG  := "15"
         SRA->RA_OCORREN:= "05"
         // campos a partir de 15/05/2012
         SRA->RA_CEP  :=SA2->A2_CEP
         SRA->RA_TIPOPGT:='S'
         SRA->RA_SINDICA:='00'
         SRA->RA_HOPARC :='2'
         SRA->RA_COMPSAB:='2'
         SRA->RA_RG  :=SA2->A2_PFISICA
         SRA->RA_CODRET :=if(sa2->a2_tipo='F','0588','0588A')
         SRA->RA_FORNECE:=SA2->A2_COD
         SRA->RA_DEPIR :=PADL(SA2->A2_NUMDEP,2,'0')
         MSUNLOCK()
      else
         dbselectarea("SRA")
      endif
      dbskip()
   enddo
   alert("FEITO")
return .t.
