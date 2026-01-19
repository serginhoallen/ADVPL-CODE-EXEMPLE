#include "rwmake.ch"

user function HTCOTFRE()
ccadastro:="Atualização do Frete dos pedidos"
arotina  :={{"Pesquisar" ,"axpesqui"                    ,0,1},;
				{"Visualizar","axvisual"                    ,0,2},;
				{"Atualizar" ,'execblock("htcotacFree",.f.,.f.)',0,3}}
dbselectarea("SC5")
dbsetorder(1)
mbrowse(6,1,22,75,"SC5",,"C5_NOTA")
return

user function htcotacFree()
if ! empty(sc5->c5_nota)
	msginfo("Nota fiscal ja emitida para este pedido!")
else
	_cfilsa1:=xfilial("SA1")  
	_cfilsa4:=xfilial("SA4")
	sa1->(dbsetorder(1))  
	sa4->(dbsetorder(1))
	sa4->(dbseek(_cfilsa4+sc5->c5_transp))
	sa1->(dbseek(_cfilsa1+sc5->c5_cliente+sc5->c5_lojacli))
	_cpedido :=sc5->c5_num
	_ccliente:=sc5->c5_cliente
	_cloja   :=sc5->c5_lojacli
	_cnome   :=sa1->a1_nome
	_cobs    :=sc5->c5_frtinc   
	_ctransp :=sc5->c5_transp
	_cnometra:=sa4->a4_nome
	_ctpfrete:=if(sc5->c5_tpfrete=="F","FOB","CIF")
	@ 000,000 to 320,480 dialog odlg title "Valor do Frete"
	@ 010,010 say "Pedido"
	@ 010,050 get _cpedido  size 30,8  when .f.
	@ 025,010 say "Cliente"
	@ 025,050 get _ccliente size 30,8  when .f.
	@ 025,083 get _cloja    size 10,8  when .f.
	@ 025,102 get _cnome    size 130,8 when .f.
	@ 040,010 say "Valor do Frete"
	@ 040,050 get _cobs   size 130,8 picture "@E 999,999,999.99"  
	@ 055,010 say "Transportadora"         
	@ 055,050 get _ctransp  size 30,8 picture "@!" f3 "SA4" valid execblock("ABE018B",.f.,.f.)
	@ 065,050 get _cnometra size 130,8 when .f.
	@ 080,010 say "Tipo frete"
	@ 080,050 get _ctpfrete size 15,8 when .f.
	@ 095,050 bmpbutton type 1 action _grava()
	@ 095,100 bmpbutton type 2 action close(odlg)
	activate dialog odlg centered
endif
return 

user function abe018b()
_lok:=.t.
if existcpo("SA4",_ctransp)
	_cnometra:=sa4->a4_nome
else
	_lok:=.f.
endif
return(_lok)


static function _grava()
sc5->(reclock("SC5",.f.))
sc5->c5_frtinc:=_cobs     
sc5->c5_transp:=_ctransp
sc5->(msunlock())
close(odlg)
return
