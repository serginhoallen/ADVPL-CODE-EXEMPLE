#include "rwmake.ch"
#include "protheus.ch"
                        
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MT100LOK ³ Autor ³    Eleandro           ³ Data ³ Set/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao Linhas da NF de Entrada                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MT100LOK()

Local _aArea    := GetArea()
Local _lRet     := ParamIxb[1]


// Valida se a Linha Nao estiver deletada
If !GDDeleted( n ) .And. _lRet .And. !(cTipo $"B/D")
	_xTES     := GDFieldGet( "D1_TES"     , n )
   _xPEDIDO  := GDFieldGet( "D1_PEDIDO"  , n )

   // Verifica o TES
	/*DbSelectArea("SF4")
	DbSetOrder(1)
	If dbSeek(xFilial("SF4")+_xTES)
      If sf4 -> f4_estoque == "S" .and. empty(_xPedido)
         msginfo("Informe o numero do pedido de compra, o TES calcula estoque !","Aviso")
         _lRet := .f.
      EndIf                                                                                   
   EndIf*/

	
	//20210810 - Marchi - Customização para notas de entrada de fornecedor revenda (tag VlrIcmsSubstituto).Feito durante agenda para WB Congelados.
	If FwCodEmp() == "03" .And. _xTES == '032' //Cfe Zaira, quando for a TES 032, deve ser zerado os campos D1_ALIQSOL, D1_BRICMS e D1_ICMSRET
      GDFieldPut( "D1_ALIQSOL"     ,0, n )
      GDFieldPut( "D1_BRICMS"      ,0, n ) 
      GDFieldPut( "D1_ICMSRET"     ,0, n )
   EndIf

   
EndIf
          
//If INCLUI .and. cTipo == "N"
   //U_ML_CSINC(,,,CA100FOR,"SF1",cLoja,) 
//Endif

RestArea(_aArea)

Return(_lRet)
