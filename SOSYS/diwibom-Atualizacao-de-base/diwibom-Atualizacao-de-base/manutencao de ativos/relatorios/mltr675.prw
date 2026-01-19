#include "mntr675.ch"
#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ MNTR675  ³ Autor ³ NG Informatica        ³ Data ³   /06/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ordem de Servico de Manutencao  (REFEITO 07/08/02 - Inicio)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
User Function MLTR675()

Local lVPERG  := Nil 
Local cString := "STJ"
Local cdesc1  := "Emissao de Ordem de Servico de Manutencao. O Usuario pode selecionar"
Local cdesc2  := "quais os campos que deverao ser mostrados na O.S., bem como informar"
Local cdesc3  := "parametros de selecao para a impressao."
Local wnrel   := "MLTR675"
Local lPERGUN := If(lVPERG = Nil,.t.,.f.)

Private aReturn  := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
Private nLastKey := 0
Private cPerg    := Padr("MNT675",Len(SX1->X1_GRUPO))
Private Titulo   := "Ordem De Servico De Manutencao"
Private Tamanho  := "P"
  
  /*
  ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Variaveis utilizadas para parametros                         ³
  ³ mv_par01     // Numero do Plano de Manutencao                ³
  ³ mv_par02     // Lista Descricao do Bem   S/N                 ³
  ³ mv_par03     // Lista Detalhes do Bem    S/N                 ³
  ³ mv_par04     // Lista Descricao Manut.   S/N                 ³
  ³ mv_par05     // Lista Descricao Etapas   S/N                 ³
  ³ mv_par06     // De  Centro de Custo                          ³
  ³ mv_par07     // Ate Centro de Custo                          ³
  ³ mv_par08     // De  Centro de Trabalho                       ³
  ³ mv_par09     // Ate Centro de Trabalho                       ³
  ³ mv_par10     // De  Area de Manutencao                       ³
  ³ mv_par11     // Ate Area de Manutencao                       ³
  ³ mv_par12     // De  Ordem de Servico                         ³
  ³ mv_par13     // Ate Ordem de Servico                         ³
  ³ mv_par14     // De  Data de Manutencao                       ³
  ³ mv_par15     // Ate Data de manutencao                       ³
  ³ mv_par16     // Classificacao (Ordem/Plano, Plano/Ordem,     ³
  ³                                Servico/Bem, Centro Custos,   ³
  ³                                Data da O.S,                  ³
  ³ mv_par17     // Lista descr. da O.S  (Nao, Sim)              ³
  ³ mv_par18     // Lista pecas de reposicao(Nao,Sim)            ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  */
/*DbSelectArea("SX1")
DbSetOrder(1)
If !Dbseek("MNT675"+"19")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MNT675"
   SX1->X1_ORDEM   := "19"
   SX1->X1_PERGUNT := "Lista Pecas Reposicao?"
   SX1->X1_VARIAVL := "mv_chj"
   SX1->X1_TIPO    := "N"
   SX1->X1_TAMANHO := 01
   SX1->X1_GSC     := "C"
   SX1->X1_VALID   := "naovazio()"
   SX1->X1_DEF01   := "Nao"
   SX1->X1_DEF02   := "Sim"
   SX1->X1_VAR01   := "mv_par19"
   MsUnLock("SX1")
Endif*/
 
Pergunte(cPerg,.F.)

If lPERGUN
   wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.,"")
Else
   wnrel:=SetPrint(cString,wnrel,,titulo,cDesc1,cDesc2,cDesc3,.F.,"")
Endif
If nLastKey = 27
   Set Filter To
   DbSelectArea("STI")
   Return
EndIf

SetDefault(aReturn,cString) 

RptStatus({|lEnd| R675Imp(@lEnd,wnRel,titulo,tamanho)},titulo)

DbSelectArea("STI")

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ R675Imp  ³ Autor ³ Waldemiro L. Lustosa  ³ Data ³ 13.11.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada do Relat¢rio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTR675                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R675Imp(lEnd,wnRel,titulo,tamanho)
Local cRodaTxt  := ""
Local nCntImpr  := 0,xk,xz,ncontador
Local cCONDICAO := 'stj->tj_situaca == "L" .And. stj->tj_termino == "N" .And. ';
                  +'stj->tj_ccusto >= MV_PAR07 .And. stj->tj_ccusto <= MV_PAR08 .And. ';
                  +'stj->tj_centrab >= MV_PAR09 .And. stj->tj_centrab <= MV_PAR10 .And. '; 
                  +'stj->tj_codarea >= MV_PAR11 .And. stj->tj_codarea <= MV_PAR12 .And.';
                  +'stj->tj_ordem >= MV_PAR13 .And. stj->tj_ordem <= MV_PAR14 .And. ';
                  +'stj->tj_dtmpini >= MV_PAR15 .And. stj->tj_dtmpini <= MV_PAR16 .And. ';
                  +'stj->tj_tipoos = "B" '

Private li := 80 ,m_pag := 1
Private nomeprog := "MLTR675"
Private ntipo    := IIF(aReturn[4]==1,15,18)
Private nINDSTQ := 1 

If FindFunction("NGSEQETA")
   nINDSTQ := NGSEQETA("STH",nINDSTQ)
EndIf 

lSEQETA := .F. 
DbSelectArea("STQ")
If FieldPos("TQ_SEQETA") > 0
   lSEQETA := .T.
EndIf 

Store " " To Cabec1,Cabec2

mm := strzero(month(ddatabase),2)
If mm=="01"
	mes:="Janeiro  "
Elseif  mm=="02"
	mes:="Fevereiro"
Elseif  mm=="03"
	mes:="Marco    "
Elseif  mm=="04"
	mes:="Abril    "
Elseif  mm=="05"
	mes:="Maio     "
Elseif  mm=="06"
	mes:="Junho    "
Elseif  mm=="07"
	mes:="Julho    "
Elseif  mm=="08"
	mes:="Agosto   "
Elseif  mm=="09"
	mes:="Setembro "
Elseif  mm=="10"
	mes:="Outubro  "
Elseif  mm=="11"
	mes:="Novembro "
Elseif  mm=="12"
	mes:="Dezembro "
Else
	mes:="?????????"
EndIf

DbSelectArea("STI")
DbSetOrder(01)
DbSeek(xFilial('STI')+MV_PAR01)

DbSelectArea("STJ")
DbSetOrder(03)
DbSeek(xFilial('STJ')+MV_PAR01+MV_PAR13)//20170529

SetRegua(LastRec())

While !Eof() .And. STJ->TJ_FILIAL == xFilial('STJ') .And.;
   STJ->TJ_PLANO = MV_PAR01

   IncRegua()
   If &(cCONDICAO) 

      dbselectarea("SA1")
      dbsetorder(1)
      dbseek(xFilial("SA1")+stj->tj_cliente+stj->tj_loja)       
      //
      SomaLinha()
      @ li, 000 psay "|------------------------------Dados do Cliente--------------------------------|"
      SomaLinha()
      @ li, 000 psay "| Data emissao.: "+StrZero(day(ddatabase),2)+" de "+mes+" de "+strzero(year(ddatabase),4)+"." + SPACE(05) + "Hora: "+time()
      @ li, 079 psay "|"
      SomaLinha()
      @ li, 000 psay "| Estabelecim..: "+STJ->TJ_CLIENTE+"/"+STJ->TJ_LOJA+"-"+SA1->A1_NOME 
      @ li, 079 psay "|"
      SomaLinha()
      @ li, 000 psay "| Nome fantasia: "+SA1->A1_NREDUZ 
      @ li, 079 psay "|"
      SomaLinha()
      @ li, 000 psay "| Endereco.....: "+SA1->A1_END
      @ li, 079 psay "|"
      SomaLinha()
      @ li, 000 psay "| Bairro.......: "+SA1->A1_BAIRRO
      @ li, 079 psay "|"
      SomaLinha()
      @ li, 000 psay "| Cidade/UF ...: "+Alltrim(SA1->A1_MUN)+"/"+SA1->A1_EST
      @ li, 079 psay "|"
      SomaLinha()
      @ li, 000 psay "| C g c M F ...: "+SA1->A1_CGC
      @ li, 079 psay "|"
      SomaLinha()
      @ li, 000 psay "| I C M  ......: " + SA1->A1_INSCR 
      @ li, 079 psay "|"
      SomaLinha()
      @ li, 000 psay "| Telefone ....: " + SA1->A1_TEL
      @ li, 079 psay "|"
      SomaLinha()
      @ li, 000 psay "| Maq.Af.  ....: " + fBuscaCpo("ST9",1,xFilial("ST9")+STJ->TJ_CODBEM,"T9_CODIMOB")
      @ li, 079 psay "|"
      SomaLinha()
      @ li, 000 psay "| Gabinete ....: " + fBuscaCpo("ST9",1,xFilial("ST9")+STJ->TJ_CODBEM,"T9_CODBEM")
      @ li, 079 psay "|"
      SomaLinha()
      @ li, 000 psay "| Modelo ......: " //+ //fBuscaCpo("ST9",1,xFilial("ST9")+STJ->TJ_CODBEM, "T9_DESMOD")
      @ li, 079 psay "|"
      SomaLinha()
      @ li, 000 psay "| Canal Distrib: "+ALLTRIM(fBuscaCpo("SX5",1,xFilial("SX5")+"ZE"+sa1->a1_codcan,"X5_DESCRI"))
      @ li, 079 psay "|"
      SomaLinha()
      
      //
      DbSelectArea("STF")
      DbSetOrder(01)
      DbSeek(xFilial('STF')+STJ->TJ_CODBEM+STJ->TJ_SERVICO+STR(STJ->TJ_SEQUENC,3))
      Somalinha()
      @ Li,000 Psay "|------------------------------------Bem---------------------------------------|"
      Somalinha()
      @ Li,000 Psay "|Ident....:"
      @ Li,012 Psay STJ->TJ_CODBEM
      @ Li,029 Psay NGSEEK('ST9',STJ->TJ_CODBEM,1,'ST9->T9_NOME') Picture "@!S(39)"
      @ Li,069 Psay "Prior:"
      @ Li,076 Psay NGSEEK('ST9',STJ->TJ_CODBEM,1,'ST9->T9_PRIORID')
      @ Li,079 Psay "|"
      
      // Verifica se o Bem tem Bem Pai
      DbSelectArea("STC")
      DbSetOrder(03)
      cChave := STJ->TJ_CODBEM
      While .T.
         DbSeek(xFilial('STC')+cChave)
         If found()
            cChave := STC->TC_CODBEM
            Dbskip()
            Loop
         EndIf
         Exit
      End

      nAtual  := ST9->(Recno())

      If STJ->TJ_CODBEM != cChave
         SomaLinha()
         @ Li,000 Psay "|Pai......:"
         @ Li,012 Psay cChave
         @ Li,029 Psay NGSEEK('ST9',cChave,1,'ST9->T9_NOME') Picture "@!S(39)"
         @ Li,079 Psay "|"
      EndIf

      DbGoTo(nAtual)

      // Linha do Centro de Custo
      SomaLinha()
      @ Li,000 Psay "|C.Custo..:"
      @ Li,012 Psay STJ->TJ_CCUSTO
      @ Li,033 Psay NGSEEK('SI3',STJ->TJ_CCUSTO,1,'SI3->I3_DESC')
      @ Li,079 Psay "|"
      
      // Linha do Centro de Trabalho
      SomaLinha()
      @ Li,000 Psay "|C.Trab...:"
      @ Li,012 Psay STJ->TJ_CENTRAB
      @ Li,022 Psay NGSEEK('SHB',STJ->TJ_CENTRAB,1,'SHB->HB_NOME')
      @ Li,079 Psay "|"
     
      // Impressao da Linha de Detalhes
      If mv_par03 = 1
         lPrimeiro := .F.
         DbSelectArea("STB")
         DbSetOrder(01)
         DbSeek(xFilial('STB')+ST9->T9_CODBEM)
         While !EOF() .AND. STB->TB_CODBEM = ST9->T9_CODBEM  .And.;
            STB->TB_FILIAL == xFilial('STB')
              
            SomaLinha()
            @ Li,000 Psay "|"
            If !lPrimeiro
               @ Li,001 Psay "Detalhes.:"
            Endif
            lPrimeiro = .T.
            @ Li,012 Psay Substr(NGSEEK('TPR',STB->TB_CARACTE,1,'TPR->TPR_NOME'),1,25)
            @ Li,043 Psay STB->TB_DETALHE
            @ Li,061 Psay STB->TB_UNIDADE
            @ Li,079 Psay "|"
            DbSelectArea("STB")
            DbSkip()
         End
      EndIf

      // Impressao da Linha de Descricao
      If mv_par02 = 1
         NGMEMOR675(STR0014,ST9->T9_DESCRIC,12,56,.T.)
      EndIf
      
      SomaLinha()
      @ Li,000 Psay "|---------------------------------Manutencao-----------------------------------|"
      
     // Linha do Servico
      SomaLinha()
      @ Li,000 Psay "|Servico..:"
      @ Li,012 Psay STJ->TJ_SERVICO
      @ Li,020 Psay NGSEEK('ST4',STJ->TJ_SERVICO,1,'Substr(ST4->T4_NOME,1,35)')
      @ Li,059 Psay "Man.Ant.:"
      @ Li,069 Psay STJ->TJ_DTULTMA Picture '99/99/9999'
      @ Li,079 Psay "|"
 
      SomaLinha()
      @ Li,000 Psay "|Sequencia:"
      @ Li,012 Psay STJ->TJ_SEQUENC  Picture "@E 999"
      @ Li,018 Psay "Nome Manut..:"
      @ Li,032 Psay STF->TF_NOMEMAN
      @ Li,079 Psay "|"

      // Linha da Area de Manutencao
      SomaLinha()
      @ Li,000 Psay "|Area.....:"
      @ Li,012 Psay STJ->TJ_CODAREA
      @ Li,020 Psay NGSEEK('STD',STJ->TJ_CODAREA,1,'STD->TD_NOME')
      If STF->TF_TIPACOM = "C" .OR. STF->TF_TIPACOM = "A" .OR. STF->TF_TIPACOM = "F"
         @ Li,061 Psay "Contador:"
         @ Li,071 Psay STF->TF_CONMANU Picture "@E 999999"
      EndIf
      @ Li,079 Psay "|"

      // Linha de Tipo de Manutencao
      SomaLinha()
      @ Li,000 Psay "|Tipo.....:"
      @ Li,012 Psay STJ->TJ_TIPO
      @ Li,020 Psay NGSEEK('STE',STJ->TJ_TIPO,1,'STE->TE_NOME')
      @ Li,079 Psay "|"
      
      // linha de informacao das paradas necessarias
      SomaLinha()
      @ Li,000 Psay "|Parada...: Antes:"
      @ Li,019 Psay STF->TF_TEPAANT Picture "@E 999"
      @ Li,023 Psay STF->TF_UNPAANT
      @ Li,025 Psay STJ->TJ_DTPPINI
      @ Li,036 Psay STJ->TJ_HOPPINI
      @ Li,046 Psay "Depois:"
      @ Li,054 Psay STF->TF_TEPADEP Picture "@E 999"
      @ Li,058 Psay STF->TF_UNPADEP
      @ Li,060 Psay STJ->TJ_DTPPFIM
      @ Li,071 Psay STJ->TJ_HOPPFIM
      @ Li,079 Psay "|"
      
      // Linha da descricao da manutencao
      If mv_par04 == 1
         NGMEMOR675(STR0014,STF->TF_DESCRIC,12,56,.T.)
      EndIf

      aARETAPAS := {}
      DbSelectArea("STQ")
      DbSetOrder(01)
      DbSeek(XFILIAL('STQ')+STJ->TJ_ORDEM+STJ->TJ_PLANO)
      While !Eof() .And. STQ->TQ_ORDEM == STJ->TJ_ORDEM .And.;
         STQ->TQ_PLANO == STJ->TJ_PLANO
         
         If lSEQETA 
            Aadd(aARETAPAS,{stq->tq_tarefa,stq->tq_etapa,stq->tq_seqeta})                                        
         Else
            Aadd(aARETAPAS,{stq->tq_tarefa,stq->tq_etapa})
         EndIf     
         DbSkip()
      End

      aARTAREFAS := {}
      DbSelectArea("STL")
      DbSetOrder(03)
      DbSeek(XFILIAL('STL')+STJ->TJ_ORDEM+STJ->TJ_PLANO+STR(0,2))
      While !Eof() .And. STL->TL_FILIAL == STJ->TJ_FILIAL .And.;
         STJ->TJ_ORDEM == STL->TL_ORDEM .And. STJ->TJ_PLANO == STL->TL_PLANO;
         .And. STL->TL_SEQUENC == 0
         nPOS := Ascan(aARTAREFAS,{|x| x[1] == stl->tl_tarefa})
         If nPOS = 0
            Aadd(aARTAREFAS,{stl->tl_tarefa,stl->tl_dtinici,stl->tl_hoinici,;
                             stl->tl_dtfim,stl->tl_hofim})
         Else
            If stl->tl_dtinici < aARTAREFAS[nPOS][2]
               aARTAREFAS[nPOS][2] := stl->tl_dtinici
               aARTAREFAS[nPOS][3] := stl->tl_hoinici
            ElseIf stl->tl_dtinici == aARTAREFAS[nPOS][2] .And. stl->tl_hoinici < aARTAREFAS[nPOS][3]
               aARTAREFAS[nPOS][3] := stl->tl_hoinici
            EndIf

            If STL->TL_DTFIM > aARTAREFAS[nPOS][4]
               aARTAREFAS[nPOS][4] := stl->tl_dtfim
               aARTAREFAS[nPOS][5] := stl->tl_hofim
            ElseIf stl->tl_dtfim == aARTAREFAS[nPOS][4] .And. stl->tl_hofim > aARTAREFAS[nPOS][5]
               aARTAREFAS[nPOS][5] := stl->tl_hofim
            EndIf
         Endif
         DbSelectArea("STL")
         Dbskip()
      End

      For xk := 1 To Len(aARTAREFAS)
         Somalinha()
         @ Li,000 Psay "|----------------------------------Tarefa--------------------------------------|"
         Somalinha()
         @ Li,000 Psay "|Codigo:"
         @ Li,009 Psay aARTAREFAS[xk][1]    Picture "@!"
         @ Li,017 Psay "Previsao Inicio..:"
         @ Li,035 Psay aARTAREFAS[xk][2]    Picture '99/99/9999'
         @ Li,047 Psay aARTAREFAS[xk][3]    Picture '99:99'
         @ Li,055 Psay "Fim..:"
         @ Li,061 Psay aARTAREFAS[xk][4]    Picture '99/99/9999'
         @ Li,073 Psay aARTAREFAS[xk][5]    Picture '99:99'
         @ Li,079 Psay "|"
         Somalinha()
         @ Li,000 Psay "|"
         @ Li,017 Psay "Real     Inicio..:"
         @ Li,055 Psay "Fim..:"
         @ Li,079 Psay "|"

         If Alltrim(aARTAREFAS[xk][1]) = "0"
            Somalinha()
            @ Li,000 Psay "|"
            @ Li,001 Psay "Sem Especificacao De Tarefa"
            @ Li,079 Psay "|"
         Else
            Somalinha()
            @ Li,000 Psay "|"
            @ Li,002 Psay NGSEEK('ST5',STJ->TJ_CODBEM+STJ->TJ_SERVICO+STR(STJ->TJ_SEQUENC,3)+aARTAREFAS[xk][1],;
                                  1,'ST5->T5_DESCRIC') Picture "!@"
            @ Li,079 Psay "|"
         EndIf

         If MV_PAR05 == 1      // mostra etapas da tarefa
            DbSelectArea("STQ")
            //DbSetOrder(01)
            DbSetOrder(nINDSTQ)
            DbSeek(XFILIAL('STQ')+STJ->TJ_ORDEM+STJ->TJ_PLANO+aARTAREFAS[xk][1])
            If Found()
               Somalinha()
               @ Li,000 Psay "|   -------------------------------Etapas-----------------------------------   |"
            EndIf

            While !Eof() .AND. STQ->TQ_ORDEM == STJ->TJ_ORDEM .And.;
               STQ->TQ_PLANO == STJ->TJ_PLANO .And.;
               STQ->TQ_TAREFA == aARTAREFAS[xk][1]

               NGIMPETAPA(stq->tq_ok,stq->tq_etapa)

               // Deletar as etapas da array aARETAPAS
               nPOS2 := Ascan(aARETAPAS,{|x| x[1] == stq->tq_tarefa .And. x[2] == stq->tq_etapa})
               If nPOS2 > 0
                  Adel(aARETAPAS,nPOS2)
                  Asize(aARETAPAS,Len(aARETAPAS)-1)
               Endif
               DbSelectArea("STQ")
               DbSkip()
            End
         EndIf

         Somalinha()
         @ Li,000 Psay "|"
         @ Li,079 Psay "|"
         Somalinha()
         @ Li,000 Psay "|   -------------------------------Insumos----------------------------------   |"
         Somalinha()
         @ Li,000 Psay "|Nome     Codigo         Descricao                                             |"
         Somalinha()
         @ Li,000 Psay "|                      Dt.Prev.  hora    Qtd  Consumo  Uni  Qtd  Consumo  Uni  |"

         DbSelectArea("STL")
         DbSetOrder(03)
         DbSeek(XFILIAL('STL')+STJ->TJ_ORDEM+STJ->TJ_PLANO+STR(0,2)+aARTAREFAS[xk][1])
         While !Eof() .And. STL->TL_FILIAL == STJ->TJ_FILIAL .And.;
            STJ->TJ_ORDEM == STL->TL_ORDEM .And. STJ->TJ_PLANO == STL->TL_PLANO;
            .And. STL->TL_SEQUENC == 0 .And. STL->TL_TAREFA == aARTAREFAS[xk][1]

            Somalinha()
            @ Li,000 Psay "|"
            aTIPNOM := NGNOMINSUM(stl->tl_tiporeg,stl->tl_codigo,30)
            If Len(aTIPNOM) > 0
               @ Li,001 Psay Substr(aTIPNOM[1][1],1,4)
            Endif

            @ Li,006 Psay stl->tl_codigo Picture '@!'
            If Len(aTIPNOM) > 0
               @ Li,021 Psay aTIPNOM[1][2]
            Endif
            @ Li,079 Psay "|"
            Somalinha()
            @ Li,000 Psay "|"
            @ Li,021 Psay STL->TL_DTINICI Picture '99/99/9999'
            @ Li,033 Psay STL->TL_HOINICI Picture '99:99'
            @ Li,039 Psay STL->TL_QUANREC Picture '999'
            @ Li,043 Psay STL->TL_QUANTID Picture '@E 999999.99'
            @ Li,054 Psay STL->TL_UNIDADE
            @ Li,079 Psay "|"
            DbSelectArea("STL")
            DbSkip()
         End
      Next xk
      
      // Imprime as etapas nao relacionadas com insumos
      If MV_PAR05 == 1      // mostra etapas da tarefa
         If Len(aARETAPAS) > 0
            Somalinha()
            @ Li,000 Psay "|"
            @ Li,079 Psay "|"
            Somalinha()
            @ Li,000 Psay STR0050
            If lSEQETA
               aARCLASS := Asort(aARETAPAS,,,{|x,y| x[1]+x[3]+x[2] < y[1]+y[3]+y[2]})
            Else
               aARCLASS := Asort(aARETAPAS,,,{|x,y| x[1]+x[2] < y[1]+y[2]})
            EndIf    
            //aARCLASS := Asort(aARETAPAS,,,{|x,y| x[1] < y[1]})
            cAUXTAR  := 'XXXXXX'
            For xz := 1 To Len(aARCLASS)
               If cAUXTAR <> aARCLASS[xz][1]
                  Somalinha()
                  @ Li,000 Psay "|"
                  @ Li,001 Psay STR0051
                  @ Li,008 Psay aARCLASS[xz][1]
                  @ Li,015 Psay If(Alltrim(aARCLASS[xz][1]) = "0",STR0030,;
                                NGSEEK('ST5',STJ->TJ_CODBEM+STJ->TJ_SERVICO;
                               +STR(STJ->TJ_SEQUENC,3)+aARCLASS[xz][1],1,'ST5->T5_DESCRIC'))
                  @ Li,079 Psay "|"
               Endif
               cAUXTAR := aARCLASS[xz][1]
               NGIMPETAPA("  ",aARCLASS[xz][2])
            Next xz
         Endif
      Endif
      // Impressao da Linha de Descricao da O.S
      If mv_par17 = 2  
         Somalinha()
         @ Li,000 Psay "|"
         @ Li,079 Psay "|"
         Somalinha()
         @ Li,000 Psay "|------------------------------------------------------------------------------|"
         NGMEMOR675(STR0052,STJ->TJ_OBSERVA,19,58,.T.)  //"Descricao da O.S:"
      EndIf

      If mv_par18 = 2
         Dbselectarea("STJ")
         nRECNSTJ := Recno()
         aAPESCAR := NGPEUTIL(stj->tj_codbem)
         If Len(aAPESCAR) > 0
            Somalinha()
            @ Li,000 Psay "|"
            @ Li,079 Psay "|"

            SomaLinha()
            @ Li,000 Psay "|-----------------------------Pecas de Reposicao-------------------------------|"
            SomaLinha()
            @ Li,000 Psay "|"
            @ Li,001 Psay "Codigo          Descricao                Dt.U.Uso  Contador  Proxima  Dt.Prox."
            @ Li,079 Psay "|"
            For xk := 1 To Len(aAPESCAR)
               SomaLinha()
               @ Li,000 Psay "|"
               @ Li,001 Psay aAPESCAR[xk,1] Picture "@!"
               @ Li,017 Psay Substr(NGSEEK("SB1",aAPESCAR[xk,1],1,"B1_DESC"),1,24)

               If !Empty(aAPESCAR[xk,2])
                  @ Li,042 Psay aAPESCAR[xk,2] Picture "99/99/99"
               Endif

               If !Empty(aAPESCAR[xk,4])
                  @ Li,051 Psay aAPESCAR[xk,4] Picture "999999999"
               Endif

               If !Empty(aAPESCAR[xk,6])
                  @ Li,061 Psay aAPESCAR[xk,6] Picture "999999999"
               Endif

               If !Empty(aAPESCAR[xk,8])
                  @ Li,071 Psay aAPESCAR[xk,8] Picture "99/99/99"
               Endif
               @ Li,079 Psay "|"

               If !Empty(aAPESCAR[xk,5]) .Or. !Empty(aAPESCAR[xk,7]) .Or.;
                  !Empty(aAPESCAR[xk,9])
                  SomaLinha()
                  @ Li,000 Psay "|"
                  @ Li,033 Psay STR0055
                  If !Empty(aAPESCAR[xk,5])
                     @ Li,051 Psay aAPESCAR[xk,5] Picture "999999999"
                  Endif
                  If !Empty(aAPESCAR[xk,7])
                     @ Li,061 Psay aAPESCAR[xk,7] Picture "999999999"
                  Endif
                  If !Empty(aAPESCAR[xk,9])
                     @ Li,071 Psay aAPESCAR[xk,9] Picture "99/99/99"
                  Endif
                  @ Li,079 Psay "|"
               Endif
            Next xk
         Endif

         Dbselectarea("STJ")
         Dbgoto(nRECNSTJ)

      Endif

      Somalinha()
      @ Li,000 Psay "|"
      @ Li,079 Psay "|" 
      SomaLinha()
      @ Li,000 Psay "|--------------------------------Ocorrencias-----------------------------------|"
      SomaLinha()
      @ Li,000 Psay "| Tarefa   Ocorrencia            Causa                  Solucao                |"
      
      For nContador := 1 to 5
         SomaLinha()
         @ Li,000 Psay "| ______   ___________________   ____________________   ___________________    |"
      Next

      SomaLinha()
      @ Li,000 Psay "|------------------------------------------------------------------------------|"
      SomaLinha()
      @ Li,000 Psay "|"
      @ Li,079 Psay "|"
      SomaLinha()
      @ Li,000 Psay "|  Manutencao.: ____/____/____               Contador..: _____________ Fim.:   |"
      SomaLinha()
      @ Li,000 Psay "|"
      @ Li,079 Psay "|"
      SomaLinha()
      @ Li,000 Psay "|  Data.......: ____/____/____               Assinatura: ______________________|"
      SomaLinha()
      @ Li,000 Psay "--------------------------------------------------------------------------------"
      SomaLinha()
      li := 80
   Endif
   DbSelectArea("STJ")
   DbSkip()
End

RetIndex("STJ")
Set Filter To
Set device to Screen

DbSelectArea("STJ")
DbSetOrder(01)

If aReturn[5] = 1
   Set Printer To
   dbCommitAll()
   OurSpool(wnrel)
Endif
MS_FLUSH()

Return NIL

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³NGIMPETAPA³ Autor ³ NG Informatica Ltda   ³ Data ³   /06/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³Imprime a etapas                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTR675                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
STATIC Function NGIMPETAPA(cVOK,cVETAPA)
If Empty(cVOK)
   Somalinha()
   @ Li,000 Psay "|"
   @ Li,002 Psay cVETAPA
   DbSelectArea("TPA")
   DbSetOrder(01)
   DbSeek(xFilial('TPA')+cVETAPA)
   NGMEMOR675(' ',TPA->TPA_DESCRI,9,65,.F.)
EndIf
Return .t.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³NGMEMOR675³ Autor ³In cio Luiz Kolling    ³ Data ³13/08/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³Imprime campo memo ( especifica p/ mntr675 )                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTR675                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
STATIC Function NGMEMOR675(cTITULO,cDESCRI,nCOLU,nTAM,lSOMLI)
Local lPrimeiro := .T.
Local lSOMEILI  := lSOMLI,linhacorrente
nLinhasMemo := MLCOUNT(cDESCRI,nTAM)
For LinhaCorrente := 1 To nLinhasMemo
   If !Empty((MemoLine(cDESCRI,nTAM,LinhaCorrente)))
      If lSOMEILI
         SomaLinha()
         @ Li,000 Psay "|"
      Endif
      If lPrimeiro
         If !Empty(cTITULO)
            @ Li,001 Psay cTITULO
         Endif
         lPrimeiro := .F.
      EndIf
      @ Li,nCOLU Psay (MemoLine(cDESCRI,nTAM,LinhaCorrente))
      @ Li,079 Psay "|"
      lSOMEILI := .t.
    EndIf
Next
Return .t.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ SomaLinha³ Autor ³ NG Informatica Ltda   ³ Data ³   /06/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Incrementa Linha e Controla Salto de Pagina                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTR675                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function Somalinha()
Li++
If Li > 58
   cabec('','','',nomeprog,tamanho,18,{Cabec1},.F.)
   @ Li  ,000 Psay "--------------------------------------------------------------------------------"
   Li += 1
   @ Li,000 Psay "|"
   @ Li,001 Psay cNomFil
   @ Li,042 Psay "Ordem De Servico De Manutencao"
   @ Li,073 Psay STJ->TJ_ORDEM
   @ Li,079 Psay "|"

   If !Empty(stj->tj_solici)
      Li += 1
      @ Li,000 Psay "|"
      @ Li,042 Psay "Solicitacao de Servico"
      @ Li,073 Psay STJ->TJ_SOLICI
      @ Li,079 Psay "|"
   Endif

   Li += 1
   @ Li,000 Psay "|SIGA/MNTR675"
   @ Li,014 Psay "Inicio:"
   @ Li,023 Psay STJ->TJ_DTMPINI Picture '99/99/9999'
   @ Li,034 Psay STJ->TJ_HOMPINI Picture '99:99'
   @ Li,041 Psay "Fim:"
   @ Li,046 Psay STJ->TJ_DTMPFIM Picture '99/99/9999'
   @ Li,057 Psay STJ->TJ_HOMPFIM Picture '99:99'
   @ Li,064 Psay "Emi:"
   @ Li,069 Psay dDataBase
   @ Li,079 Psay "|"
   Li += 1
   @ Li,000 Psay "|Execucao: Inicio: ____/____/____ __:__ Plano:"
   @ Li,047 Psay STJ->TJ_PLANO
   @ Li,055 Psay "Prioridade Manut.:"
   @ Li,074 Psay STJ->TJ_PRIORID
   @ Li,079 Psay "|"
   Li += 1
   @ Li,000 Psay "|          Fim...: ____/____/____ __:__"
   @ Li,040 Psay SubStr(STI->TI_DESCRIC,1,39)
   @ Li,079 Psay "|"
   Li := Prow()+1
Endif
Return