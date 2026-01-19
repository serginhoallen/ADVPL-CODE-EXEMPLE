/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ABE014   ³ Autor ³ Heraildo C. de Freitas³ Data ³ 04/04/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ DIGITACAO DAS RESTRICOES DE CREDITO DO PEDIDO              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ESPECIFICO PARA ABELHA RAINHA                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

#include "rwmake.ch"

user function abe014()
ccadastro:="Restricoes dos pedidos"
arotina  :={}
aadd(arotina,{"Pesquisar" ,"axpesqui"                    ,0,1})
aadd(arotina,{"Visualizar","axvisual"                    ,0,2})
aadd(arotina,{"Atualizar" ,'execblock("ABE014A",.f.,.f.)',0,3})
sc5->(dbsetorder(1))
sc5->(dbgotop())
mbrowse(6,1,22,75,"SC5",,"C5_NOTA")
return

user function abe014a()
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
	_crestric:=sc5->c5_restric
	@ 000,000 to 150,480 dialog odlg title "Restricoes do pedido"
	@ 010,010 say "Pedido"
	@ 010,050 get _cpedido  size 30,8  when .f.
	@ 025,010 say "Cliente"
	@ 025,050 get _ccliente size 30,8  when .f.
	@ 025,083 get _cloja    size 10,8  when .f.
	@ 025,102 get _cnome    size 130,8 when .f.
	@ 040,010 say "Restricoes"
	@ 040,050 get _crestric size 130,8 picture "@!"
	@ 060,050 bmpbutton type 1 action _grava()
	@ 060,100 bmpbutton type 2 action close(odlg)
	activate dialog odlg centered
endif
return

static function _grava()
sc5->(reclock("SC5",.f.))
sc5->c5_restric:=_crestric
sc5->(msunlock())
close(odlg)
return
