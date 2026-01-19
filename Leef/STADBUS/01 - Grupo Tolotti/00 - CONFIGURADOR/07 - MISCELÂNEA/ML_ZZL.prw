/*
Programa:  ML_ZZL
Autor:     Robert Koch - TCX021
Data:      16/08/2006
Cliente:   Spheros
Descricao: Consulta de eventos (customizados) do sistema

Historico de alteracoes:
*/

#include "rwmake.ch"

// --------------------------------------------------------------------------

/*/{Protheus.doc} ml_zzl
Consulta de eventos (customizados) do sistema
@author Stadtbus
@since 16/08/2006
@version 1.0
/*/user function ml_zzl ()
   local _aAreaAnt := U_ML_SRArea ()
   local _aAmbAnt  := U_SalvaAmb ()
   private cCadastro := "Consulta Eventos do sistema"
   private aRotina   := {}

   DbSelectArea ("ZZL")
   if alltrim (upper (cUserName)) == "ADMINISTRADOR"
      axcadastro ("ZZL", "Log de eventos do sistema", ".T.", ".T.")
   else
      aadd (aRotina, {"Pesquisar",  "AxPesqui", 0, 1})
      aadd (aRotina, {"Visualizar", "AxVisual", 0, 2})
      MBrowse(6,1,22,75,"ZZL")
   endif
   U_SalvaAmb (_aAmbAnt)
   U_ML_SRArea (_aAreaAnt)
return
