#include "protheus.ch"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'


//################################################################
User Function sincfrt
   //=====================================================//
   //NOMEAR: SINCFRT.PRW
   //NOMEFU: SINCFRT
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Private aSays     := {}
   Private aButtons  := {}
   Private cCadastro := OemToAnsi("Cronograma Fisico Total")
   Private nOpca     := 0

   SetPrvt("oDlg1","oLBox1","oBtn1")                                     
   
   AADD(aSays,OemToAnsi(' Esta rotina importa os cadastros de freteiros de SA2 para SRA.'))
   AADD(aSays,OemToAnsi(' Critério : '))
   AADD(aSays,OemToAnsi(' Fornecedores que tenham numero de INSS (A2_CODINSS) informado.'))
   AADD(aSays,OemToAnsi(' Os cadastros serao gerados com matrículas acima de 900000 simultanemente'))
   AADD(aSays,OemToAnsi(' nas filiais 01, 21 e 41.'))
   AADD(aSays,OemToAnsi(' Cadastros existentes e divergentes serão apenas notificados.'))

   AADD(aButtons, { 1,.T.,{|o| nOpca := 1,IF(gpconfOK(),FechaBatch(),nOpca:=0) }} )
   AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

   FormBatch( cCadastro, aSays, aButtons)
   aItems := {'-----'}
   nList  := 1

   oDlg1  := MSDialog():New( 088,232,698,619,"Executando....-SINCFRT",,,.F.,,,,,,.T.,,,.T. )
   oLBox1 := TListBox():New(004,004,{|u|if(Pcount()>0,nList:=u,nList)},aItems,184,268,,oDlg1,,,,.T.)
   oBtn1  := TButton():New( 276,060,"Processa",oDlg1,{||Processa({|lEnd| sincfrtp()},"Sincronizando Cadastros...")},037,012,,,,.T.,,"",,,,.F. )

   oDlg1:Activate(,,,.T.)
Return
Static Function sincfrtp
   //=====================================================//
   //NOMEAR: SINCFRT.PRW
   //NOMEFU: SINCFRTP
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   // seleciona fornecedores com CodINSS
   cQuery1 := "SELECT A2_COD"
   cQuery1 += " FROM SA2010 A2 WHERE A2_CODINSS<>'' AND D_E_L_E_T_=' '"
   cQuery1 += " ORDER BY A2_COD"
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery1),"TW1",.T.,.T.)
   ProcRegua(RecCount())
   // verifica proximo numero de matricula livre (semente)
   cMaxMat:="900000"
   dbselectarea("SRA")
   dbsetorder(1)
   dbseek("21"+cMaxMat)
   do while sra->ra_filial=="21" .and. !eof()
      cMaxMat:=sra->ra_mat
      dbskip()
   enddo
   nRa_Mat:=val(cMaxMat)+1

   // inicia sincronizacao
   dbselectarea("TW1")
   dbgotop()
   aFiliais:={"01","21","41"}

   do while !eof()

      IncProc()

      // posiciona no cadastro de fornecedores
      dbselectarea("SA2")
      dbsetorder(1)
      dbseek(xFilial("SA2")+TW1->a2_cod)

      if empty(SA2->a2_numra)
         // inclui
         // verifica se semente livre em todas as filiai, se nao, procura uma matricula livre
         do while .t.
            lMatLiv:=.t.
            cMatric:=padl(nRa_Mat,6,"0")
            for nf:=1 to 3
               cFilial:=aFiliais[nf]
               dbselectarea("SRA")
               dbseek(cFilial+cMatric)
               if found()
                  lMatLiv:=.f.
                  exit
               endif
            next
            if lMatLiv
               exit
            endif
            nRa_Mat:=nRa_Mat+1
         enddo

         // grava em SRA
         dbselectarea("SRA")
         for nf:=1 to 3
            cFilial:=aFiliais[nf]
            reclock("SRA", .t.)
            sra->ra_filial :=cFilial
            sra->ra_mat  	:=cMatric
            sra->ra_nome 	:=SA2->a2_nome
            sra->ra_cc  	:="1101601"
            sra->ra_cic  	:=SA2->a2_cgc
            sra->ra_pis  	:=SA2->a2_codinss
            sra->ra_enderec:=SA2->a2_end
            sra->ra_bairro :=SA2->a2_bairro
            sra->ra_municip:=SA2->a2_mun
            sra->ra_estado :=SA2->a2_est
            sra->ra_cep  	:=SA2->a2_cep
            sra->ra_admissa:=dDatabase
            sra->ra_codfunc:="00057"
            sra->ra_cbo  	:="98560"
            sra->ra_sindica:="00"
            sra->ra_percadt:=0
            sra->ra_catfunc:="A"
            sra->ra_tipopgt:="M"
            sra->ra_categ 	:="15"
            sra->ra_ocorren:="05"
            sra->ra_codret :="0588"
            sra->ra_fornece:=SA2->a2_cod
            sra->ra_fwidm 	:="    3"
            msunlock()
         next

         // atualiza SA2
         dbselectarea("SA2")
         dbsetorder(1)
         dbseek(xFilial("SA2")+tw1->a2_cod)
         reclock("SA2",.f.)
         sa2->a2_numra:=cMatric
         msunlock()
         oLBox1:Insert("   Incluido / Matr.: "+cMatric)
      else
         // verifica sincronicidade de dados

         dbselectarea("SRA")
         dbsetorder(1)

         lAvisar:=.f.

         for nf:=1 to 3
            cFilial:=aFiliais[nf]
            dbseek(cFilial+SA2->a2_numra)
            cErros:=""
            if found()
               // ja existe, verifica campos
               if sra->ra_nome <>left(SA2->a2_nome,30)
                  cErros+="/nome"
               endif
               if sra->ra_cic  <>left(SA2->a2_cgc,11)
                  cErros+="/cpf "
               endif
               if sra->ra_pis  <>SA2->a2_codinss
                  cErros+="/pis "
               endif
               if sra->ra_enderec<>left(SA2->a2_end,30)
                  cErros+="/ende"
               endif
               if sra->ra_bairro <>left(SA2->a2_bairro,15)
                  cErros+="/bair"
               endif
               if sra->ra_municip<>left(SA2->a2_mun,20)
                  cErros+="/muni"
               endif
               if sra->ra_estado <>SA2->a2_est
                  cErros+="/esta"
               endif
               if sra->ra_cep  <>SA2->a2_cep
                  cErros+="/cep "
               endif
               if !empty(cErros)
                  oLBox1:Insert("   "+cErros+" em "+cFilial)
                  lAvisar:=.t.
               endif
            else
               oLBox1:Insert("   NAO LOCALIZADO EM "+cFilial)
               lAvisar:=.t.
            endif
         next

         if lAvisar
            oLBox1:Insert("   Matr.: "+SA2->A2_NUMRA)
         endif

      endif

      oLBox1:Insert(SA2->a2_cod+" "+sa2->a2_nome)

      dbselectarea("TW1")
      dbskip()
   enddo
   dbselectarea("TW1")
   dbclosearea()
return

user function helc010()
   //=====================================================//
   //NOMEAR: SINCFRT.PRW
   //NOMEFU: HELC010()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   // CHAMADO DE MENU PRINCIPAL
   local dmesfol     
   
   dmesfol := getmv ("MV_FOLMES")
   alert ("Mês Corrente da Folha: "+dmesfol)
return()


user function rhseg(dNasc)
   //=====================================================//
   //NOMEAR: DIVERSOS.PRW
   //NOMEFU: RHSEG(DNASC)
   //INICIO: 00/00/00
   //APL001: retorna valor de seguro para faixa de idade dos funcionarios.
   //CHM001: utilizado no IdadeFuncionarios.rpm
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   
   idade:=year(dDatabase)-year(dNasc)
   if     idade>=59;vret:=225.99
   elseif idade>=54;vret:=130.98
   elseif idade>=49;vret:=106.05
   elseif idade>=44;vret:= 92.30
   elseif idade>=39;vret:= 75.08
   elseif idade>=34;vret:= 71.72
   elseif idade>=29;vret:= 68.55
   elseif idade>=24;vret:= 53.10
   elseif idade>=19;vret:= 38.20
   elseif idade>=00;vret:= 37.67
   endif
return vret


