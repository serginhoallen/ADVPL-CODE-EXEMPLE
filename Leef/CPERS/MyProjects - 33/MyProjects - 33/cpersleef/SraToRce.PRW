User function SraToRce(pCodigo)   // parametro pcodigo é o RCE_CODIGO para posicionar o registro, não é obrigatorio.   local 
sraArea  :=getarea()
dbselectarea("RCE")
dbsetorder(1) // filial+codigo
dbgotop()     // poe no inicio, se tiver apenas 1, posiciona nele, se tiver vazio, fica em eof()            
if !empty(pCodigo)               
dbseek(xFilial("RCE")+pCodigo)            
endif                 
if !eof()   // so tenta gravar se estiver corretamente posicionado pra nao dar erro                        
reclock("RCE",.f.)
RCE->RCE_PERAN  := SRA->RA_PTRIENI                         
msunlock()            
endif        
restarea(sraArea)  // restaura área de trabalho.return .t.