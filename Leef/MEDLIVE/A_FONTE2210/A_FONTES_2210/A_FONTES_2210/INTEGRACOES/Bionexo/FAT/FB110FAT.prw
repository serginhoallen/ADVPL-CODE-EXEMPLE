//{IX} ================================================================================
//{IX} 000015 = User Function FB110FAT(cNumCot)  // 21/12/21
//{IX} 000027 = Static Function geraXML(cNumCot)
//{IX} ================================================================================
#include "Protheus.ch"
#include "Rwmake.ch"
#include "TbIconn.ch"
#include "TopConn.ch"
#define ln chr(13) + chr(10)
//±±³Programa  ?FB110FAT ?Autor ?Alisson R. Teles            ?Data ?10/06/15  ³±?
//±±³Unidade   ?TRS              ³Contato ?alisson.teles@totvs.com.br            ³±?
//±±³Descricao ?programa de geracao de xml para resposta de cotacoes              ³±?
// -- Constantes de tabelas customizadas
//*************************************************
User Function FB110FAT(cNumCot)  // 21/12/21
   Local aTRB := GetArea()
   Local cXml := ""
   DEFAULT cNumCot := ""
   cXml += '<Resposta>'+ ln
   cXml += geraXML(cNumCot)
   if sz7->z7_origem=="B"
      cXml += '</Resposta>'+ ln
   elseif sz7->z7_origem=="A"
      cXml:=strtran(cXml, "<","<apo:")
      cXml:=strtran(cXml, "<apo:/","</apo:")
      cXml += '</apo:Resposta>'+ ln
   endif
   cXml := strtran(cXml,"&","E")
   RestArea(aTRB)
Return cXml
//*************************************************
Static Function geraXML(cNumCot)
   Local cXml := ""
   LOCAL Z7OBS:= ""
   local filsah:=xfilial("SAH")
   Local lSetCentury    := __SetCentury("ON")
   // -- busca dados de condicao de pagamento na sz1..
   Local cCond:= ""
   local lRobo:=isblind()   // execução por schedule
   u_lfconout("Execucao por "+if(lRobo, "SCHEDULE","APLICACAO"))
   DBSELECTAREA("SZ1")
   dbSetOrder(2)
   dbSeek(xFilial("SZ1") + SZ7->Z7_COND + SZ7->Z7_ORIGEM) // MACHADO 24/11/21
   if found()
      cCond := SZ1->Z1_CODPGTO
   endif
   Z7OBS:=alltrim(SZ7->Z7_OBS)
   // -- realiza geracao quando encontra codigo de cotacao
   cXml += '<Cabecalho>' +ln
   cXml += '<Id_Pdc>'        + alltrim(SZ7->Z7_CODBION) + '</Id_Pdc>' + ln
   cXml += '<CNPJ_Hospital>' + alltrim(transform(alltrim(SZ7->Z7_HOSCNPJ),x3Picture("A1_CGC"))) + '</CNPJ_Hospital>' + ln
   if sz7->z7_origem=="B"
      cXml += '<Faturamento_Minimo>' + alltrim(transform(SZ7->Z7_FATMIN, x3Picture("Z7_FATMIN"))) + '</Faturamento_Minimo>'
   elseif sz7->z7_origem=="A"
      cXml += '<Faturamento_Minimo>' + alltrim(str(SZ7->Z7_FATMIN,11,5)) + '</Faturamento_Minimo>'
   endif
   cXml += '<Prazo_Entrega>' + cValToChar(SZ7->Z7_PRZENTR) + '</Prazo_Entrega>' + ln
   cXml += '<Validade_Proposta>' + DtoC(SZ7->Z7_DTVENC + SZ7->Z7_VALIDAD ) + '</Validade_Proposta>' + ln
   cXml += '<Id_Forma_Pagamento>'+ allTrim(cCond) + '</Id_Forma_Pagamento>' + ln
   cXml += '<Frete>'+ x3Combo("Z7_FRETE",SZ7->Z7_FRETE) + '</Frete>' + ln
   cXml += '<Observacoes>'+ Z7OBS + '</Observacoes>' + ln
   cXml += '</Cabecalho>' + ln
   dbSelectArea("SZ8")
   DBSETORDER(1)
   // -- realiza geracao de itens de cotacao
   dbseek(xFilial("SZ8") + cNumCot)
   if found()
      cXml += '<Itens_Pdc>' + ln
      // -- percorre itens da cotacao
      While !EOF() .and. SZ8->Z8_FILIAL + SZ8->Z8_COD == xFilial("SZ8") + cNumCot
         // -- gera tags de produto
         IF lRobo .and. SZ8->Z8_ROBO<>'SIM'
            dbselectarea("SZ8")
            dbskip()
            LOOP
         endif   
         if !EMPTY(SZ8->Z8_PROD)   .AND. SZ8->Z8_PRCUNIT>0
            dbselectarea("SB1")
            dbSetOrder(1)
            dbSeek(xFilial("SB1") + SZ8->Z8_PROD)
            //
            dbselectarea("SAH")  // embalagens
            dbsetorder(1)  // filial + unimed
            dbseek(filsah+sb1->b1_um)
            dbselectarea("SB1")
            // -- valida se for medicamento carregara em codigo_produto_fornecedor o codigo EAN
            _cCodEAN := SB1->B1_COD
            If !empty(SB1->B1_CODBAR)
               _cCodEAN := SB1->B1_CODBAR
            EndIf
            //----------------------------------
            cXml += '<Item_Pdc>' + ln
            cXml += '<Sequencia>' + alltrim(SZ8->Z8_SEQ)+ '</Sequencia>' + ln
            cXml += '<Id_Artigo>' + alltrim(SZ8->Z8_CODART)+ '</Id_Artigo>' + ln
            cXml += '<Codigo_Produto>' + alltrim(SZ8->Z8_PRODBIO) + '</Codigo_Produto>' + ln
            //----------------------------------
            if sz7->z7_origem=="B"
               cXml += '<Preco_Unitario>' + alltrim(transform(SZ8->Z8_PRCUNIT,'@E 999999.999999'))+ '</Preco_Unitario>' + ln
            elseif sz7->z7_origem=="A"
               cXml += '<Preco_Unitario>' + alltrim(str(SZ8->Z8_PRCUNIT,12,4))+ '</Preco_Unitario>' + ln
            endif
            //----------------------------------
            cXml += '<Fabricante>' + alltrim(fBuscaCPO("SA2",1,xFilial("SA2") + SB1->B1_MCODF,"A2_NOME")) + '</Fabricante>' + ln
            //----------------------------------
            if sz7->z7_origem=="B"
               cXml += '<Embalagem>'  + alltrim(SB1->B1_SEGUM) + '</Embalagem>' + ln
            elseif sz7->z7_origem=="A"
               cXml += '<Embalagem>'  + alltrim(SAH->AH_CODRIEX) + '</Embalagem>' + ln
            endif
            //----------------------------------
            cXml += '<Quantidade_Embalagem>' + allTrim(STR(SB1->B1_QE))+ '</Quantidade_Embalagem>' + ln
            z8prodobs:=alltrim(MemoLine(SZ8->Z8_PRODOBS))
            cXml += '<Comentario>' +alltrim(sb1->b1_desc)+if(empty(z8prodobs),"","|"+z8prodobs)  + '</Comentario>' + ln
            //----------------------------------
            if sz7->z7_origem=="B"
               cXml += '<Codigo_Rastreabilidade>'+ AllTrim(SB1->B1_COD) + '</Codigo_Rastreabilidade>' + ln
               cXml += '<Codigo_Fornecedor>'+ allTrim(_cCodEAN) + '</Codigo_Fornecedor>'+ ln
            elseif sz7->z7_origem=="A"
               cXml += '<NCM>'+allTrim(_cCodEAN)+'</NCM>'+ ln
               cXml += '<Codigo_Referencia_Produto>'+AllTrim(SB1->B1_COD)+'</Codigo_Referencia_Produto>'+ ln

            endif
            //-----------------------------------
            cXml += '</Item_Pdc>' + ln
         endIf
         dbselectarea("SZ8")
         dbSkip()
      EndDo
      cXml += '</Itens_Pdc>' + ln
   endif
   IF !( lSetCentury )
      __SetCentury("OFF")        
   EndIF
Return cXml
