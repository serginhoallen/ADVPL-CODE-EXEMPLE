#include "Totvs.ch"
#include "Protheus.ch"

/*
=======================================================================================
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦||||||¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦|||||¦¦¦¦
¦¦+---------------------------------------------------------------------------------+¦¦
¦¦¦ Programa  ¦ MMENS                                           ¦ Versão ¦    01    ¦¦¦
¦¦+-----------+---------------------------------------------------------------------+¦¦
¦¦¦ Autor     ¦ Cassiano Mendes - Econsiste                     ¦ Data   ¦ 23/07/20 ¦¦¦
¦¦+-----------+---------------------------------------------------------------------+¦¦
¦¦¦ Descriçào ¦ Monta as Mensagensa dos eventos do módulo Gestão de Contratos       ¦¦¦
¦¦+-----------+---------------------------------------------------------------------+¦¦
¦¦¦ Uso       ¦ Gestão de Contratos - Eventos                                       ¦¦¦
¦¦+-----------+---------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦||||||¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦||||¦
=======================================================================================
*/

//======================================================
// Evento CT1 - Notificacao de Contrato Incluido
//======================================================
User Function MMENSCT1() 

Local aNewDados := ParamIxb[1]
Local cMsg      := ParamIxb[2]

cMsg := U_ECMSGEMGCT(1,"Novo Contrato",aNewDados)

Return(cMsg)

//======================================================
// Evento CT2 - Notificacao de Contrato Revisado
//======================================================
User Function MMENSCT2() 

Local aNewDados := ParamIxb[1]
Local cMsg      := ParamIxb[2]

cMsg := U_ECMSGEMGCT(2,"Nova Revisao de Contrato",aNewDados)

U_FEnvMail(,,"cassiano.mendes@econsiste.com;bruna.queiroz@triunfoconcebra.com.br",,cMsg,,,) 

Return(cMsg)

//======================================================
// Evento CT3 - Notificacao de Contrato Revisado
//======================================================
User Function MMENSCT3() 

Local aNewDados := ParamIxb[1]
Local cMsg      := ParamIxb[2]

cMsg := U_ECMSGEMGCT(3,"Finalização de Contrato",aNewDados)

Return(cMsg)