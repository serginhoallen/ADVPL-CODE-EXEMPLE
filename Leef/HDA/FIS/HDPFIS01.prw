#include "protheus.ch"                 
#include "rwmake.ch"     
#include "tbiconn.ch"
#include 'totvs.ch'

User Function HDPFIS01()
	Local nOpca     := 0
	
    DEFINE MSDIALOG _oDlg TITLE "Programas FCI" FROM 000,000 TO 450,400 PIXEL	
	@ 10,40 Button " 1 - Atualizar Ci/Venda" Size 100,014 PIXEL OF _oDlg Action ( nOpca := 1 , _oDlg:End() )
	@ 30,20 Say " 1- Este programa tem como objetivo calcular o valor do Custo de " Size 280,008 PIXEL OF _oDlg
	@ 40,20 Say " Importação dos componetes e Realiza média de venda dos produtos." Size 280,008 PIXEL OF _oDlg
	@ 55,40 Button "2 - Atualizar Estrutura FCI" Size 100,014 PIXEL OF _oDlg Action ( nOpca := 2 , _oDlg:End() )
	@ 75,20 Say " 2- Este programa tem como objetivo atualizar o valor do " Size 280,008 PIXEL OF _oDlg
	@ 85,20 Say " Custo de importação dos componetes no Produto Pai " Size 280,008 PIXEL OF _oDlg	
	@ 100,40 Button "3 - Atualizar Tabela FCI" Size 100,014 PIXEL OF _oDlg Action ( nOpca := 3 , _oDlg:End() )
	@ 120,20 Say " 3- Este programa tem como objetivo atualizar os valores " Size 280,008 PIXEL OF _oDlg
	@ 130,20 Say " referente aos Custos de Importação na Tabela de FCI " Size 280,008 PIXEL OF _oDlg	
	@ 145,40 Button "4 - Gera/Importa FCI" Size 100,014 PIXEL OF _oDlg Action ( nOpca := 4 , _oDlg:End() )		
	@ 165,20 Say " 4- Através deste programa o sistema irá gerar arquivo texto com relação " Size 280,008 PIXEL OF _oDlg
	@ 175,20 Say " de produtos para envio e geração da Ficha de Conteúdo de Importação " Size 280,008 PIXEL OF _oDlg	
	@ 190,40 Button "5 - Atualiza FCI nos Pedidos" Size 100,014 PIXEL OF _oDlg Action ( nOpca := 5 , _oDlg:End() )		
	@ 210,20 Say " 5- Atualização do FCI nos pedidos com base no cadastro" Size 280,008 PIXEL OF _oDlg
	ACTIVATE MSDIALOG _oDlg CENTERED

	If nOpca == 1
		U_DW_CALCCI()
	elseif nOpca == 2
		U_DW_SB1CI() 
	elseif nOpca == 3
		U_DW_ATUCFD() 	
	elseif nOpca == 4
		U_DW_CFD() 		
	elseif nOpca == 5
		U_HDPFIS02() 	
	Endif 
  
Return
           