#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ teca040  º Autor ³ Eleandro Casagrande º Data ³  mar/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Base instalada (na confirmacao dos dados)                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico para Webasto                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


User Function teca040


_cSrChas := ""
_cSrCarr := ""
_cSrComp := ""

dbselectarea("AA4")
dbsetorder(1)
dbseek(xFilial("AA4")+AA3->AA3_CODCLI+AA3->AA3_LOJA+AA3->AA3_CODPRO+AA3->AA3_NUMSER)
do while ! eof() .and. xFilial("AA3")+AA3->AA3_CODCLI+AA3->AA3_LOJA+AA3->AA3_CODPRO+AA3->AA3_NUMSER == ;
                       AA4->AA4_FILIAL+AA4->AA4_CODCLI+AA4->AA4_LOJA+AA4->AA4_CODPRO+AA4->AA4_NUMSER
           
   _cDesAce := ""
   dbselectarea("SZA")   // Tipos Acessorio X Acessorios
   dbsetorder(1)
   if dbseek(xFilial("SZA")+AA4->AA4_TIPO+AA4->AA4_PRODAC)
      _cDesAce := SZA->ZA_DESCRI
   endif   
              
   if trim(AA4->AA4_TIPO)=="1"      
      // Chassi
      _cSrChas := AA4->AA4_NSERAC
   elseif trim(AA4->AA4_TIPO)=="2"
      // Carroceria
      _cSrCarr := AA4->AA4_NSERAC 
   elseif trim(AA4->AA4_TIPO)=="4"
      // Compressor
      _cSrComp := AA4->AA4_NSERAC
   endif              
          
   reclock("AA4",.F.)
   AA4->AA4_DESACE := _cDesAce
   msunlock()       
          
   dbselectarea("AA4")
   dbskip()

enddo                            

// grava dados do chassi, carroceria e compressor no cabecalho da base instalada
dbselectarea("AA3")
reclock("AA3",.F.)
AA3_SRCHAS := _cSrChas
AA3_SRCARR := _cSrCarr
AA3_SRCOMP := _cSrComp
msunlock()

Return