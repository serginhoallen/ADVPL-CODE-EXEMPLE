/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ABE022   ³ Autor ³ Heraildo C. de Freitas³ Data ³ 20/04/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ CONSULTA POSICAO DOS PEDIDOS DE VENDA                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ESPECIFICO PARA ABELHA RAINHA                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
#include "rwmake.ch"

user function abe022()
cperg:="ABE022"
_pergsx1()
if pergunte(cperg,.t.)
	_aesttmp:={}
	aadd(_aesttmp,{"DESC"    ,"C",20,00})
	aadd(_aesttmp,{"CPEDIDOS","C",07,00})
	aadd(_aesttmp,{"CQUANT"  ,"C",11,00})
	aadd(_aesttmp,{"CVALOR"  ,"C",15,00})
	aadd(_aesttmp,{"TIPO"    ,"C",01,00})
	
	_carqtmpa:=criatrab(_aesttmp,.t.)
	dbusearea(.t.,,_carqtmpa,"TMPA",.f.,.f.)

	_aesttmp:={}
	aadd(_aesttmp,{"PEDIDO" ,"C",06,00})
	aadd(_aesttmp,{"CLIENTE","C",40,00})
	aadd(_aesttmp,{"EMISSAO","D",08,00})
	aadd(_aesttmp,{"CQUANT" ,"C",07,00})
	aadd(_aesttmp,{"CVALOR" ,"C",15,00})
	aadd(_aesttmp,{"OCORREN","C",30,00})
	
	_cchave:="cliente+dtos(emissao)"
	_carqtmp1:=criatrab(_aesttmp,.t.)
	dbusearea(.t.,,_carqtmp1,"TMP1",.f.,.f.)
	_cindtmp1:=criatrab(,.f.)
	tmp1->(indregua("TMP1",_cindtmp1,_cchave,,,"Selecionando registros..."))
	
	_carqtmp2:=criatrab(_aesttmp,.t.)
	dbusearea(.t.,,_carqtmp2,"TMP2",.f.,.f.)
	_cindtmp2:=criatrab(,.f.)
	tmp2->(indregua("TMP2",_cindtmp2,_cchave,,,"Selecionando registros..."))
	
	_carqtmp3:=criatrab(_aesttmp,.t.)
	dbusearea(.t.,,_carqtmp3,"TMP3",.f.,.f.)
	_cindtmp3:=criatrab(,.f.)
	tmp3->(indregua("TMP3",_cindtmp3,_cchave,,,"Selecionando registros..."))
	
	_carqtmp4:=criatrab(_aesttmp,.t.)
	dbusearea(.t.,,_carqtmp4,"TMP4",.f.,.f.)
	_cindtmp4:=criatrab(,.f.)
	tmp4->(indregua("TMP4",_cindtmp4,_cchave,,,"Selecionando registros..."))
	
	_carqtmp5:=criatrab(_aesttmp,.t.)
	dbusearea(.t.,,_carqtmp5,"TMP5",.f.,.f.)
	_cindtmp5:=criatrab(,.f.)
	tmp5->(indregua("TMP5",_cindtmp5,_cchave,,,"Selecionando registros..."))
	
	_carqtmp6:=criatrab(_aesttmp,.t.)
	dbusearea(.t.,,_carqtmp6,"TMP6",.f.,.f.)
	_cindtmp6:=criatrab(,.f.)
	tmp6->(indregua("TMP6",_cindtmp6,_cchave,,,"Selecionando registros..."))
	
	_carqtmp7:=criatrab(_aesttmp,.t.)
	dbusearea(.t.,,_carqtmp7,"TMP7",.f.,.f.)
	_cindtmp7:=criatrab(,.f.)
	tmp7->(indregua("TMP7",_cindtmp7,_cchave,,,"Selecionando registros..."))
	
	processa({|| _pedidos()})
	
	_acamposa:={}
	aadd(_acamposa,{"DESC"    ,"Descricao","@!","20","00"})
	aadd(_acamposa,{"CPEDIDOS","Pedidos"  ,"@!","07","00"})
	aadd(_acamposa,{"CQUANT"  ,"Quant."   ,"@!","11","00"})
	aadd(_acamposa,{"CVALOR"  ,"Valor"    ,"@!","15","00"})
	
	_acampos1:={}
	aadd(_acampos1,{"PEDIDO"  ,"Pedido"    ,"@!","06","00"})
	aadd(_acampos1,{"CLIENTE" ,"Cliente"   ,"@!","40","00"})
	aadd(_acampos1,{"EMISSAO" ,"Emissao"   ,"@!","08","00"})
	aadd(_acampos1,{"CQUANT"  ,"Quant."    ,"@!","07","00"})
	aadd(_acampos1,{"CVALOR"  ,"Valor"     ,"@!","15","00"})
	aadd(_acampos1,{"OCORREN" ,"Ocorrencia","@!","30","00"})
	
	tmpa->(dbgotop())
	
	@ 020,001 to 220,450 dialog odlg1 title "Posicao dos pedidos de venda de "+dtoc(mv_par01)+" a "+dtoc(mv_par02)
	
	@ 002,002 to 080,223 browse "TMPA" fields _acamposa
	
	@ 085,002 bmpbutton type 1 action close(odlg1)
	@ 085,037 bmpbutton type 15 action _visual()
	
	activate dialog odlg1
	
	tmpa->(dbclosearea())
	ferase(_carqtmpa+".dbf")
	
	_cindtmp1:=_cindtmp1+tmp1->(ordbagext())
	tmp1->(dbclosearea())
	ferase(_carqtmp1+".dbf")
	ferase(_cindtmp1)
	
	_cindtmp2:=_cindtmp2+tmp2->(ordbagext())
	tmp2->(dbclosearea())
	ferase(_carqtmp2+".dbf")
	ferase(_cindtmp2)
	
	_cindtmp3:=_cindtmp3+tmp3->(ordbagext())
	tmp3->(dbclosearea())
	ferase(_carqtmp3+".dbf")
	ferase(_cindtmp3)
	
	_cindtmp4:=_cindtmp4+tmp4->(ordbagext())
	tmp4->(dbclosearea())
	ferase(_carqtmp4+".dbf")
	ferase(_cindtmp4)
	
	_cindtmp5:=_cindtmp5+tmp5->(ordbagext())
	tmp5->(dbclosearea())
	ferase(_carqtmp5+".dbf")
	ferase(_cindtmp5)
	
	_cindtmp6:=_cindtmp6+tmp6->(ordbagext())
	tmp6->(dbclosearea())
	ferase(_carqtmp6+".dbf")
	ferase(_cindtmp6)
	
	_cindtmp7:=_cindtmp7+tmp7->(ordbagext())
	tmp7->(dbclosearea())
	ferase(_carqtmp7+".dbf")
	ferase(_cindtmp7)
endif
return

static function _pedidos
procregua(sc5->(lastrec()))

_cfilsa1:=xfilial("SA1")
_cfilsc5:=xfilial("SC5")
_cfilsc6:=xfilial("SC6")
_cfilsc9:=xfilial("SC9")
_cfilsf4:=xfilial("SF4")
sa1->(dbsetorder(1))
sc5->(dbsetorder(2))
sc6->(dbsetorder(1))
sc9->(dbsetorder(1))
sf4->(dbsetorder(1))

_npedidos:=0
_nquant  :=0
_nvalor  :=0
_npedlib :=0
_nqtdlib :=0
_nvallib :=0
_npedcre :=0
_nqtdcre :=0
_nvalcre :=0
_npedest :=0
_nqtdest :=0
_nvalest :=0
_npedfat :=0
_nqtdfat :=0
_nvalfat :=0
_npedpen :=0
_nqtdpen :=0
_nvalpen :=0
_npedapt :=0
_nqtdapt :=0
_nvalapt :=0

sc5->(dbseek(_cfilsc5+dtos(mv_par01),.t.))
while ! sc5->(eof()) .and. sc5->c5_filial==_cfilsc5 .and.;
		sc5->c5_emissao<=mv_par02
	incproc("Verificando pedidos... "+dtoc(sc5->c5_emissao)+" - "+sc5->c5_num)
	if ! sc5->c5_tipo$"BD"
		_nquantp :=0
		_nvalorp :=0
		_nqtdlibp:=0
		_nvallibp:=0
		_nqtdcrep:=0
		_nvalcrep:=0
		_nqtdestp:=0
		_nvalestp:=0
		_nqtdfatp:=0
		_nvalfatp:=0
		_nqtdpenp:=0
		_nvalpenp:=0
		_nqtdaptp:=0
		_nvalaptp:=0
		_nqtdaux :=0
		_nvalaux :=0
		_lok     :=.f.
		_llib    :=.f.
		_lcre    :=.f.
		_lest    :=.f.
		_lfat    :=.f.
		_lpen    :=.f.
		_lapt    :=.t.
		sc6->(dbseek(_cfilsc6+sc5->c5_num))
		while ! sc6->(eof()) .and. sc6->c6_filial==_cfilsc6 .and.;
				sc6->c6_num==sc5->c5_num
			sf4->(dbseek(_cfilsf4+sc6->c6_tes))
			if sf4->f4_duplic=="S" .and. sf4->f4_estoque=="S"
				_lok:=.t.
				_nquant+=sc6->c6_qtdven
				_nvalor+=sc6->c6_valor
				_nquantp+=sc6->c6_qtdven
				_nvalorp+=sc6->c6_valor
				if sc9->(dbseek(_cfilsc9+sc6->c6_num+sc6->c6_item))
					while ! sc9->(eof()) .and. sc9->c9_filial==_cfilsc9 .and.;
							sc9->c9_pedido==sc6->c6_num .and. sc9->c9_item==sc6->c6_item
						if empty(sc9->c9_nfiscal)
							_llib:=.t.
							_nqtdlib+=sc9->c9_qtdlib
							_nvallib+=round(sc9->c9_qtdlib*sc9->c9_prcven,6)
							_nqtdlibp+=sc9->c9_qtdlib
							_nvallibp+=round(sc9->c9_qtdlib*sc9->c9_prcven,6)
							if sc9->c9_blcred=="01"
								_lapt:=.f.
								_lcre:=.t.
								_nqtdcre+=sc9->c9_qtdlib
								_nvalcre+=round(sc9->c9_qtdlib*sc9->c9_prcven,6)
								_nqtdcrep+=sc9->c9_qtdlib
								_nvalcrep+=round(sc9->c9_qtdlib*sc9->c9_prcven,6)
							endif
							if sc9->c9_blest=="02"
								_lapt:=.f.
								_lest:=.t.
								_nqtdest+=sc9->c9_qtdlib
								_nvalest+=round(sc9->c9_qtdlib*sc9->c9_prcven,6)
								_nqtdestp+=sc9->c9_qtdlib
								_nvalestp+=round(sc9->c9_qtdlib*sc9->c9_prcven,6)
							endif
							if empty(sc9->c9_blcred) .and. empty(sc9->c9_blest)
								_nqtdaux+=sc9->c9_qtdlib
								_nvalaux+=round(sc9->c9_qtdlib*sc9->c9_prcven,6)
							endif
						else
							_lapt:=.f.
							_lfat:=.t.
							_nqtdfat+=sc9->c9_qtdlib
							_nvalfat+=round(sc9->c9_qtdlib*sc9->c9_prcven,6)
							_nqtdfatp+=sc9->c9_qtdlib
							_nvalfatp+=round(sc9->c9_qtdlib*sc9->c9_prcven,6)
						endif
						sc9->(dbskip())
					end
				else
					_lapt:=.f.
					_lpen:=.t.
					_nqtdpen+=sc6->c6_qtdven
					_nvalpen+=sc6->c6_valor
					_nqtdpenp+=sc6->c6_qtdven
					_nvalpenp+=sc6->c6_valor
				endif
			endif
			sc6->(dbskip())
		end
		if _lok
			_npedidos++
			sa1->(dbseek(_cfilsa1+sc5->c5_cliente+sc5->c5_lojacli))
			tmp1->(dbappend())
			tmp1->pedido :=sc5->c5_num
			tmp1->cliente:=sa1->a1_nome
			tmp1->emissao:=sc5->c5_emissao
			tmp1->cquant :=transform(_nquantp,"@E 999,999")
			tmp1->cvalor :=transform(_nvalorp,"@E 999,999,999.99")
			tmp1->ocorren:=sc5->c5_ocorren
			if _lfat
				_npedfat++
				tmp2->(dbappend())
				tmp2->pedido :=sc5->c5_num
				tmp2->cliente:=sa1->a1_nome
				tmp2->emissao:=sc5->c5_emissao
				tmp2->cquant :=transform(_nqtdfatp,"@E 999,999")
				tmp2->cvalor :=transform(_nvalfatp,"@E 999,999,999.99")
				tmp2->ocorren:=sc5->c5_ocorren
			endif
			if _lpen
				_npedpen++
				tmp3->(dbappend())
				tmp3->pedido :=sc5->c5_num
				tmp3->cliente:=sa1->a1_nome
				tmp3->emissao:=sc5->c5_emissao
				tmp3->cquant :=transform(_nqtdpenp,"@E 999,999")
				tmp3->cvalor :=transform(_nvalpenp,"@E 999,999,999.99")
				tmp3->ocorren:=sc5->c5_ocorren
			endif
			if _llib
				_npedlib++
				tmp4->(dbappend())
				tmp4->pedido :=sc5->c5_num
				tmp4->cliente:=sa1->a1_nome
				tmp4->emissao:=sc5->c5_emissao
				tmp4->cquant :=transform(_nqtdlibp,"@E 999,999")
				tmp4->cvalor :=transform(_nvallibp,"@E 999,999,999.99")
				tmp4->ocorren:=sc5->c5_ocorren
			endif
			if _lcre
				_npedcre++
				tmp5->(dbappend())
				tmp5->pedido :=sc5->c5_num
				tmp5->cliente:=sa1->a1_nome
				tmp5->emissao:=sc5->c5_emissao
				tmp5->cquant :=transform(_nqtdcrep,"@E 999,999")
				tmp5->cvalor :=transform(_nvalcrep,"@E 999,999,999.99")
				tmp5->ocorren:=sc5->c5_ocorren
			endif
			if _lest
				_npedest++
				tmp6->(dbappend())
				tmp6->pedido :=sc5->c5_num
				tmp6->cliente:=sa1->a1_nome
				tmp6->emissao:=sc5->c5_emissao
				tmp6->cquant :=transform(_nqtdestp,"@E 999,999")
				tmp6->cvalor :=transform(_nvalestp,"@E 999,999,999.99")
				tmp6->ocorren:=sc5->c5_ocorren
			endif
			if _lapt
				_npedapt++
				_nqtdapt+=_nqtdaux
				_nvalapt+=_nvalaux
				tmp7->(dbappend())
				tmp7->pedido :=sc5->c5_num
				tmp7->cliente:=sa1->a1_nome
				tmp7->emissao:=sc5->c5_emissao
				tmp7->cquant :=transform(_nqtdaux,"@E 999,999")
				tmp7->cvalor :=transform(_nvalaux,"@E 999,999,999.99")
				tmp7->ocorren:=sc5->c5_ocorren
			endif
		endif
	endif
	sc5->(dbskip())
end
tmpa->(dbappend())
tmpa->desc    :="PEDIDOS DIGITADOS"
tmpa->cpedidos:=transform(_npedidos,"@E 999,999")
tmpa->cquant  :=transform(_nquant  ,"@E 999,999,999")
tmpa->cvalor  :=transform(_nvalor  ,"@E 999,999,999.99")
tmpa->tipo    :="1"

tmpa->(dbappend())
tmpa->desc    :="PEDIDOS FATURADOS"
tmpa->cpedidos:=transform(_npedfat,"@E 999,999")
tmpa->cquant  :=transform(_nqtdfat,"@E 999,999,999")
tmpa->cvalor  :=transform(_nvalfat,"@E 999,999,999.99")
tmpa->tipo    :="2"

tmpa->(dbappend())
tmpa->desc    :="LIBERAR CADASTRO"
tmpa->cpedidos:=transform(_npedpen,"@E 999,999")
tmpa->cquant  :=transform(_nqtdpen,"@E 999,999,999")
tmpa->cvalor  :=transform(_nvalpen,"@E 999,999,999.99")
tmpa->tipo    :="3"

tmpa->(dbappend())
tmpa->desc    :="PEDIDOS LIBERADOS"
tmpa->cpedidos:=transform(_npedlib,"@E 999,999")
tmpa->cquant  :=transform(_nqtdlib,"@E 999,999,999")
tmpa->cvalor  :=transform(_nvallib,"@E 999,999,999.99")
tmpa->tipo    :="4"

tmpa->(dbappend())
tmpa->desc    :="LIBERAR FINANCEIRO"
tmpa->cpedidos:=transform(_npedcre,"@E 999,999")
tmpa->cquant  :=transform(_nqtdcre,"@E 999,999,999")
tmpa->cvalor  :=transform(_nvalcre,"@E 999,999,999.99")
tmpa->tipo    :="5"

tmpa->(dbappend())
tmpa->desc    :="LIBERAR EXPEDICAO"
tmpa->cpedidos:=transform(_npedest,"@E 999,999")
tmpa->cquant  :=transform(_nqtdest,"@E 999,999,999")
tmpa->cvalor  :=transform(_nvalest,"@E 999,999,999.99")
tmpa->tipo    :="6"

tmpa->(dbappend())
tmpa->desc    :="APTOS A FATURAR"
tmpa->cpedidos:=transform(_npedapt,"@E 999,999")
tmpa->cquant  :=transform(_nqtdapt,"@E 999,999,999")
tmpa->cvalor  :=transform(_nvalapt,"@E 999,999,999.99")
tmpa->tipo    :="7"
return

static function _visual()
if tmpa->tipo=="1"
	tmp1->(dbgotop())
	_carq:="TMP1"
elseif tmpa->tipo=="2"
	tmp2->(dbgotop())
	_carq:="TMP2"
elseif tmpa->tipo=="3"
	tmp3->(dbgotop())
	_carq:="TMP3"
elseif tmpa->tipo=="4"
	tmp4->(dbgotop())
	_carq:="TMP4"
elseif tmpa->tipo=="5"
	tmp5->(dbgotop())
	_carq:="TMP5"
elseif tmpa->tipo=="6"
	tmp6->(dbgotop())
	_carq:="TMP6"
elseif tmpa->tipo=="7"
	tmp7->(dbgotop())
	_carq:="TMP7"
endif
	
@ 210,001 to 500,700 dialog odlg2 title tmpa->desc
	
@ 002,002 to 130,348 browse _carq fields _acampos1
	
@ 132,002 bmpbutton type 1 action close(odlg2)
	
activate dialog odlg2
return

static function _pergsx1()
_agrpsx1:={}
aadd(_agrpsx1,{cperg,"01","Da data            ?","mv_ch1","D",08,0,0,"G",space(60),"mv_par01"       ,space(15)        ,space(30),space(15),space(15)        ,space(30),space(15),space(15)        ,space(30),space(15),space(15)        ,space(30),space(15),space(15)        ,space(30),"   "})
aadd(_agrpsx1,{cperg,"02","Ate a data         ?","mv_ch2","D",08,0,0,"G",space(60),"mv_par02"       ,space(15)        ,space(30),space(15),space(15)        ,space(30),space(15),space(15)        ,space(30),space(15),space(15)        ,space(30),space(15),space(15)        ,space(30),"   "})
	
for _i:=1 to len(_agrpsx1)
	if ! sx1->(dbseek(_agrpsx1[_i,1]+_agrpsx1[_i,2]))
		sx1->(reclock("SX1",.t.))
		sx1->x1_grupo  :=_agrpsx1[_i,01]
		sx1->x1_ordem  :=_agrpsx1[_i,02]
		sx1->x1_pergunt:=_agrpsx1[_i,03]
		sx1->x1_variavl:=_agrpsx1[_i,04]
		sx1->x1_tipo   :=_agrpsx1[_i,05]
		sx1->x1_tamanho:=_agrpsx1[_i,06]
		sx1->x1_decimal:=_agrpsx1[_i,07]
		sx1->x1_presel :=_agrpsx1[_i,08]
		sx1->x1_gsc    :=_agrpsx1[_i,09]
		sx1->x1_valid  :=_agrpsx1[_i,10]
		sx1->x1_var01  :=_agrpsx1[_i,11]
		sx1->x1_def01  :=_agrpsx1[_i,12]
		sx1->x1_cnt01  :=_agrpsx1[_i,13]
		sx1->x1_var02  :=_agrpsx1[_i,14]
		sx1->x1_def02  :=_agrpsx1[_i,15]
		sx1->x1_cnt02  :=_agrpsx1[_i,16]
		sx1->x1_var03  :=_agrpsx1[_i,17]
		sx1->x1_def03  :=_agrpsx1[_i,18]
		sx1->x1_cnt03  :=_agrpsx1[_i,19]
		sx1->x1_var04  :=_agrpsx1[_i,20]
		sx1->x1_def04  :=_agrpsx1[_i,21]
		sx1->x1_cnt04  :=_agrpsx1[_i,22]
		sx1->x1_var05  :=_agrpsx1[_i,23]
		sx1->x1_def05  :=_agrpsx1[_i,24]
		sx1->x1_cnt05  :=_agrpsx1[_i,25]
		sx1->x1_f3     :=_agrpsx1[_i,26]
		sx1->(msunlock())
	endif
next
return
