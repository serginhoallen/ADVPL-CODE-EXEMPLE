#include "Protheus.ch"
// Programa: TiraGraf
// Autor:     Robert Koch
// Data:      02/04/2007
// Cliente:   Generico
// Descricao: Remove caracteres graficos, acentos, cedilha, etc. do texto recebido.
//
// Historico de alteracoes:
//

// --------------------------------------------------------------------------
User Function gwTiraGraf (_sOrig)

Local sRet 		:= ""
Default _sOrig 	:= ""

sRet := _sOrig

//MsgInfo(sRet)

   sRet:= strtran (sRet, "á", "a")
   sRet := strtran (sRet, "é", "e")
   sRet := strtran (sRet, "í", "i")
   sRet := strtran (sRet, "ó", "o")
   sRet := strtran (sRet, "ú", "u")
   sRet := STRTRAN (sRet, "Á", "A")
   sRet := STRTRAN (sRet, "É", "E")
   sRet := STRTRAN (sRet, "Í", "I")
   sRet := STRTRAN (sRet, "Ó", "O")
   sRet := STRTRAN (sRet, "Ú", "U")
   sRet := strtran (sRet, "ã", "a")
   sRet := strtran (sRet, "õ", "o")
   sRet :=  STRTRAN (sRet, "Ã", "A")
   sRet :=  STRTRAN (sRet, "Õ", "O")
   sRet :=  strtran (sRet, "â", "a")
   sRet := strtran (sRet, "ê", "e")
   sRet := strtran (sRet, "î", "i")
   sRet := strtran (sRet, "ô", "o")
   sRet := strtran (sRet, "û", "u")
   sRet := STRTRAN (sRet, "Â", "A")
   sRet := STRTRAN (sRet, "Ê", "E")
   sRet := STRTRAN (sRet, "Î", "I")
   sRet := STRTRAN (sRet, "Ô", "O")
   sRet := STRTRAN (sRet, "Û", "U")
   sRet := strtran (sRet, "ç", "c")
   sRet := strtran (sRet, "Ç", "C")
   sRet := strtran (sRet, "à", "a")
   sRet := strtran (sRet, "À", "A")
   sRet := strtran (sRet, "º", ".")
   sRet := strtran(sRet, "°", ".")
   sRet:= strtran (sRet, "ª", ".")
   sRet:= strtran (sRet, "'", " ")
   sRet:= strtran (sRet, '"', " ")
   sRet:= strtran (sRet, '\', " ")
   sRet:= strtran (sRet, '&', "e")
   sRet:= strtran (sRet, chr (9), " ") // TAB
return(Alltrim(sRet))