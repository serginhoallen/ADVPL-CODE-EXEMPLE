#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 24/07/00

User Function dav002()        // incluido pelo assistente de conversao do AP5 IDE em 24/07/00

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("AROTINA,cCadastro,")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ MIN014   ³ Autor ³ Alteracao NR. CHEQUE  ³ Data ³ 01/04/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Esse programa altera o numero do cheque para impressao     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para a MINERVA-DIMAX                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Arquivos  ³ SEF-SE5-SE2                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

cCadastro := "Manutenção Cadastro de Cheques"
aRotina   := { { "Pesquisar" ,     "AxPesqui"    , 0 , 1},;
             { "Liberar Cheque",   "U_libera()"  , 0 , 2},;
             { "Troca Numero",     "U_troca()"   , 0 , 3},;
             { "Exc.Cancelados",   "U_excluir()" , 0 , 4}}

MarkBrowse("SEF",,"SEF->EF_IMPRESS",)
Return(nil)        

                                                    
User Function libera()
If EF_IMPRESS # " "
	@ 96,42 TO 323,505 DIALOG oDlg1 TITLE "Liberação para Re-Impressão"
	@ 8,10 TO 84,222
	@ 91,168 BMPBUTTON TYPE 1 ACTION Oklibera()
	@ 91,196 BMPBUTTON TYPE 2 ACTION Close(oDlg1)
	@ 23,14  say "Cheque NR. "
	@ 33,14  say "Beneficiario:" 
	@ 43,14  say "Historico   :" 
	@ 53,14  say "Valor       :" 
	@ 23,46  say SEF->EF_NUM                              
	@ 33,46  say SEF->EF_BENEF                            
	@ 43,46  say SEF->EF_HIST                             
	@ 53,46  say SEF->EF_VALOR pict "@E 999,999,999.99"   
	ACTIVATE DIALOG oDlg1 CENTERED
	Return
Else
	MsgBox ("Este cheque ja encontra-se liberado para impressao","Atençao","ALERT")
EndIf
Return

User Function troca()
//---------------------
M->EF_NOVO    := SEF->EF_NUM
M->EF_NUM     := SEF->EF_NUM
M->EF_BANCO   := SEF->EF_BANCO
M->EF_AGENCIA := SEF->EF_AGENCIA
M->EF_CONTA   := SEF->EF_CONTA

@ 96,42 TO 323,505 DIALOG oDlg1 TITLE "Troca de numeracao do cheque"
@ 8,10 TO 84,222
@ 91,168 BMPBUTTON TYPE 1 ACTION Oktroca()
@ 91,196 BMPBUTTON TYPE 2 ACTION Close(oDlg1)
@ 23,14  say "Cheque NR. "
@ 33,14  say "Beneficiario:" 
@ 43,14  say "Historico   :" 
@ 53,14  say "Valor       :" 
@ 23,46  get M->EF_NOVO                          
//	@ 23,46  say SEF->EF_NUM                              
@ 33,46  say SEF->EF_BENEF                            
@ 43,46  say SEF->EF_HIST                             
@ 53,46  say SEF->EF_VALOR pict "@E 999,999,999.99"   
ACTIVATE DIALOG oDlg1 CENTERED
Return

User Function excluir()
***********************
@ 96,42 TO 323,505 DIALOG oDlg3 TITLE "Escluir cheques cancelados"
@ 8,10 TO 84,222
@ 91,168 BMPBUTTON TYPE 1 ACTION OkExcluir()
@ 91,196 BMPBUTTON TYPE 2 ACTION Close(oDlg3)
@ 23,14  say "Cheque NR. "
@ 33,14  say "Beneficiario:" 
@ 43,14  say "Historico   :" 
@ 53,14  say "Valor       :" 
@ 23,46  say SEF->EF_NUM                              
@ 33,46  say SEF->EF_BENEF                            
@ 43,46  say SEF->EF_HIST                             
@ 53,46  say SEF->EF_VALOR pict "@E 999,999,999.99"   
ACTIVATE DIALOG oDlg3 CENTERED
Return

Static Function OkExcluir()
***************************
if SEF->EF_IMPRESS==[C]
   RecLock("SEF")
   SEF->(DbDelete())
   MsUnLOck("SEF")
endif

Return
                          

Static Function OKlibera() 
**************************
RecLock("SEF")
SEF->EF_IMPRESS := " "
MsUnLock("SEF")                          
Close(oDlg1)        
return 


Static Function OKtroca()
*************************
nRegSEF := SEF->(recNo())
SEF->(dbSetOrder(1)) // banco+agencia+conta+cheque
if SEF->(dbSeek(xFilial("SEF")+M->EF_BANCO+M->EF_AGENCIA+M->EF_CONTA+M->EF_NOVO))
    MsgBox ("Este numero de cheque ja encontra-se cadastrado","Atençao","ALERT")
    SEF->(dbGoto(nRegSEF))
    return 
endif

SEF->(dbSetOrder(1))
while SEF->(dbSeek(xFilial("SEF")+M->EF_BANCO+M->EF_AGENCIA+M->EF_CONTA+M->EF_NUM))

   RecLock("SEF")
   SEF->EF_NUM := M->EF_NOVO
   MsUnLock("SEF")

   if !Empty(SEF->EF_TITULO)
      SE2->(dbSetOrder(1))

      SE2->(dbSeek(xFilial("SE2")+SEF->EF_PREFIXO+SEF->EF_TITULO+SEF->EF_PARCELA))

      RecLock("SE2")
      SE2->E2_NUMBCO:= M->EF_NOVO
      MsUnLock("SE2")
   endif

end

SE5->(dbSetOrder(8))

while SE5->(dbSeek(xFilial("SE5")+M->EF_BANCO+M->EF_AGENCIA+M->EF_CONTA+M->EF_NUM))

   RecLock("SE5")
   SE5->E5_NUMCHEQ := M->EF_NOVO
   MsUnLock("SE5")
end
SEF->(dbGoto(nRegSEF))
Close(oDlg1)        
Return
