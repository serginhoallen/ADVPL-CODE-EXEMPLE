//{HT} ================================================================================
//{HT} 000010 = User Function MT103IPC()
//{HT} 000048 = User Function MTA103MNU
//{HT} 000064 = User Function MT103DRF()
//{HT} 000091 = User Function MT103TPC
//{HT} 000152 = User function MT103NPC
//{HT} ================================================================================
#include 'Protheus.ch'
#Include "RwMake.Ch"
User Function MT103IPC()
   //=====================================================//
   //NOMEAR: PE_MT1~4.PRW
   //NOMEFU: MT103IPC()
   //INICIO: 00/00/00
   //APL001: atualizar os campos customizados no Documento de Entrada e na Pré Nota de Entrada após a importação dos itens do Pedido de Compras (SC7).
   //CHM001: Ponto de Entrada na confirmacao do PC pela teclas F5 e F6
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nPosDescri := 0,i
   Static c7numped:=""
   u_ponto("MT103IPC")
   nPosDescri  :=Ascan(aHeader,{ |x|Alltrim(x[2])=='D1_DESCRI' })
   nPosNCM   :=Ascan(aHeader,{ |x|Alltrim(x[2])=='D1_NCM' })
   nPosCod   :=Ascan(aHeader,{ |x|Alltrim(x[2])=='D1_COD' })
   nTpCC   :=Ascan(aHeader,{ |x|Alltrim(x[2])=='D1_TPCC' })
   nObra   :=Ascan(aHeader,{ |x|Alltrim(x[2])=='D1_OBRA' })
   IF left(aCols[ParamIxb[1]][nPosCod],1)<>"S"  // SERVICO NÃO TEM NCM
      htncm:=aCols[ParamIxb[1]][nPosNcm]
      dbselectarea("SB1")
      dbsetorder(1)
      dbseek(xFilial("SB1")+aCols[ParamIxb[1]][nPosCod])
      if !empty(sb1->b1_posipi)
         aCols[ParamIxb[1]][nPosNCM]:=sb1->b1_posipi
         msunlock()
      endif
   endif
   aCols[ParamIxb[1],nPosDescri] := ALLTRIM(SC7->C7_DESCRI)
   aCols[ParamIxb[1],nTpCC]   := ALLTRIM(SC7->C7_TPCC)       // MACHADO 07/01/14
   aCols[ParamIxb[1],nObra]   := ALLTRIM(SC7->C7_OBRA)       // MACHADO 23/01/14
   if c7numped<>sc7->c7_num
      c7numped:=sc7->c7_num
      alert("Frete no Pedido : "+if(sc7->c7_tpfrete=="C","CIF",if(sc7->c7_tpfrete=="F","FOB","SEM-FRETE")))
   endif
Return (.t.)
User Function MTA103MNU
   //=====================================================//
   //NOMEAR: PE05DE~1.PRW
   //NOMEFU: MTA103MNU
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   u_ponto("MTA103MNU")
   aAdd(aRotina,{ "Ver XML", "U_CONXML", 0 , 2, 0, .F.})
   U_datainc()  // função para popular E2_DATAINC que esteja vazio. // machado 03/04/14
Return
User Function MT103DRF()
   //=====================================================//
   //NOMEAR: PE_CP103.PRW
   //NOMEFU: MT103DRF
   //INICIO: 23/11/2012
   //APL001: Permite alterar o combobox com a informação de geração da DIRF, e o código de retenção.
   //CHM001: Ponto de entrada MT103DRF, pertence ao MATA103X (funções de validação e controle de interface de entrada)
   //CHM002: e é executado na rotina de validação do código do fornecedor, NFEFORNECE(), para nota de entrada padrão.
   //CHM003: Também é executado na rotina A103NFiscal do MATA103 quando da classificação de pré-nota de entrada. Disponível para IRPF, ISS, PIS, Cofins e CSLL.
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local nCombo := PARAMIXB[1]
   Local cCodRet:= PARAMIXB[2]
   Local aImpRet:= {}
   u_ponto("MT103DRF")
   aImpRet:={{"",2,""}}  // retorno padrão.
   if Inclui
      if sed->ed_calcirf=='S'
         nCombo  := 1
         cCodRet := "0588"
         aImpRet:={{"IRR",nCombo,cCodRet}}
      endif
   endif
Return aImpRet
User Function MT103TPC
   //=====================================================//
   //NOMEAR: PE_CP103.PRW
   //NOMEFU: MT103TPC
   //INICIO: 24/01/2015
   //APL001: Possibilita a alteração do parâmetro MV_TESPCNF
   //CHM001: O ponto de entrada MT103TPC possibilita a alteração do conteúdo do parâmetro MV_TESPCNF, que permite informar os códigos dos TES que não exigem pedido de compra.
   //CHM002: Localização: A103LinOk - Validação da linha do documento de entrada.Ponto de entrada MT103DRF, pertence ao MATA103X (funções de validação e controle de interface de entrada)
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cTes := PARAMIXB[1]
   Local cQuery
   Local tesarea:=getarea()
   local ListaTes:=''
   u_ponto("MT103TPC")
   // retorna lista de TES que dispensam pedido de compra
   cQuery:="SELECT F4_CODIGO FROM SF4010 WHERE F4_FILIAL='"+cFilAnt+"'"
   cQuery+=" AND F4_MSBLQL='2' AND F4_SEMPED='1' AND D_E_L_E_T_=' '"
   cQuery+=" ORDER BY F4_CODIGO"
   cQuery:= ChangeQuery( cQuery )
   dbUseArea(.t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TW9', .t., .t. )
   dbGoTop()
   do while !eof()
      if empty(listates)
         listates:="'"+tw9->f4_codigo+"'"
      else
         listates:=listates+";'"+tw9->f4_codigo+"'"
      endif
      dbskip()
   enddo
   dbselectarea("TW9")
   dbclosearea()
   restarea(tesarea)
Return ListaTes