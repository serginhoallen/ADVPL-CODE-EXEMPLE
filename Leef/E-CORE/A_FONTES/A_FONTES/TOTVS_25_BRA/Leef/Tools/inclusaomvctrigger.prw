ser function presa2(ccnpj, pNome, pCep, pNumAux, pInscr, pTel)
   // leef - machado ch 56457 tarefa 20826 - 21/01/22
   // inclui cadastro de fornecedor com dados basicos
   local prearea:=getarea()
   local filsa2 :=xfilial("SA2")
   local atrigg :={"A2_TIPO","A2_CGC","A2_CEP","A2_NUM_AUX","A2_NOME","A2_PAIS"}
   local nt     :=0
   local oModel
   local lIsBlind:=IsBlind()
   local ma2_cgc
   local ma2_tipo
   local ma2_nome
   local ma2_cep 
   local ma2_num_aux
   local ma2_inscr 
   local ma2_tel   
   local ma2_email 
   local ma2_nreduz
   local ma2_cod   
   local ma2_loja  
   local ma2_end   
   local ma2_bairro
   local ma2_est   
   local ma2_cod_mun
   local ma2_mun    
   // outros gatilhos : "A2_BANCO",,,"A2_CODFAV","A2_CODMUN","A2_DTAVA","A2_EMAIL","A2_EMAIL2","A2_EST",;
   //"A2_FILIAL","A2_ID_FBFN","A2_LOJFAV",,,,"A2_REPR_BA","A2_REPR_EM","A2_TIPAWB",;
   dbselectarea("SA2")
   dbSetOrder(3) // A2_FILIAL + A2_CGC
   dbSeek(filsa2+ cCnpj )
   if !found()
      conout('[TRSF006] Incluindo novo fornecedor CNPJ '+ccnpj)
      oModel := FWLoadModel('MATA020')
      oModel:SetOperation(3)  // inclusao
      oModel:Activate()
      //Cabeçalho
      m->a2_tipo   :=if(len(ccnpj)==14,"J","F")
      m->a2_cgc    :=ccnpj
      m->a2_email  :='sememail@afec.com.br'
      //
      m->a2_nome   :=pNome
      m->a2_nreduz :=left(pNome,20)
      m->a2_cep    :=pCep
      m->a2_num_aux:=pNumAux
      m->a2_inscr  :=pInscr
      m->a2_tel    :=pTel
      //
      for nt:=1 to len(atrigg)
         If ExistTrigger(atrigg[nt])
            RunTrigger(1,nil,nil,,atrigg[nt])
         Endif
      next
      //
      ma2_cgc       :=m->a2_cgc    
      ma2_tipo      :=m->a2_tipo   
      ma2_nome      :=m->a2_nome   
      ma2_cep       :=m->a2_cep    
      ma2_num_aux   :=m->a2_num_aux
      ma2_inscr     :=m->a2_inscr  
      ma2_tel       :=m->a2_tel    
      ma2_email     :=m->a2_email  
      ma2_nreduz    :=m->a2_nreduz 
      ma2_cod       :=m->a2_cod    
      ma2_loja      :=m->a2_loja   
      ma2_end       :=m->a2_end    
      ma2_bairro    :=m->a2_bairro 
      ma2_est       :=m->a2_est    
      ma2_cod_mun   :=m->a2_cod_mun
      ma2_mun       :=m->a2_mun    
 	   //
      oModel:SetValue('SA2MASTER','A2_COD'    ,ma2_cod    )
      oModel:SetValue('SA2MASTER','A2_LOJA'   ,ma2_loja   )
      oModel:SetValue('SA2MASTER',"A2_NOME"   ,ma2_nome   )
      oModel:SetValue('SA2MASTER','A2_END'    ,ma2_end    )
      oModel:SetValue('SA2MASTER','A2_BAIRRO' ,ma2_bairro )
      oModel:SetValue('SA2MASTER','A2_EST'    ,ma2_est    )
      oModel:SetValue('SA2MASTER','A2_COD_MUN',ma2_cod_mun)
      oModel:SetValue('SA2MASTER','A2_MUN'    ,ma2_mun    )
      oModel:SetValue('SA2MASTER',"A2_TIPO"   ,ma2_tipo   )
      oModel:SetValue('SA2MASTER',"A2_CGC"    ,ma2_cgc    )
      //
      oModel:SetValue('SA2MASTER',"A2_CEP"    ,ma2_cep    )
      oModel:SetValue('SA2MASTER',"A2_NUM_AUX",ma2_num_aux)
      oModel:SetValue('SA2MASTER',"A2_INSCR"  ,ma2_inscr  )
      oModel:SetValue('SA2MASTER',"A2_TEL"    ,ma2_tel    )
      oModel:SetValue('SA2MASTER',"A2_EMAIL"  ,ma2_email  )
      oModel:SetValue('SA2MASTER','A2_NREDUZ' ,ma2_nreduz )
      If (lvld:=oModel:VldData())
         oModel:CommitData()
      Endif
      if !lvld
         // Se os dados não foram validados obtemos a descrição do erro para gerar LOG ou mensagem de aviso
         aErro := oModel:GetErrorMessage()
         // A estrutura do vetor com erro é:
         // [1] identificador (ID) do formulário de origem
         // [2] identificador (ID) do campo de origem
         // [3] identificador (ID) do formulário de erro
         // [4] identificador (ID) do campo de erro
         // [5] identificador (ID) do erro
         // [6] mensagem do erro
         // [7] mensagem da solução
         // [8] Valor atribuído
         // [9] Valor anterior
         if lIsBlind
            conout( "Id do formulário de origem:" + ' [' + AllToChar( aErro[1] ) +']' )
            conout( "Id do campo de origem: " + ' [' + AllToChar( aErro[2] ) +']' )
            conout( "Id do formulário de erro: " + ' [' + AllToChar( aErro[3] ) +']' )
            conout( "Id do campo de erro: " + ' [' + AllToChar( aErro[4] ) +']' )
            conout( "Id do erro: " + ' [' + AllToChar( aErro[5] ) +']' )
            conout( "Mensagem do erro: " + ' [' + AllToChar( aErro[6] ) +']' )
            conout( "Mensagem da solução: " + ' [' + AllToChar( aErro[7] ) +']' )
            conout( "Valor atribuído: " + ' [' + AllToChar( aErro[8] ) +']' )
            conout( "Valor anterior: " + ' [' + AllToChar( aErro[9] ) +']' )
         else
            AutoGrLog( "Id do formulário de origem:" + ' [' + AllToChar( aErro[1] ) +']' )
            AutoGrLog( "Id do campo de origem: " + ' [' + AllToChar( aErro[2] ) +']' )
            AutoGrLog( "Id do formulário de erro: " + ' [' + AllToChar( aErro[3] ) +']' )
            AutoGrLog( "Id do campo de erro: " + ' [' + AllToChar( aErro[4] ) +']' )
            AutoGrLog( "Id do erro: " + ' [' + AllToChar( aErro[5] ) +']' )
            AutoGrLog( "Mensagem do erro: " + ' [' + AllToChar( aErro[6] ) +']' )
            AutoGrLog( "Mensagem da solução: " + ' [' + AllToChar( aErro[7] ) +']' )
            AutoGrLog( "Valor atribuído: " + ' [' + AllToChar( aErro[8] ) +']' )
            AutoGrLog( "Valor anterior: " + ' [' + AllToChar( aErro[9] ) +']' )
            MostraErro()
         endif   
      else
         if lIsBlind
            alert("Novo Cadastro Incluido Com Sucesso!")   
         else
            conout('[TRSF006] Incluido Com Sucesso!')
         endif   
      endif
      oModel:DeActivate()
      oModel:Destroy()
   ENDIF
   restarea(prearea)
RETURN
//**************************************
