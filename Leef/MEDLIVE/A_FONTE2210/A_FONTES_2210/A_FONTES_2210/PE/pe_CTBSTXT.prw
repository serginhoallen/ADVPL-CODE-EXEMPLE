#Include 'Protheus.ch'

/*
https://centraldeatendimento.totvs.com/hc/pt-br/articles/360028659532-SIGACTB-ECD-Como-melhorar-a-performance-para-gera%C3%A7%C3%A3o-do-arquivo-TXT-para-a-ECD
O Ponto de entrada desenvolvido na rotina CTBSTXT com o objetivo de alterar o valor do cache de geração do arquivo texto na rotina de Escrituração Contábil.
O sistema foi alterado para gravar em cache o conteúdo referente ao bloco de inclusão na geração do arquivo texto. 
A gravação do arquivo é feita a cada 100 registros no arquivo. Esta quantidade pode ser alterada através do ponto de entrada, 
permitindo assim maior flexibilidade na execução.
*/
User Function CTBTXCache()
   // leef - machado/mauricio - 29/06/23
   // Valor do cache
   Local nRet := 500
Return nRet
