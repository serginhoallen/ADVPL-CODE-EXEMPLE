/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ABE008   ³ Autor ³ Heraildo C. de Freitas³ Data ³ 28/03/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ AMARRACAO DO CONHECIMENTO DE FRETE A NOTA FISCAL DE SAIDA  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ESPECIFICO PARA ABELHA RAINHA                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

#include "rwmake.ch"

user function abe008()
ccadastro:="Atualiza frete"
cstring  :="SF2"
arotina  :={{"Pesquisar" ,"axpesqui"                    ,0,1},;
				{"Visualizar","axvisual"                    ,0,2},;
				{"Atualizar" ,'execblock("ABE008A",.f.,.f.)',0,3}}
dbselectarea("SF2")
dbsetorder(1)
mbrowse(6,1,22,75,cstring,,"F2_NUMFRET")
return

user function abe008a()
_cfilsa1:=xfilial("SA1")
_cfilsa2:=xfilial("SA2")
_cfilsa4:=xfilial("SA4")
_cfilsc5:=xfilial("SC5")
_cfilsd2:=xfilial("SD2")
sa1->(dbsetorder(1))
sa2->(dbsetorder(1))
sa4->(dbsetorder(1))
sc5->(dbsetorder(1))
sd2->(dbsetorder(3))
sa4->(dbseek(_cfilsa4+sf2->f2_transp))
if empty(sa4->a4_fornece) .or. empty(sa4->a4_loja)
	msginfo("Nao existe codigo de fornecedor cadastrado na transportadora!")
else
	if empty(sf2->f2_numfret)
		_cserfret:=space(3)
		_cnumfret:=space(6)
	else
		_cserfret:=sf2->f2_serfret
		_cnumfret:=sf2->f2_numfret
	endif
	if sf2->f2_tipo$"BD"
		sa2->(dbseek(_cfilsa2+sf2->f2_cliente+sf2->f2_loja))
		_cnomecli:=sa2->a2_nome
	else
		sa1->(dbseek(_cfilsa1+sf2->f2_cliente+sf2->f2_loja))
		_cnomecli:=sa1->a1_nome
	endif
	sd2->(dbseek(_cfilsd2+sf2->f2_doc+sf2->f2_serie))
	sc5->(dbseek(_cfilsc5+sd2->d2_pedido))
	_cnota   :=sf2->f2_doc
	_cserie  :=sf2->f2_serie
	_cpedido :=sd2->d2_pedido
	_ccliente:=sf2->f2_cliente
	_cloja   :=sf2->f2_loja
	_ctransp :=sf2->f2_transp
	_cnometra:=sa4->a4_nome
	_ctpfrete:=if(sc5->c5_tpfrete=="F","FOB","CIF")
	_nfrete  :=sc5->c5_valfret
	_cfretepr:=if(sc5->c5_fretepr=="P","PAGO","REEMBOLSADO")
	@ 000,000 to 320,530 dialog odlg title "Amarracao NF saida X frete"
	@ 005,010 say "Nota fiscal"
	@ 005,075 get _cnota    size 30,8 when .f.
	@ 005,110 get _cserie   size 15,8 when .f.
	@ 020,010 say "Pedido"
	@ 020,075 get _cpedido  size 30,8 when .f.
	if substr(sd2->d2_cod,1,6)$"666666/888888"
		@ 020,110 say "CATALOGO"
	endif
	@ 035,010 say "Cliente"
	@ 035,075 get _ccliente size 30,8 when .f.
	@ 035,110 get _cloja    size 10,8 when .f.
	@ 035,130 get _cnomecli size 130,8 when .f.
	@ 050,010 say "Transportadora"
	@ 050,075 get _ctransp  size 30,8 when .f.
	@ 050,110 get _cnometra size 130,8 when .f.
	@ 065,010 say "Tipo frete"
	@ 065,075 get _ctpfrete size 15,8 when .f.
	@ 080,010 say "Valor frete"
	@ 080,075 get _nfrete   size 60,8 when .f. picture "@E 999,999,999.99"
	@ 095,010 say "Frete pago/reemb."
	@ 095,075 get _cfretepr size 50,8 when .f.
	@ 110,010 say "Serie conhecimento"
	@ 110,075 get _cserfret
	@ 125,010 say "Numero conhecimento"
	@ 125,075 get _cnumfret
	@ 140,075 bmpbutton type 1 action _grava()
	@ 140,115 bmpbutton type 2 action close(odlg)
	activate dialog odlg centered
endif
return()

static function _grava
sf2->(reclock("SF2",.f.))
sf2->f2_serfret:=_cserfret
sf2->f2_numfret:=_cnumfret
sf2->(msunlock())
sysrefresh()
close(odlg)
return