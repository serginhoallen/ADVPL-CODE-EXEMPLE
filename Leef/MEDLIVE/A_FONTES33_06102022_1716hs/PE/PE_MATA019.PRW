#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'

User Function MATA019
   // -----------------------------------------------
   // Leef - Machado - 10/01/20
   // inclui opcao no menu do MATA019
   // -----------------------------------------------
   Local aParam := PARAMIXB
   if aParam[2]=='BUTTONBAR'
      RETURN {{"Gera Filiais", "", {||u_FillSbz()},""}}
   endif   
Return .T.
USER FUNCTION FILLSBZ
   // -----------------------------------------------
   // Leef - Machado - 10/01/20
   // inclui dados de SB1 para SBZ para todas filiais
   // chamado do menu de MATA019
   // -----------------------------------------------
   local area019:=getarea()
   local naotem
   local cposb1
   local cposbz   
   local f    
   local nlin
   local emptycols
   local filSB1:=xFilial("SB1")
   Local nOperation   := MODEL_OPERATION_INSERT
   if !empty(filSB1)
      msgAlert("Será Gerado Apenas Para Filial Corrente","Cadastro de Produtos Exclusivo")
   endif   
   oModel:=FWModelActive()
   //oModel:SetOperation(nOperation) // Inclusão
   oSBZ  :=oModel:GetModel("SBZDETAIL")
   // campos SBZ que nao tem no SB1 ou que nao devem ser informados
   naotem:={"BZ_COD","BZ_CTRWMS","BZ_DTINCLU","BZ_FCIPRV","BZ_HABDIF","BZ_LOCALI2"}  // campos que nao tem na sb1
   // inclui outros campos nao usados de SBZ
   dbselectarea("SX3")
   dbsetorder(1)  // ALIAS
   dbseek("SBZ")
   do while !eof() .and. sx3->x3_arquivo=="SBZ"
      If !X3Uso(SX3->X3_USADO) .or. cNivel < SX3->X3_NIVEL
         aadd(naotem, alltrim(sx3->x3_campo))
      endif
      dbskip()
   enddo
   // posiciona o SM0
   dbselectarea("SM0")
   dbgotop()
   if !empty(filSB1)
      do while !eof()
         if alltrim(sm0->m0_codfil)==cFilAnt
            exit
         endif
         dbskip()
       enddo     
   endif   
   nlin:=1
   emptycols:=Osbz:aCols[nlin]
   do while !eof()
      Osbz:aCols[nlin][1]  :=sm0->m0_codfil
      for f:=2 to len(oSBZ:aHeader)-1
         cposbz:=oSBZ:Aheader[f][2]
         if ascan(naotem,cposbz)==0
            cposb1:=&("SB1->B1_"+alltrim(SUBSTR(cposbz,4,10)))
            oModel:SetValue("SBZDETAIL", CPOSBZ,  CPOSB1)
            //Osbz:aCols[nlin][f]:=cposb1
         endif
      next
      if !empty(filSB1)
         exit  // somente para filial atual
      endif      
      dbselectarea("SM0")
      dbskip()
      if !eof()
         //aadd(osbz:aCols,emptycols)
         
         nlin:=nlin+1
         If oModel:AddLine() == nLin
            // Segue a função
            alert("incluiu com sucesso")
            Osbz:SetLine(nlin)
         EndIf
      endif          
   enddo
   // reposiciona o SM0
   dbselectarea("SM0")
   dbgotop()
   if !empty(filSB1)
      do while !eof()
         if alltrim(sm0->m0_codfil)==cFilAnt
            exit
         endif
         dbskip()
       enddo     
   endif   
   restarea(area019)
   MSGALERT("Confirme os campos FILIAL utilizando o F3 para validar a linha","Dica Importante")
RETURN .T.