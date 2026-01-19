#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 10/11/00

User Function kro005()        // incluido pelo assistente de conversao do AP5 IDE em 10/11/00

Local j,i
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,ggg    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE  fdfd                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("CSVALIAS,WNREL,TAMANHO,TITULO,CDESC1,CDESC2")
SetPrvt("CDESC3,ARETURN,NOMEPROG,CPERG,CSTRING,_RETORNO")
SetPrvt("ANF,VLTOT,VLIPI,VCIPI,VPESOB,VPESOL")
SetPrvt("PM,ASVALIAS,I,J,AREGISTROS,NLASTKEY")
SetPrvt("NIMPR,NIMPRIMIU,")

/*SIGAVILLE
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Cliente      ³ KRONA                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programa     ³ KRO005.PRX       ³ Responsavel ³ Julis Oracio Felipe    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o    ³ Imagem do Pedido                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Data        ³ 16/11/98         ³ Implantacao ³                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Julis Oracio Felipe                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Objetivos   ³ Emitir uma copia do Pedido de Vendas                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Arquivos    ³                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Indices     ³                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros  ³                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Observacoes ³                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Cuidados na ³                                                         ³±±
±±³ Atualizacao ³                                                         ³±±
±±³ de versao   ³                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSvAlias:=Alias()
wnrel:="KRO005"
tamanho:="M"
titulo:="Imagem do Pedido"
cDesc1:="Este programa ir  imprimir a Imagem do Pedido de Venda KRONA"
cDesc2:=""
cDesc3:=""
aReturn := { "Zebrado", 1,"Administra‡„o", 2, 2, 1, "",1 }
nomeprog:="KRO005"
*cPerg   :="KRO005"
cPerg   :="KRO005"
cString:="SC5"
_Retorno:=NIL
aNf :={}
vltot  := 0.000
vlipi  := 0.000
vcipi  := 0.000
vpesob := 0.000
vpesol := 0.000
PM     := 0.000

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ AJUSTE NO SX1                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSvAlias:={Alias(),IndexOrd(),Recno()}

cPerg := "KRO005"
aRegistros := {}
AADD(aRegistros,{cPerg,"01","Data De     ?","","","mv_ch1","D",8 ,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","",})
AADD(aRegistros,{cPerg,"02","Data Ate    ?","","","mv_ch2","D",8 ,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","",})
AADD(aRegistros,{cPerg,"03","Pedido De   ?","","","mv_ch3","C",6 ,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","SC5",})
AADD(aRegistros,{cPerg,"04","Pedido Ate  ?","","","mv_ch4","C",6 ,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","","SC5",})
AADD(aRegistros,{cPerg,"05","So os Novos ?","","","mv_ch5","N",1 ,0,0,"C","","mv_par05","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","",})

dbSelectArea("SX1")
dbSeek(cPerg)
If !Found()
	dbSeek(cPerg)
	While SX1->X1_GRUPO==cPerg.and.!Eof()
		Reclock("SX1",.f.)
		dbDelete()
		MsUnlock("SX1")
		dbSkip()
	End
	For i:=1 to Len(aRegistros)
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			FieldPut(j,aRegistros[i,j])
		Next
		MsUnlock("SX1")
	Next
Endif

dbSelectArea(aSvAlias[1])
dbSetOrder(aSvAlias[2])
dbGoto(aSvAlias[3])
SELE SF2
DBSETORDER(1)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ FIM DO AJUSTE                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte(cPerg,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLastKey:=0
wnrel:=SetPrint(cString,wnrel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.F.,"")
If nLastKey==27
	dbClearFilter()
	Return
Endif
SetDefault(aReturn,cString)
If nLastKey==27
	dbClearFilter()
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa relatorio                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RptDetail()})// Substituido pelo assistente de conversao do AP5 IDE em 10/11/00 ==> RptStatus({|| Execute(RptDetail)})
Return

// Substituido pelo assistente de conversao do AP5 IDE em 10/11/00 ==> FUNCTION RptDetail
Static FUNCTION RptDetail()
***************************
setprc(00,00)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona Arquivos                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Sele sc5
DbSetorder(1)

Sele sc6
DbSetorder(1)

Sele sa1
DbSetorder(1)

Sele sb1
DbSetorder(1)

Sele se4
DbSetorder(1)

Sele sa4
DbSetorder(1)

Sele SC5
setregua(reccount())
DbSeek(xfilial("SC5")+mv_par03,.t.)

While !eof() .and.  SC5->c5_num >= mv_par03 .and. SC5->c5_num <= mv_par04


      if sc5->c5_emissao < mv_par01 .or. sc5->c5_emissao > mv_par02
         sele sc5
	     dbskip()
	     loop
      endif


/*      if mv_par05 == 1
	     if sc5->c5_impres == "*"
	        sele sc5
	        dbskip()
	        loop  
     	 endif
      endif
*/
      Sele SA1
      Dbseek(xfilial("SA1")+sc5->c5_cliente+sc5->c5_lojacli)

      Sele Se4
      Dbseek(xfilial("SE4")+sc5->c5_condpag)

      Sele SA4
      Dbseek(xfilial("SA4")+sc5->c5_transp)

      Sele SC6
      Dbseek(xfilial("SC6")+sc5->c5_num,.t.)

      nImpr:=0
      nImprimiu:=0
      while !eof() .and. sc6->c6_num == sc5->c5_num

	    Sele SB1
	    Dbseek(xfilial("SB1")+sc6->c6_produto,.t.)

            IF SC6->C6_QTDVEN-SC6->C6_QTDENT == 0
               SELE SC6
               DBSKIP()
               LOOP
            ENDIF
            IF !EMPTY(SC6->C6_BLQ)
               SELE SC6
               DBSKIP()
               LOOP
            ENDIF
            if nImpr == 0
               kro005_cab()
               nImpr:=1
            endif
            nImprimiu:=1

            @ prow()+1,  0 PSAY  SUBSTR(sB1->B1_desc,1,43)
            @ prow(),   44 PSAY  transf((sc6->c6_QTDVEN-SC6->C6_QTDENT)/sb1->b1_QE,"@E 9999.99")
            @ prow(),   52 PSAY  transf((sc6->c6_qtdven-sc6->c6_qtdent),"@E 999999")
            @ prow(),   59 PSAY  transf(sc6->c6_prcven,"@E 999.999")
            @ prow(),   67 PSAY  transf(((sc6->c6_qtdven-sc6->c6_qtdent)*sc6->c6_PRCVEN),"@E 999999.99")
            @ prow(),   78 PSAY  transf(sb1->b1_ipi,"@E 99")
          *  @ prow(),   76 PSAY  transf(((((sc6->c6_qtdven-sc6->c6_qtdent)*sc6->c6_PRCVEN)*sb1->b1_ipi)/100),"@E 99.99")

            vltot  := vltot + ((sc6->c6_qtdven-sc6->c6_qtdent)*sc6->c6_PRCVEN)
            vlipi  := vlipi + ((((sc6->c6_qtdven-sc6->c6_qtdent)*sc6->c6_PRCVEN)*sb1->b1_ipi)/100)
	        vcipi  := vltot + vlipi
            vpesob := vpesob + (sb1->b1_peso * (SC6->C6_QTDVEN-sc6->c6_qtdent)) 
            vpesol := vpesol + (sb1->b1_peso * (SC6->C6_QTDVEN-sc6->c6_qtdent))

	    sele sc6
	    dbskip()

      end
      if nImprimiu == 1
         @ prow()+2,  0 PSAY  "---------------------------------------------------------------------------------"
         @ prow()+1,  0 PSAY  "Transportadora:" + alltrim(sa4->a4_nome)
         @ prow()  , 52 PSAY  "Valor Merc.:" + TRANSFORM(vltot,"@E 999,999,999.99")
         @ prow()+1, 52 PSAY  "Valor c/IPI:" + TRANSFORM(vcipi,"@E 9,999,999.9999")
         @ prow()+2,  0 PSAY  "---------------------------------------------------------------------------------"
   
         @ prow()+1,  0 PSAY  "QUANT        ESPECIE"
         @ prow()+1,  0 PSAY  str(sc5->c5_volume1) + "         " + sc5->c5_especi1
         @ prow()+1,  0 PSAY  str(sc5->c5_volume2) + "         " + sc5->c5_especi2
         @ prow()+1,  0 PSAY  str(sc5->c5_volume3) + "         " + sc5->c5_especi3
         @ prow()  , 60 PSAY  "--------------------"
         @ prow()+1,  0 PSAY  str(sc5->c5_volume4) + "         " + sc5->c5_especi4
         @ prow()  , 60 PSAY  "    PREPARADOR"
         @ prow()+2,  0 PSAY  "Peso Bruto  : "
         @ prow()  , 17 PSAY  TRANS(vpesob,"@E 99,999.99")
         @ prow()+1,  0 PSAY  "Peso Liquido: " 
         @ prow()  , 17 PSAY  TRANS(vpesol,"@E 99,999.99")
         @ prow()  , 60 PSAY  "--------------------"
         PM := (VLTOT/VPESOB)
         @ PROW()+1,  0 PSAY  "Preco Medio : "
         @ PROW(),   21 PSAY  TRANSF(PM,"@E 99.999")
         @ prow()  , 60 PSAY  "    CONFERENTE"
         @ PROW()+1,  0 PSAY  " "
      endif
      vltot  := 0
      vlipi  := 0
      vcipi  := 0
      vpesob := 0
      vpesol := 0
/*
      reclock("SC5",.f.)
      sc5->c5_impres := "*"
      msunlock("SC5")
*/
      Sele SC5
      Dbskip()
      IF nIMPRIMIU == 1
         eject
      ENDIF

end

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Spool de Impressao                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFNDEF WINDOWS
	Set Device to Screen
#ENDIF
If aReturn[5] == 1
   Set Printer To  
   ourspool(wnrel)
Endif
MS_FLUSH()

// Substituido pelo assistente de conversao do AP5 IDE em 10/11/00 ==> FUNCTION kro005_cab
Static FUNCTION kro005_cab()

      @ prow(),  0 PSAY  "  KRONA INDUSTRIA DE PLASTICOS LTDA.  "
      @ prow()+1,  0 PSAY  "  RUA DOS SUICOS,715 - FONE/FAX : (047) 439 5335 "
      @ prow()+1,  0 PSAY  "  JOINVILLE - SC - C.G.C.: 00.145.602/0001-37 I.E.: 252.929.462"
      @ prow()+2,  0 PSAY  "                       I M A G E M  DO  P E D I D O      "
      @ prow(),  0   PSAY  "                       I M A G E M  DO  P E D I D O      "
      @ prow()+1,  0 PSAY  "                       - - - - - - - - - - - - - - -    "
      @ prow(),  0   PSAY  "                       - - - - - - - - - - - - - - -    "

      @ prow()+3,0 PSAY  "Cliente : " + sa1->a1_nome  + "N.Pedido: " + sc5->c5_num
      @ prow()+1,0 PSAY  "End.    : " + sa1->a1_end
      @ prow()+1,0 PSAY  "Cidade  : " + sa1->a1_mun
      @ prow(),42  PSAY  "Est.    : " + sa1->a1_est
      @ prow(),55  PSAY  "Telefone: " + sa1->a1_tel
      @ prow()+1,0 PSAY  "CEP     : " + transf(sa1->a1_CEP,"@R 99999-999")
      @ prow(), 31 PSAY  "CGC     : " + transf(sa1->a1_cgc,"@R 99.999.999/9999-99") 
      @ prow()+1,0 PSAY  "Cond.Pgt: " + se4->e4_descri
      @ prow(), 32 PSAY  "Insc.Est: " + sa1->a1_inscr 

      @ prow()+2,  0 PSAY  "---------------------------------------------------------------------------------"
      @ prow()+1,  0 PSAY  "Descricao                                       Emb. Quant    Unit     Total IPI"
      @ prow()+2,  0 PSAY  "---------------------------------------------------------------------------------"
//                          01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
//                                   1         2         3         4         5         6         7         8         9         0
//                          abcdefghijklmnopqrstuvxzabcdefghijklmnopqrstu 999999 999.999 999999.99 99 9999.99

Return(nil)        // incluido pelo assistente de conversao do AP5 IDE em 10/11/00

