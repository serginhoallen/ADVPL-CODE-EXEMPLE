user function crma980
   //Quando o modelo de dados possui vários componentes (por exemplo, vários FWFORMGRIDs), 
   //a 3th posição do vetor trará o ID deste componente
   Local aParam     := PARAMIXB
   Local xRet       := .T.
   Local oObj       := ''
   Local cIdPonto   := ''
   Local cIdModel   := ''
   Local nLinha     := 0
   Local nQtdLinhas := 0
   Local cMsg       := ''
   Local cOper
   If aParam <> NIL
      oObj       := aParam[1]
      cIdPonto   := aParam[2]
      cIdModel   := aParam[3]
      cOper      := oObj:GetOperation()    //Armazena o tipo de operação que está sendo efetuada.    
      If cIdPonto == 'MENUDEF'
         xRet := {}
         //adiiona retorno a função  // nao ta funcionando.
         aadd(xRet,{ "Documento x Clientes"   ,'U_fb001FAT("C")' ,0,2})
      elseIf cIdPonto == "MODELVLDACTIVE"
         nOper := oObj:nOperation
         //Pré configurações do Modelo de Dados
      ELSEIf cIdPonto == 'MODELPRE'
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
         xRet:=.t.
      ElseIf cIdPonto == 'FORMLINEPOS'
         //Na validação total da linha do formulário FWFORMGRID.
         //Parâmetros Recebidos:
         //1     O        Objeto do formulário ou do modelo, conforme o caso
         //2     C        ID do local de execução do ponto de entrada
         //3     C        ID do formulário
         //4     N        Número da Linha da FWFORMGRID
         //Retorno: Requer um retorno lógico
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
         xRet:={}
         aadd(xRet,{ "Documento x Clientes","Documento x Clientes"   ,{||U_fb001FAT("C")} ,"Documento x Clientes"})
      EndIf
   EndIf
Return xRet
