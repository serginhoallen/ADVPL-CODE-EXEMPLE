#INCLUDE "RPTDEF.CH"
#Include "Protheus.ch"
#Include "TOTVS.ch"
#include "jpeg.ch"    
#INCLUDE "topconn.ch"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "rwmake.ch"
#include "fileio.ch"
#INCLUDE "TbiConn.ch"  
#include "topconn.ch"
#include "RESTFUL.ch"

// ---------------------------------------------------------------------------------- //
// SOSYS                                                                              //
// ---------------------------------------------------------------------------------- //
// Referencia: LIG_DES_PIX.PRW                                                        //
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                        //
// ---------------------------------------------------------------------------------- //
// Autor.....: Harald Hans Löschenkohl                                                //
// Data......: 20/04/2021                                                             //
// Objetivo..: Programa que liga/desliga o registro automático de boletos junto a Bco //
// Parâmetros: Sem Parâmetros.                                                        //
// ---------------------------------------------------------------------------------- //

User Function LIG_DES_PIX()

   Private nRadioGrp1
   Private oRadioGrp1 

   Private oDlg

   nRadioGrp1 := IIF(GETMV("ZEN_LPIX") == "S", 1, 2)

   DEFINE MSDIALOG oDlg TITLE "Registro Automático PIX junto a Banco" FROM C(178),C(181) TO C(360),C(630) PIXEL

   @ C(005),C(005) Say "Esse processo permite que a indicação de geração de Registros de Boletos (Cobrança/PIX) junto" ;
	                    Size C(243),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(014),C(005) Say "ao Banco possa ser ligado ou desligado." ;
	                    Size C(101),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(023),C(005) Say "Quando esse parâmetro estiver DESLIGADO, o sistema não irá registrar o Boleto automaticamente," ;
	                    Size C(234),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(032),C(005) Say "mas irá gerar o Boleto Bancário normalmente sendo necessário realizar o registro desse via CNAB manual." ;
	                    Size C(250),C(008) COLOR CLR_BLACK PIXEL OF oDlg

   @ C(046),C(028) TO C(082),C(120) LABEL "Status Geração PIX" PIXEL OF oDlg
   
   @ C(050),C(031) Radio oRadioGrp1 Var nRadioGrp1 Items "S - Gera PIX Automático","N - Não Gera Pix Automático" 3D Size C(066),C(010) PIXEL OF oDlg

   @ C(048),C(177) Button "Salvar/Voltar" Size C(043),C(012) PIXEL OF oDlg ACTION( IIF(nRadioGrp1 == 1, PUTMV("ZEN_LPIX", "S"), PUTMV("ZEN_LPIX", "N")) , oDlg:End() )

   ACTIVATE MSDIALOG oDlg CENTERED

Return(.T.)
