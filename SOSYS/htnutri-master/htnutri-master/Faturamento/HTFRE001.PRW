/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ABE015   ³ Autor ³ Heraildo C. de Freitas³ Data ³ 04/04/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ DIGITACAO DAS OBSERVACOES DO PEDIDO DE VENDA               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ESPECIFICO PARA ABELHA RAINHA                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

#include "rwmake.ch"

user function abe015()
ccadastro:="Observacoes dos pedidos"
arotina  :={{"Pesquisar" ,"axpesqui"                    ,0,1},;
				{"Visualizar","axvisual"                    ,0,2},;
				{"Atualizar" ,'execblock("ABE015A",.f.,.f.)',0,3}}
dbselectarea("SC5")
dbsetorder(1)
mbrowse(6,1,22,75,"SC5",,"C5_NOTA")
return

user function abe015a()
if ! empty(sc5->c5_nota)
	msginfo("Nota fiscal ja emitida para este pedido!")
else
	_cfilsa1:=xfilial("SA1")
	sa1->(dbsetorder(1))
	sa1->(dbseek(_cfilsa1+sc5->c5_cliente+sc5->c5_lojacli))
	_cpedido :=sc5->c5_num
	_ccliente:=sc5->c5_cliente
	_cloja   :=sc5->c5_lojacli
	_cnome   :=sa1->a1_nome
	_cobs    :=sc5->c5_obs
	@ 000,000 to 150,480 dialog odlg title "Observacoes do pedido"
	@ 010,010 say "Pedido"
	@ 010,050 get _cpedido  size 30,8  when .f.
	@ 025,010 say "Cliente"
	@ 025,050 get _ccliente size 30,8  when .f.
	@ 025,083 get _cloja    size 10,8  when .f.
	@ 025,102 get _cnome    size 130,8 when .f.
	@ 040,010 say "Observacoes"
	@ 040,050 get _cobs     size 130,8 picture "@!"
	@ 060,050 bmpbutton type 1 action _grava()
	@ 060,100 bmpbutton type 2 action close(odlg)
	activate dialog odlg centered
endif
return

static function _grava()
sc5->(reclock("SC5",.f.))
sc5->c5_obs:=_cobs
sc5->(msunlock())
close(odlg)
return
