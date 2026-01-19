#include "Totvs.ch"
#include "protheus.ch"
#include "rptdef.ch"
#include "tbiconn.ch"
#include "rwmake.ch"
#include "topconn.ch"  
#DEFINE EMP_USADA 2
#DEFINE FIL_USADA 6

/*/{Protheus.doc} PayTra06

Limpa caracteres especiais da string

@type function
@author Katieli de Oliviera - BMTEC
@since 04/01/2022
@version P11,P12
@database SQL Server,Oracle

@history 04/01/2022, Liberacao inicial

@param cAnalisar, string, String que sera limpa

@return string, string limpa

@see WsPayTrac01
@see PayTra01
@see PayTra02
@see PayTra03
@see PayTra04
@see PayTra05

/*/

User Function PayTra06(cAnalisar) //LimpaString(cAnalisar)

   Local nContar := 0
   Local aLetras := {}

   aAdd( aLetras, { "Ç", "C" })
   aAdd( aLetras, { "ü", "u" })
   aAdd( aLetras, { "é", "e" })
   aAdd( aLetras, { "â", "a" })
   aAdd( aLetras, { "ä", "a" })
   aAdd( aLetras, { "à", "a" })
   aAdd( aLetras, { "å", "a" })
   aAdd( aLetras, { "ç", "c" })
   aAdd( aLetras, { "ê", "e" })
   aAdd( aLetras, { "ë", "e" })
   aAdd( aLetras, { "è", "e" })
   aAdd( aLetras, { "ï", "i" })
   aAdd( aLetras, { "î", "i" })
   aAdd( aLetras, { "ì", "i" })
   aAdd( aLetras, { "Ä", "A" })
   aAdd( aLetras, { "Å", "A" })
   aAdd( aLetras, { "É", "E" })
   aAdd( aLetras, { "ô", "o" })
   aAdd( aLetras, { "ö", "o" })
   aAdd( aLetras, { "ò", "o" })
   aAdd( aLetras, { "û", "u" })
   aAdd( aLetras, { "ù", "u" })
   aAdd( aLetras, { "ÿ", "y" })
   aAdd( aLetras, { "Ö", "O" })
   aAdd( aLetras, { "Ü", "U" })
   aAdd( aLetras, { "×", "x" })
   aAdd( aLetras, { "á", "a" })
   aAdd( aLetras, { "í", "i" })
   aAdd( aLetras, { "ó", "o" })
   aAdd( aLetras, { "ú", "u" })
   aAdd( aLetras, { "ñ", "n" })
   aAdd( aLetras, { "Ñ", "N" })
   aAdd( aLetras, { "Á", "A" })
   aAdd( aLetras, { "Â", "A" })
   aAdd( aLetras, { "À", "A" })
   aAdd( aLetras, { "ã", "a" })
   aAdd( aLetras, { "Ã", "A" })
   aAdd( aLetras, { "Ê", "E" })
   aAdd( aLetras, { "Ë", "E" })
   aAdd( aLetras, { "È", "E" })
   aAdd( aLetras, { "i", "i" })
   aAdd( aLetras, { "Í", "I" })
   aAdd( aLetras, { "Î", "I" })
   aAdd( aLetras, { "Ï", "I" })
   aAdd( aLetras, { "Ì", "I" })
   aAdd( aLetras, { "Ó", "O" })
   aAdd( aLetras, { "Ô", "O" })
   aAdd( aLetras, { "Ò", "O" })
   aAdd( aLetras, { "Õ", "O" })
   aAdd( aLetras, { "Õ", "O" })
   aAdd( aLetras, { "Ú", "U" })
   aAdd( aLetras, { "Û", "U" })
   aAdd( aLetras, { "Ù", "U" })
   aAdd( aLetras, { "ý", "y" })
   aAdd( aLetras, { "Ý", "Y" })

   For nContar = 1 to Len(aLetras)
       cAnalisar := Strtran(cAnalisar, aLetras[nContar,01], aLetras[nContar,02])
   Next nContar
   
Return(cAnalisar)

