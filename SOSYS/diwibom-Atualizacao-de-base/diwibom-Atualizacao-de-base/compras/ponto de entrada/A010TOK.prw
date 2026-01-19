#include"protheus.ch"

//Ponto-de-Entrada: A010TOK - Validação para inclusão ou alteração do Produto

User Function A010TOK()
Local lExecuta := .T.// Validações do usuário para inclusão ou alteração do produto
local _Usuario := PswRet(1) [1, 2]
    
        dbSelectArea("SB1")
        dbSetOrder(1)    
        DbSeek(M->B1_FILIAL + M->B1_COD) 
        
        if !EOF() 
           dbSelectArea("SX3")
           dbSetOrder(1)    
           DbSeek("SB1",.F.)

           while (!EOF() .and. X3_ARQUIVO = "SB1")
             _cCampo := X3_CAMPO 
             If  X3USO(X3_USADO)                                                             
	             if M->&(_cCampo) <> SB1->&(_cCampo)   
	                _Log("Usuario "+ _Usuario + " - Produto: " + ALLTRIM(M->B1_COD) + "-" +ALLTRIM(M->B1_DESC)+" - Data: " + dtoc(dDatabase)  + " - Hora: "+ time()  +" campo "+ _cCampo + " de "+CvalToChar(SB1->&(_cCampo)) + " para "+ CvalToChar(M->&(_cCampo)))
	             endif
             Endif
             dbSelectArea("SX3")  
             dbskip()
           enddo        
        endif

Return (lExecuta)  

Static Function _Log(_sTexto)

   Local _nHdl    := 0
   Local _sArqLog := "\logs\SB1ALT.log"
                                                                                                              
   If file (_sArqLog)
      _nHdl = fOpen(_sArqLog, 1)
   Else
      _nHdl = fCreate(_sArqLog, 0)
   Endif
                               
   fSeek(_nHdl, 0, 2)      // Encontra final do arquivo
   fWrite(_nHdl, _sTexto + chr (13) + chr (10))
   fClose(_nHdl)
                              
Return