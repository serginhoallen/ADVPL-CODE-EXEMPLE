#include"protheus.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MA080VLD³ Autor ³ Elaine Ballico       ³ Data ³ 08/10/2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ponto de Entrada para consistencias antes de gravar a TES ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

user function MA080Vld ()
	local _lRet := .T.
    local _Usuario := PswRet(1) [1, 2]
    
        dbSelectArea("SF4")
        dbSetOrder(1)    
        DbSeek(M->F4_FILIAL + M->F4_CODIGO) 
        
        if !EOF() //Existir TES
           dbSelectArea("SX3")
           dbSetOrder(1)    
           DbSeek("SF4",.F.)

           while (!EOF() .and. X3_ARQUIVO = "SF4")
             _cCampo := X3_CAMPO 
                                                                                
             if M->&(_cCampo) <> SF4->&(_cCampo)   
             	//20130222 - Desativada, pois está com erro. É preciso testar o tipo do campo e transformar em caracter M->&(_cCampo)
                _log("Usuario "+ _Usuario + " - TES: " + ALLTRIM(M->F4_CODIGO) +" - Data: " + dtoc(dDatabase)  + " - Hora: "+ time()  +" campo "+ _cCampo + " de "+CvalToChar(SF4->&(_cCampo)) + " para "+ CvalToChar(M->&(_cCampo)))
             endif
             dbSelectArea("SX3")  
             dbskip()
           enddo        
        endif
return _lRet       


Static Function _Log(_sTexto)

   Local _nHdl    := 0
   Local _sArqLog := "\logs\TESalt.log"
                                                                                                              
   If file (_sArqLog)
      _nHdl = fOpen(_sArqLog, 1)
   Else
      _nHdl = fCreate(_sArqLog, 0)
   Endif
                               
   fSeek(_nHdl, 0, 2)      // Encontra final do arquivo
   fWrite(_nHdl, _sTexto + chr (13) + chr (10))
   fClose(_nHdl)
                              
Return

