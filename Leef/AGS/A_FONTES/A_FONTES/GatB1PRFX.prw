#include "Protheus.ch" 
#include "RwMake.ch"
#Include "TopConn.ch"

//*********************************************************
User function Gatb1pfx(pCod)	
   // Leef - Machado - 23/03/20
   // gatilho em B1_PRFX utilizado para calcular sequencia de codigo AGS
   // ou chamada avulsa passando o prefixo ou codigo
   // sempre que informado o sistema procura a sequencia e devolve novo codigo formatado com 6 digitos.
   // OS 4 ULTIMOS DIGITOS SERÃO SEMPRE NUMERICOS
   // ---------------------------------------------------------- 
   Local cQry    :=""
   local a010area:=getarea()
   local cseq    :="0000"
   local cb1cod  :=space(TamSX3("B1_COD")[1])
   Default pCod  :=m->b1_prfx  // por padrão pega da memoria
   if !inclui .or. empty(pCod) .or. len(alltrim(pCod))<2
      return cb1cod  // nao faz validações adicionais
   endif
   cQry:="SELECT MAX(B1_COD) AS B1COD FROM "+retsqlname("SB1")
   cQry+=" WHERE B1_FILIAL='"+xFilial("SB1")+"'"
   cQry+=" AND SUBSTRING(B1_COD,1,2)='"+pCod+"'"
   cQry+=" AND D_E_L_E_T_=' '"
   TCQUERY cQry NEW ALIAS 'XSB1'
   dbgotop()
   if eof() .or. empty(xsb1->b1cod)
      cb1cod:=pCod+"0001"
   else   
      cseq:=substr(xsb1->b1cod,3,4)
      cb1cod:=pCod+soma1(cSeq)
   endif
   dbselectarea("XSB1")   
   dbclosearea()
   restarea(a010area)
return padr(cb1cod,TamSX3("B1_COD")[1])
//*********************************************************   