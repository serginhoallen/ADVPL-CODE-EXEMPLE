#Include "Protheus.ch"


USER FUNCTION MA415LEG   // Funciona no mata415 e mata416 (é o mesmo)
Local aCores := {	{ 'ENABLE'    , 'Orcamento em Aberto' },;
					{ 'DISABLE'   , 'Orcamento Baixado' },;
					{ 'BR_PRETO'  , 'Orcamento Cancelado' },; 
					{ 'BR_AMARELO', 'Orcamento nao Orcado' },; 
					{ 'BR_MARROM' , "Orcamento bloqueado"},;
					{ 'BR_CINZA'  , "Totalmente Consignado"},;
					{ 'BR_VIOLETA', "Faturado Parcial"},;
					{ 'BR_AZUL'   , "Faturado Total"}}
/*                    
C-  Já existe, porem tem que ter motivo... Obrg. - Status de orçamento cancelados   (MOTIVO -> ZCK_MOTCAN)   
G - Status que foi consignados total
     Como ? comparando a CK com C6 sendo que o numero de nota na C6 tem que estar  preenchido em
	 todos os itens do orçamento (SCK).

Quando voltar, gerar documento de entrada e pedido de venda para ser faturado.
H - Status que foi faturado parcial.
I - Status que foi faturado total.
*/                  
                    
                    
return(aCores)

USER FUNCTION MA416COR
Local aCores := {	{ 'SCJ->CJ_STATUS=="A"'	, 'ENABLE' 		},;
					{ 'SCJ->CJ_STATUS=="B"'	, 'DISABLE'		},;
					{ 'SCJ->CJ_STATUS=="C"'	, 'BR_PRETO'	},;
					{ 'SCJ->CJ_STATUS=="D"'	, 'BR_AMARELO'	},;
					{ 'SCJ->CJ_STATUS=="F"'	, 'BR_MARROM'	}}
/*  Personalizado AF - Jom */
aadd(aCores,{'SCJ->CJ_STATUS=="G"', 'BR_CINZA' })    //G - Status que foi consignados total
aadd(aCores,{'SCJ->CJ_STATUS=="H"', 'BR_VIOLETA' })  //H - Status que foi faturado parcial.
aadd(aCores,{'SCJ->CJ_STATUS=="I"', 'BR_AZUL' })     //I - Status que foi faturado total.

return(aCores)                    

USER FUNCTION MA415COR
Local aCores := {	{ 'SCJ->CJ_STATUS=="A"'	, 'ENABLE' 		},;
					{ 'SCJ->CJ_STATUS=="B"'	, 'DISABLE'		},;
					{ 'SCJ->CJ_STATUS=="C"'	, 'BR_PRETO'	},;
					{ 'SCJ->CJ_STATUS=="D"'	, 'BR_AMARELO'	},;
					{ 'SCJ->CJ_STATUS=="F"'	, 'BR_MARROM'	}}
/*  Personalizado AF - Jom */
aadd(aCores,{'SCJ->CJ_STATUS=="G"', 'BR_CINZA' })    //G - Status que foi consignados total
aadd(aCores,{'SCJ->CJ_STATUS=="H"', 'BR_VIOLETA' })  //H - Status que foi faturado parcial.
aadd(aCores,{'SCJ->CJ_STATUS=="I"', 'BR_AZUL' })     //I - Status que foi faturado total.
return(aCores)                    


/*
Ponto-de-Entrada: MTA416BX - Selecionar itens e autorizar baixa do orçamento
Versões:	Advanced Protheus 7.10 , Microsiga Protheus 8.11 , Microsiga Protheus 10
Idiomas:	Espanhol , Inglês
Descrição:
Este ponto de entrada pertence à rotina de atualização de orçamentos de venda, MATA416(). 
Está localizado na rotina de processamento da baixa orçamento de venda, MA416PROC(). 
É usado para selecionar os itens a serem baixados  e autorizar a baixa do orçamento.
Programa Fonte
Sintaxe
MTA416BX - Selecionar itens e autorizar baixa do orçamento ( < cAlias> ) --> lRet

Parâmetros:
Nome			Tipo			Descrição			Default			Obrigatório			Referência	
cAlias			Caracter		Alias do arquivo de orçamento.			X				
Retorno
lRet(logico)
*/
User Function MTA416BX
Local lRet :=.F.
ALert("Passou no MTA416BX")
lRet:=MSGYESNO( "Libera Item ?", "P.E. MTA416BX" )
Return(lret)






/*
APOS GERACAO DO ACOLS NA BAIXA ORCAMENTO
Executado apos o preenchimento do aCols na Baixa do Orcamento de Vendas.
Usar as variaveis _aCols e _aHeader
Programa Fonte
MATA416.PRW
Sintaxe
MTA416PV - Baixa do Orçamento ( < PARAMIXB> )
Parâmetros:
Nome			Tipo			Descrição		             
PARAMIXB		Numérico		Quantidade de linhas no acols.



User Function MTA416PV()
Local nAux := PARAMIXB 
_aCols[nAux][5] := 2000  //C6_PRCVEN 
_aCols[nAux][6] := 2000  //C6_VALOR                        
Alert('Passou pelo ponto entrada MTA416PV.')
Return Nil
*/

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MTA416PV  ³ Autor ³ Marllon Figueiredo ³ Data ³ 08/11/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualizacao de campos no SC5 com base no SCJ               ³±±
±±           ³                                                             ±±
±± Alteraçao ³Autor ³ Eliane Carvalho  Data ³ 02/12/2005 ³                 ±±
±±           ³ Atualiza campo   C6_CONTA acols pedido de venda             ±±
±±           ³ Eliane Carvalho  Data 24/01/2006                            ±±
±±           ³ Atualiza campos  C6_CLVL acols pedido de venda              ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function MTA416PV()
Local aAreaAtu := GetArea()
Local _n
Local _cFilB1	:= xFilial("SB1")
if IsInCallStack("MA416Proc")
   xAliaCJ:="SCJ->"
else
   xAliaCJ:="M->"
endif 
M->C5_CRM      := &(xAliaCJ+"CJ_CRM")
M->C5_CRMNOM   := &(xAliaCJ+"CJ_MEDICO")
M->C5_SACADO   := &(xAliaCJ+"CJ_CLIENTE")
M->C5_LSACADO  := &(xAliaCJ+"CJ_LOJA")
M->C5_CLIVALE  := &(xAliaCJ+"CJ_CLIENTE")
M->C5_LJVALE   := &(xAliaCJ+"CJ_LOJA")
M->C5_DTCIRUG  := &(xAliaCJ+"CJ_DTPROC")
M->C5_PACIENT  := &(xAliaCJ+"CJ_PACIENT")
M->C5_CONVENI  := &(xAliaCJ+"CJ_CODCON")
M->C5_DESCCON  := &(xAliaCJ+"CJ_CONVENI")
/*
TES :
580   - Remessa estoque em poder de terceiros 
*/
FOR _n:=1 TO Len(_aCols)
	_aCols[_n, Ascan(_aHeader, {|x| Alltrim(x[2])=="C6_ENVSEP" } ) ] := '1'
	_aCols[_n, Ascan(_aHeader, {|x| Alltrim(x[2])=="C6_CONTA" } ) ] := 	Posicione("SB1", 1, _cFilB1 + _aCols[_n, Ascan(_aHeader, {|x| Alltrim(x[2])=="C6_PRODUTO" } ) ],"B1_CTAREC")
    _aCols[_n, Ascan(_aHeader, {|x| Alltrim(x[2])=="C6_CLVL" } ) ]  := 	Posicione("SB1", 1, _cFilB1 + _aCols[_n, Ascan(_aHeader, {|x| Alltrim(x[2])=="C6_PRODUTO" } ) ],"B1_CLVL") 
NEXT
Restarea(aAreaAtu)
Return


/*
Ponto-de-Entrada: MT416FIM
Versões:	Microsiga Protheus 8.11 , Microsiga Protheus 10
Nível de Acesso:	Nível 1 (Acesso Clientes)
Idiomas:	Espanhol , Inglês
Descrição:
APOS A CONFIRMACAO DO ORCAMENTO DE VENDA
Após o termino da efetivação do Orçamento de Venda.
Eventos
Programa Fonte
Sintaxe
MT416FIM ( < UPAR> ) --> URET

User Function MT416FIM()
Return
*/


