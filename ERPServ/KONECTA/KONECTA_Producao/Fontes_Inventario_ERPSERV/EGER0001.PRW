/*
 *******************************************************************************
 Fonte       : EGER0001.prw
 Tipo        : Programa
 Criado por  : William Campana
 Criado em   : 23/12/2024
 Descrição   : Estrutura base HTML
 *******************************************************************************
*/

#include "totvs.ch"


/*/{Protheus.doc} EGER0001
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 23/12/2024
@return character, estrutura base html
/*/
user function EGER0001()

   local cReturn  := ''      as character
   local dDTAtual := date()  as date
   
   // Inicio HTML e CSS
   cReturn += '<!DOCTYPE html><html><head><title>Konecta</title> <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">'
   cReturn += '<style> .tabelaPrincipal tr td table tr td table {border-collapse:collapse;border:solid 1px #ccc;width: auto;}.tabelaPrincipal tr td table tr td table thead tr th, '
   cReturn += '.tabelaPrincipal tr td table tr td table tfoot tr td, .tabelaPrincipal tr td table tr td table tbody tr td{padding:4px 4px 5px;font-size:12px}.tabelaPrincipal tr td table tr td table '
   cReturn += 'thead tr th{font-weight:bold;color:#266ca7;border-bottom:1px solid #ccc;white-space:nowrap;background: #e9e9e9;} .tabelaPrincipal tr td table tr td table '
   cReturn += 'tfoot tr td{color:#000;background:#e2e2e2;border-top:1px solid #ccc;}.tabelaPrincipal tr td table tr td table tbody tr td{border-bottom:1px dotted #ccc}.tabelaPrincipal tr td '
   cReturn += 'table tr td table tbody tr td a{color:#266ca7}.tabelaPrincipal tr td table tr td table tbody tr:hover{color:#df7401!important;}.tabelaPrincipal tr td table tr td table '
   cReturn += 'tbody tr.hover td{background:#fff6d9!important;}.tabelaPrincipal tr td table tr td table tbody tr.hover td{background:#e3f9ff}.fundoVerde{background:green;}'
   cReturn += '.zebra{background: #f1f1f1;}.alinhaDireita {text-align: right;}.alinhaEsquerda {text-align: left;}.alinhaCentro {text-align: center;}.textoVermelho{color:red;}.textoVerde{color:green;}'
   cReturn += '.textoMarrom{color:#8B4513}.textoGold{color:#FFD700}.textoMagenta{color:#8B008B}.textoAzul{color:blue;}.textoLaranja{color:#FF8000}.negrito {font-weight: bold;}'
   cReturn += '.tituloIndividual {font-weight:bold;color:#266ca7;border-bottom:1px solid #ccc;white-space:nowrap;background: #e9e9e9;}.titulo {font-size:26px; font-weight:bold;}.marginBase10 {margin-bottom: 10px;}.marginBase20 {margin-bottom: 20px;}.marginBase30 {margin-bottom: 30px;}'
   cReturn += '.linha {border-bottom:1px dotted #ccc}.fontTitulo {font-size: 16px;}.fontNormal {font-size: 14px;}.fontPequena {font-size: 11px;}.normal{font-weight: normal;}'
   cReturn += '.imagem{width: 100px; height: 50px;} .div-logo{float: left; height: 50px;} .div-titulo{float: right; line-height:50px; text-align: right; height: 50px; width:60%} </style></head><body><table class="tabelaPrincipal" border="0" cellpadding="0" cellspacing="0" align="center" style="font-family:Arial,sans-serif;"><tr>'
   cReturn += '<td style="padding:10px;width:auto;">#MODULO_SUBSTITUIR# - Konecta</td><td align="right" valign="bottom" style="padding:10px; font-size:11px; color:#999;">'
   cReturn += cValToChar(day(dDTAtual)) + ' ' + mesExtenso(dDTAtual) + ' ' + cValToChar(year(dDTAtual)) + ' '
   cReturn += '</td></tr><tr><td colspan="2"><table border="0" cellpadding="0" cellspacing="20" '
   cReturn += 'width="100%" style="font-family:Arial,sans-serif;border-top:1px solid #0072c6;border-bottom:1px solid #0072c6;"><tr><td style="font-size:14px;color:#555;">'

//.div-logo{float: left; height: 50px; background-color: #0f1021; padding: 4px}

   // Titulo
   cReturn += '<div>'
   cReturn += '   <div class="div-logo">'
   cReturn += '      <img class="imagem" src="https://cdn.prod.website-files.com/62163e8c328ad285342080f0/621642b049155333353ec220_logo.svg">'
   cReturn += '   </div>'
   cReturn += '   <div class="div-titulo titulo">'
   cReturn += '      #TITULO_SUBSTITUIR#'
   cReturn += '   </div>'
   cReturn += '</div><br>'

   // Conteudo
   cReturn += '#CONTEUDO_SUBSTITUIR#'

   // Rodape
   cReturn += '<br></td></tr></table></td></tr><tr><td colspan="2" style="font-size:11px; color:#555;"><br>Para que nossos e-mails nao caiam em sua pasta de spam, '
   cReturn += 'adicione a conta deste e-mail em sua lista de contatos.<brPor favor nao responda este e-mail, pois o mesmo foi enviado automaticamente pelo sistema.'
   cReturn += '<br></td></tr></table></body></html>'
   
return (cReturn)
