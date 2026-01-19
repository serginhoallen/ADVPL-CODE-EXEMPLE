//{IX} ================================================================================31/08/20
//{IX} 000007 = User Function MT114CAB()
//{IX} ================================================================================
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
//**********************************************
User Function MT114CAB()
   //permite incluir campos customizados no cabeçalho do cadastro de Grupos de Aprovação.
   // MACHADO - 10/08/20
   Local cUsrCampos := ""
   cUsrCampos := "AL_CCUSTOS, AL_ARMAZ"   // LISTA DE CENTROS DE CUSTO ATENDIDOS PELO GRUPO DE APROVADORES.
Return cUsrCampos
//**********************************************
