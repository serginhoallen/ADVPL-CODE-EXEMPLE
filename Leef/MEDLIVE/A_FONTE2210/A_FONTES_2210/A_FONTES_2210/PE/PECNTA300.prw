//{IX} ================================================================================
//{IX} 000009 = user function cnta300
//{IX} 000175 = static function anvisa(pProd, pCli, pLoj)  // pesquisa preco anvisa
//{IX} ================================================================================
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "FWMVCDEF.CH"
// MACHADO 05/05/21
user function cnta300
   // Machado - Leef - 21/04/2020
   // Quando o modelo de dados possui vários componentes (por exemplo, vários FWFORMGRIDs),
   // a 3th posição do vetor trará o ID deste componente

   Local aParam     := PARAMIXB
   Local xRet       := .T.
   Local oObj       := ''
   Local cIdPonto   := ''
   Local cIdModel   := ''
   Local nLinha     := 0
   Local nQtdLinhas := 0
   Local cOper
   Local oModel
   Local oModelCNC
   Local cncclient
   Local cnclojacl
   local nlin
   Private cBitem
   Private pProd
   Private nBPrUniVen
   If aParam <> NIL
      oObj       := aParam[1]
      cIdPonto   := aParam[2]
      cIdModel   := aParam[3]
      cOper      := oObj:GetOperation()    //Armazena o tipo de operação que está sendo efetuada.
      If cIdPonto == 'MODELPRE'
         //Antes da alteração de qualquer campo do modelo.
         //Parâmetros Recebidos:
         //1     O        Objeto do formulário ou do modelo, conforme o caso
         //2     C        ID do local de execução do ponto de entrada
         //3     C        ID do formulário
         //Retorno: Requer um retorno lógico
      elseIf cIdPonto == 'MODELPOS'
         //Na validação total do modelo.
         //Parâmetros Recebidos:
         //1     O        Objeto do formulário ou do modelo, conforme o caso
         //2     C        ID do local de execução do ponto de entrada
         //3     C        ID do formulário
         //Retorno: Requer um retorno lógico
         xRet:=.t.
      elseIf cIdPonto == 'FORMPRE'
         //Antes da alteração de qualquer campo do formulário.
         //Parâmetros Recebidos:
         //1     O        Objeto do formulário ou do modelo, conforme o caso
         //2     C        ID do local de execução do ponto de entrada
         //3     C        ID do formulário
         //Retorno: Requer um retorno lógico
         xRet:=.t.
      ElseIf cIdPonto == 'FORMPOS'
         //Na validação total do formulário.
         //Parâmetros Recebidos:
         //1     O        Objeto do formulário ou do modelo, conforme o caso
         //2     C        ID do local de execução do ponto de entrada
         //3     C        ID do formulário
         //Retorno: Requer um retorno lógico
         xRet:=.t.
         if cIdModel='CNBDETAIL'
            // obtem dados do cliente
            oModel  := FWModelActive()
            oModelCNC:= oModel:GetModel("CNCDETAIL")
            cncclient:= oModelCNC:GetValue("CNC_CLIENT")
            cnclojacl:= oModelCNC:GetValue("CNC_LOJACL")
            // grid de itens. percorre e avalia
            nQtdLinhas := oObj:GetQtdLine()
            nLinha     := oObj:nLine  // ou GetLine()
            for nlin:=1 to nQtdLinhas
               oObj:GoLine(nLin)
               cnbitem  :=oObj:GetValue("CNB_ITEM")
               cnbprodut:=oObj:GetValue("CNB_PRODUT")
               cnbvlunit:=oObj:GetValue("CNB_VLUNIT")
               prcanvisa:=u_anvisa(cnbprodut, cncclient, cnclojacl)
               If cnbvlunit>prcanvisa
                  msgalert("Produto :"+cnbprodut+CRLF+"Máximo : "+transform(prcanvisa,"@E 999,999.99"),"Preço acima da ANVISA na linha "+str(nlin))
                  xRet:=.f.
               endif
            next
            // reposiciona na linha
            oObj:GoLine(nLinha)
            //Retirando solicitação de senha CH64048
            //if !xRet
               // pede senha
              // cBitem     := cnbitem
               //pProd      := cnbprodut
               //nBPrUniVen := cnbvlunit
               //xRet:=u_PrcEsp(.t.) // chama pedindo retorno logico.
            //endif
         endif
      ElseIf cIdPonto == 'FORMLINEPRE'
         //Antes da alteração da linha do formulário FWFORMGRID.
         //Parâmetros Recebidos:
         //1     O        Objeto do formulário ou do modelo, conforme o caso
         //2     C        ID do local de execução do ponto de entrada
         //3     C        ID do formulário
         //4     N        Número da Linha da FWFORMGRID
         //5     C        Ação da FWFORMGRID
         //6     C        Id do campo
         //Retorno: Requer um retorno lógico
         nQtdLinhas := oObj:GetQtdLine()
         nLinha     := oObj:nLine
         If aParam[5] == 'DELETE'   // ou cOper==5
            // tratamento
         EndIf
         xRet:=.t.
      ElseIf cIdPonto == 'FORMLINEPOS'
         //Na validação total da linha do formulário FWFORMGRID.
         //Parâmetros Recebidos:
         //1     O        Objeto do formulário ou do modelo, conforme o caso
         //2     C        ID do local de execução do ponto de entrada
         //3     C        ID do formulário
         //4     N        Número da Linha da FWFORMGRID
         //Retorno: Requer um retorno lógico
         nQtdLinhas := oObj:GetQtdLine()
         nLinha     := oObj:nLine
         xRet:=.t.
      ElseIf cIdPonto == 'MODELCOMMITTTS'
         //Após a gravação total do modelo e dentro da transação.
         //Parâmetros Recebidos:
         //1     O        Objeto do formulário ou do modelo, conforme o caso
         //2     C        ID do local de execução do ponto de entrada
         //3     C        ID do formulário
         //Retorno: Não espera retorno
      ElseIf cIdPonto == 'MODELCOMMITNTTS'
         //Após a gravação total do modelo e fora da transação.
         //Parâmetros Recebidos:
         //1     O        Objeto do formulário ou do modelo, conforme o caso
         //2     C        ID do local de execução do ponto de entrada
         //3     C        ID do formulário
         //Retorno: Não espera retorno
      ElseIf cIdPonto == 'FORMCOMMITTTSPRE'
         //Antes da gravação da tabela do formulário.
         //Parâmetros Recebidos:
         //1     O        Objeto do formulário ou do modelo, conforme o caso
         //2     C        ID do local de execução do ponto de entrada
         //3     C        ID do formulário
         //4     L        Se .T. indica novo registro (Inclusão) se .F. registro já existente (Alteração / Exclusão)
         //Retorno: Não espera retorno
      ElseIf cIdPonto == 'FORMCOMMITTTSPOS'
         //Após a gravação da tabela do formulário.
         //Parâmetros Recebidos:
         //1     O        Objeto do formulário ou do modelo, conforme o caso
         //2     C        ID do local de execução do ponto de entrada
         //3     C        ID do formulário
         //4     L        Se .T. indica novo registro (Inclusão) se .F. registro já existente (Alteração / Exclusão)
         //Retorno: Não espera retorno
      ElseIf cIdPonto == 'MODELCANCEL'
         //No cancelamento do botão.
         //Parâmetros Recebidos:
         //1     O        Objeto do formulário ou do modelo, conforme o caso
         //2     C        ID do local de execução do ponto de entrada
         //3     C        ID do formulário
         //Retorno: Requer um retorno lógico
         xRet:=.t.
      ElseIf cIdPonto == 'BUTTONBAR'
         //Para a inclusão de botões na ControlBar.
         //Para criar os botões deve-se retornar um array bi-dimensional com a seguinte estrutura de cada item:
         //1     C        Titulo para o botão
         //2     C        Nome do Bitmap para exibição
         //3     B        CodeBlock a ser executado
         //4     C        ToolTip (Opcional)
         //Parâmetros Recebidos:
         //1     O        Objeto do formulário ou do modelo, conforme o caso
         //2     C        ID do local de execução do ponto de entrada
         //3     C        ID do formulário
         //Retorno: Requer um array de retorno com estrutura pré definida
         //xRet := {{'Outros2', 'OUTROS2', {||Alert('Para Chamada de Funções Personalizadas')},'Outros2'}}
         If !INCLUI   // medlive
            xRet := { {'Consorciados', 'Consorciados', { || U_FB203FAT('CNC',CN9->CN9_NUMERO,4)} } }   // LEEF - MACHADO - CH 59575 - 18/03/2022 AJUSTADO PARA USAR A TABELA CNC NO LUGAR DA ZA2.
         EndIf
      EndIf
   EndIf
Return xRet
//*****************************************************************
user function anvisa(pProd, pCli, pLoj)  // pesquisa preco anvisa
   // Machado - Leef - 21/04/20
   local nBPrAnv  :=999999.99
   local areaanv  :=getarea()
   local filsa1   :=xfilial("SA1")
   local filsb1   :=xfilial("SB1")
   local filz07   :=xfilial("Z07")
   local MVESTICM := getmv("MV_ESTICM")   // ALIQUOTAS DE ICM POR UF
   local npericm  := '18'
   Local ehmedic  := .f.
   local ehonco   := .f.
   local b1conv   := 0
   local cCpoAnv  := "Z07_PF18"
   local msdeson :=""
   // posiciona no produto
   dbSelectArea( "SB1" )
   dbSetOrder( 1 )
   dbSeek(filSb1+ pProd)

	//  ehmedic:=(sb1->b1_tipo $ "ME|SA" ) Solicitação renata 14/04/2022 vou forçar passar todos
	ehmedic:=.T.
	///ehonco :=(sb1->b1_tipo=="ON") Solicitação renata 14/04/2022 
    ehonco:=.T.
   //ehonco
   b1conv :=sb1->b1_ediconv
   // posiciona no cliente
   dbSelectArea( "SA1" )
   dbSetOrder( 1 )
   dbSeek(filSA1 + pCli+ pLoj )
   a1clasven:=SA1->A1_CLASVEN
   //trecho usado até 14/03/23
   //if AllTrim(SA1->A1_EST) $"RO"
   //   nPerIcm := "17.5"  //  (machado/renata 04/01/21 - chumbado cfe intrução Eduardo pro Skype)
   //ElseIf AllTrim(SA1->A1_EST) $ "AL/PI/RJ"
	//	If AllTrim(SA1->A1_EST) == "RJ"
	//		nPerIcm := "20"
	//	Else 
	//		nPericm := "18"
	//	EndIf      
   //else 
   //   nPerIcm  := SubsTR(MVESTICM,AT(SA1->A1_EST,MVESTICM)+2,2)
   //endif
   //------------------------------------------------
   //trecho usado a partir de 14/03/23 cfe instruções da Renata
   nPerIcm  := SubsTR(MVESTICM,AT(SA1->A1_EST,MVESTICM)+2,2)
   If AllTrim(SA1->A1_EST) $ "AL/PI/RJ"
		If AllTrim(SA1->A1_EST) == "RJ"
			nPerIcm := str(val(nPerIcm)+2,2,0)
		//Else 
		//	nPericm := str(val(nPerIcm)+1,2,0) removido por Machado/Renata em 18/08/23 acesso remoto;.
		EndIf      
   endif
   //
   //******************************************************************
   // regras de desoneração cfe Renata 06/07/20 e posteriores
   If SA1->A1_EST == "SP" .And. Alltrim(SB1->B1_GRTRIB) $"001/003" .And. Alltrim(SA1->A1_GRPTRIB) !='003'
		msdeson := "Medicamento desonerado de ICMS"
	elseif AllTrim(SB1->B1_GRTRIB)$"003/001"
		msdeson:="Medicamento desonerado de ICMS"
	elseif alltrim(sa1->A1_GRPTRIB)=='003' .and. alltrim(sb1->B1_GRTRIB)$"005/006/009/010/073/074/077/078"
		msdeson:="Venda IOP"
	//elseif alltrim(sa1->A1_GRPTRIB)=='002' .and. alltrim(sb1->B1_GRTRIB)$"004,005,006,007,008,009,010,011,072,073,074,075,076,077,078,079" ate 14/03/23
   elseif alltrim(sa1->A1_GRPTRIB)=='002' .and. sa1->a1_est==SM0->M0_ESTENT .and. alltrim(sb1->B1_GRTRIB)$"004,005,006,007,008,009,010,011,072,073,074,075,076,077,078,079"
		msdeson:="Venda "+SM0->M0_ESTENT+" COMPETITIVO"
	endif
   //******************************************************************
   if empty(msdeson)
      IF nPericm=="17"
         cCpoAnv:= "Z07_PF17"
      ELSEIF nPericm=="17.5"
         cCpoAnv:= "Z07_PF175"   
      ELSEIF nPericm=="18"
         cCpoAnv:= "Z07_PF18"
      ELSEIF nPericm=="12"
         cCpoAnv:= "Z07_PF12"
      ELSEIF nPericm=="19"
         cCpoAnv:= "Z07_PF19"   
      ELSEIF nPericm=="20"
         cCpoAnv:= "Z07_PF20"
      ELSEIF nPericm=="21"
         cCpoAnv:= "Z07_PF21"   
      ELSEIF nPericm=="22"
         cCpoAnv:= "Z07_PF22"   
      ELSE
         if !IsBlind()
            MSGALERT("ALIQUOTA DESCONHECIDA CLIENTE "+pCli, "ERRO GRAVE")
         endif   
      endif
   else
      cCpoAnv:= "Z07_PF00"
   endif
   if (ehmedic .or. ehonco) .and. !empty(cCpoAnv)
      // só usa anvisa se for medicamento.
      IF EMPTY(sb1->b1_codgtin)
         //MSGALERT("PRODUTO SEM CODIGO DE BARRAS: "+sb1->b1_cod, "SEM TABELA ANVISA")
         nBPrAnv:=999999.99
      else
         dbselectarea("Z07")
         dbsetorder(1)
         dbseek(filZ07+alltrim(sb1->b1_codgtin))
         if found()
            nBPrAnv:=&(Z07->(cCpoAnv))/b1conv
            //
            if nBPrAnv==0 .and. cCpoAnv$",Z07_PF19,Z07_PF21,Z07_PF22" 
               // campos novos criados em 14/03/23 - tratamento provisorio ate que os novos campos estejam populados.
               cCpoAnv:= "Z07_PF18"
               nBPrAnv:=&(Z07->(cCpoAnv))/b1conv
            endif
				//
         else
            dbsetorder(2)
            dbseek(filZ07+alltrim(sb1->b1_codgtin))
            if found()
               nBPrAnv:=&(Z07->(cCpoAnv))/b1conv
               // Ajuste FHELFER 18/03/2021 - Produtos isentos porém cliente do estado de SP (Tributa)
               if (nbPrAnv == 0 .And. SA1->A1_EST == "SP") 
            //      nbPrAnv:= (Z07->Z07_PF00/0.82)/b1conv
               EndIf
            else
               //MSGALERT("PRODUTO SEM ANVISA: "+sb1->b1_cod, "SEM TABELA ANVISA")
               nBPrAnv:=999999.99
            endif
         endif
      ENDIF
   endif
   restarea(areaanv)
return nBPrAnv
//*****************************************************************
