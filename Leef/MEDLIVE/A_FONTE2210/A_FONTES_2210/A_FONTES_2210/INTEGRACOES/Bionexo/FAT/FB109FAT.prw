//{IX} ================================================================================
//{IX} 000008 = User Function FB109FAT()
//{IX} ================================================================================
#Include 'Protheus.ch'
//±±³Programa  ³ FB109FAT ³ Autor ³ Maurício C.Dani             ³ Data ³ 05/06/15  ³±±
//±±³Unidade   ³ TRS              ³Contato ³  mauricio.dani@totvs.com.br           ³±±
//±±³Descricao ³ Tela para cadastro de parâmetros gerais.                          ³±±
User Function FB109FAT()   // 21/12/21
   Local cCadastro := "Cadastro 06/06/21"
   Private aRotina    := {}
   aSize := MSADVSIZE()
   AAdd( aRotina, { "Pesquisar" ,"AxPesqui"     , 0, 1 } )
   AAdd( aRotina, { "Visualizar","AxVisual"     , 0, 2 } )
   AAdd( aRotina, { "Inclusão"  ,"AxInclui"     , 0, 3 } )
   AAdd( aRotina, { "Alterar"   ,"AxAltera"     , 0, 6 } )
   AAdd( aRotina, { "Exclusão"  ,"AxDeleta"     , 0, 5 } )
   dbSelectArea("SZ9")
   dbSetOrder(2)
   AxCadastro('SZ9', cCadastro)
Return
