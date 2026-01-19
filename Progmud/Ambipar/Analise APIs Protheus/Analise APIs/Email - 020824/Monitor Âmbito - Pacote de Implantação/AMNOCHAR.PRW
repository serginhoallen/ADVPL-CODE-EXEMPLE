#include 'protheus.ch'
#include 'parmtype.ch'

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} AMNOCHAR

Retira caracteres especiais.

@author    Joaquim Novaes Jr
@version   12
@since     04/05/2021
/*/
//------------------------------------------------------------------------------------------

User Function AMNOCHAR(cString,lUpper)
Local cDesc := cString

cDesc := StrTran(cDesc,"Ã‰","E")
cDesc := StrTran(cDesc,"A‡","C")
cDesc := StrTran(cDesc,"Ã‡","C")
cDesc := strtran(cDesc,"Á","A")
cDesc := strtran(cDesc,"á","a")
cDesc := strtran(cDesc,"À","A")
cDesc := strtran(cDesc,"à","a")
cDesc := strtran(cDesc,"Ã","A")
cDesc := strtran(cDesc,"ã","a")
cDesc := strtran(cDesc,"Â","A")
cDesc := strtran(cDesc,"â","a")
cDesc := strtran(cDesc,"Ä","A")
cDesc := strtran(cDesc,"ä","a")

cDesc := strtran(cDesc,"É","E")
cDesc := strtran(cDesc,"é","e")
cDesc := strtran(cDesc,"È","E")
cDesc := strtran(cDesc,"è","e")
cDesc := strtran(cDesc,"Ê","E")
cDesc := strtran(cDesc,"ê","e")
cDesc := strtran(cDesc,"Ë","E")
cDesc := strtran(cDesc,"ë","e")

cDesc := strtran(cDesc,"Í","I")
cDesc := strtran(cDesc,"í","i")
cDesc := strtran(cDesc,"Ì","I")
cDesc := strtran(cDesc,"ì","i")
cDesc := strtran(cDesc,"Î","I")
cDesc := strtran(cDesc,"î","i")
cDesc := strtran(cDesc,"Ï","I")
cDesc := strtran(cDesc,"ï","i")

cDesc := strtran(cDesc,"Ó","O")
cDesc := strtran(cDesc,"ó","o")
cDesc := strtran(cDesc,"Ò","O")
cDesc := strtran(cDesc,"ò","o")
cDesc := strtran(cDesc,"Õ","O")
cDesc := strtran(cDesc,"õ","o")
cDesc := strtran(cDesc,"Ô","O")
cDesc := strtran(cDesc,"ô","o")
cDesc := strtran(cDesc,"Ö","O")
cDesc := strtran(cDesc,"ö","o")

cDesc := strtran(cDesc,"Ú","U")
cDesc := strtran(cDesc,"ú","u")
cDesc := strtran(cDesc,"Ù","U")
cDesc := strtran(cDesc,"ù","u")
cDesc := strtran(cDesc,"Û","U")
cDesc := strtran(cDesc,"û","u")
cDesc := strtran(cDesc,"Ü","U")
cDesc := strtran(cDesc,"ü","u")

cDesc := strtran(cDesc,"Ç","C")
cDesc := strtran(cDesc,"ç","c")

cDesc := strtran(cDesc,"¥","")
cDesc := strtran(cDesc,"ª","")
cDesc := strtran(cDesc,"º","")
cDesc := strtran(cDesc,"'","")

//cDesc := strtran(cDesc,"#","") 	// 15-06-16 Retirado por solicitação da área de Vendas. Testes de transmissão no SEFAZ ok.
//cDesc := strtran(cDesc,"/","")	// 11-05-17 Retirado por solicitação da Engenharia, para uso na Descrição do Produto. Testes de transmissão no SEFAZ ok. Não verificado quanto à NF de Serviço.
//cDesc := strtran(cDesc,"-","")

//cDesc := strtran(cDesc,"&","e")	// 11-05-17 Em vez de substituir "&" por "E", substituir por "". Decisão TI.
/*
cDesc := strtran(cDesc,"&","")

cDesc := strtran(cDesc,"$","")
cDesc := strtran(cDesc,"%","")
cDesc := strtran(cDesc,"*","")
cDesc := strtran(cDesc,")","")
cDesc := strtran(cDesc,"(","")
cDesc := strtran(cDesc,"_","")
cDesc := strtran(cDesc,"<","")
cDesc := strtran(cDesc,">","")
cDesc := strtran(cDesc,"!","")
cDesc := strtran(cDesc,"@","")
*/
cDesc := strtran(cDesc,"¨","")
cDesc := strtran(cDesc,'"',"")
//cDesc := strtran(cDesc,"+","")		// 21-06-17 Retirado por solicitação de Vendas
//cDesc := strtran(cDesc,"=","")		// 30-05-17 Retirado por solicitação de Vendas
cDesc := strtran(cDesc,"´","")
cDesc := strtran(cDesc,"`","")
/*
cDesc := strtran(cDesc,"[","")
cDesc := strtran(cDesc,"]","")
cDesc := strtran(cDesc,"{","")
cDesc := strtran(cDesc,"}","")
*/
cDesc := strtran(cDesc,"~","")
cDesc := strtran(cDesc,"^","")
//cDesc := strtran(cDesc,",","")		// 30-05-17 Retirado por solicitação da Engenharia
//cDesc := strtran(cDesc,".","")		// 30-05-17 Retirado por solicitação da Engenharia
/*
cDesc := strtran(cDesc,";","")
cDesc := strtran(cDesc,":","")
cDesc := strtran(cDesc,"?","")
*/

If lUpper
    cDesc := Upper(cDesc)
EndIf

Return(cDesc)
