#include "totvs.ch"
User Function PostCelso()

Local cHeadRet  := ""
Local aHeadOut  := {}
Local nTimeOut  := 10
Local _cURL     := Alltrim('https://oauth.itau.com.br/identity/connect/token')
Local _cAutoriz := Alltrim('Qndqcmt4bWtoM213MDpPZEcwZVZ3N0k2X29zVUlmNkVod1pzNzFNOTBXcmN0NnF0TzdfaW8tOEdYY3hqSjg3N1VrUHRKQktXS2JqcllfdW54Nk1DSW5hem9Mc3VnbC0xeFhzUTI=')

aadd(aHeadOut,"Authorization: Basic "+ _cAutoriz)
aadd(aHeadOut,"Content-Type: application/x-www-form-urlencoded")

_cPost := "scope=readonly&grant_type=client_credentials"

cPostRet := HTTPsPost( _cURL, "","" , "", "", _cPost, nTimeOut, aHeadOut, @cHeadRet,.T. )

Return