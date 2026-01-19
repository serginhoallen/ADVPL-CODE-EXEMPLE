/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ABE035   ³ Autor ³ Heraildo C. de Freitas³ Data ³ 17/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ CONSULTA RESUMO DE VENDAS POR PERIODO                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ESPECIFICO PARA ABELHA RAINHA                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

#include "rwmake.ch"

#translate RGB( <nRed>, <nGreen>, <nBlue> ) => ;
              ( <nRed> + ( <nGreen> * 256 ) + ( <nBlue> * 65536 ) )

//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ//
//                        Low Intensity colors
//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ//

#define CLR_BLACK             0               // RGB(   0,   0,   0 )
#define CLR_BLUE        8388608               // RGB(   0,   0, 128 )
#define CLR_GREEN         32768               // RGB(   0, 128,   0 )
#define CLR_CYAN        8421376               // RGB(   0, 128, 128 )
#define CLR_RED             128               // RGB( 128,   0,   0 )
#define CLR_MAGENTA     8388736               // RGB( 128,   0, 128 )
#define CLR_BROWN         32896               // RGB( 128, 128,   0 )
#define CLR_HGRAY      12632256               // RGB( 192, 192, 192 )
#define CLR_LIGHTGRAY  CLR_HGRAY

//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ//
//                       High Intensity Colors
//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ//

#define CLR_GRAY        8421504               // RGB( 128, 128, 128 )
#define CLR_HBLUE      16711680               // RGB(   0,   0, 255 )
#define CLR_HGREEN        65280               // RGB(   0, 255,   0 )
#define CLR_HCYAN      16776960               // RGB(   0, 255, 255 )
#define CLR_HRED            255               // RGB( 255,   0,   0 )
#define CLR_HMAGENTA   16711935               // RGB( 255,   0, 255 )
#define CLR_YELLOW        65535               // RGB( 255, 255,   0 )
#define CLR_WHITE      16777215               // RGB( 255, 255, 255 )

#xcommand DEFINE FONT <oFont> ;
             [ NAME <cName> ] ;
             [ SIZE <nWidth>, <nHeight> ] ;
             [ <from:FROM USER> ] ;
             [ <bold: BOLD> ] ;
             [ <italic: ITALIC> ] ;
             [ <underline: UNDERLINE> ] ;
             [ WEIGHT <nWeight> ] ;
             [ OF <oDevice> ] ;
             [ NESCAPEMENT <nEscapement> ] ;
       => ;
          <oFont> := TFont():New( <cName>, <nWidth>, <nHeight>, <.from.>,;
                     [<.bold.>],<nEscapement>,,<nWeight>, [<.italic.>],;
                     [<.underline.>],,,,,, [<oDevice>] )


user function abe035()
_cfilsa1:=xfilial("SA1")
_cfilsc5:=xfilial("SC5")
_cfilsc6:=xfilial("SC6")
_cfilsf4:=xfilial("SF4")
sa1->(dbsetorder(1))
sc5->(dbsetorder(2))
sc6->(dbsetorder(1))
sf4->(dbsetorder(1))

_ddataini:=ctod("  /  /  ")
_ddatafim:=ctod("  /  /  ")
_dantini :=ctod("  /  /  ")
_dantfim :=ctod("  /  /  ")
@ 100,001 to 170,450 dialog odlg1 title "Resumo de vendas por periodo"
@ 005,005 say "Da data"
@ 005,035 get _ddataini size 35,8 valid _vdataini()
@ 005,080 say "Ate a data"
@ 005,110 get _ddatafim size 35,8 valid _vdatafim()
@ 020,005 say "Da data"
@ 020,035 get _dantini  size 35,8 valid _vantini()
@ 020,080 say "Ate a data"
@ 020,110 get _dantfim  size 35,8 valid _vantfim()
@ 005,160 bmpbutton type 1 action _consulta()
@ 005,195 bmpbutton type 2 action close(odlg1)
activate dialog odlg1
return

static function _consulta()
define font ofont name "COURIER NEW"
@ 160,001 to 320,550 dialog odlg2 title "Resumo de vendas por periodo"

_nquantant:=0
_nvalorant:=0
_nquantatu:=0
_nvaloratu:=0
processa({|| _vendas()})

_ncliant:=0
_ncliatu:=0
processa({|| _clientes()})

_nprmedant:=round(_nvalorant/_nquantant,3)
_nprmedatu:=round(_nvaloratu/_nquantatu,3)
_ndifquant:=((_nquantatu-_nquantant)/_nquantant)*100
_ndifvalor:=((_nvaloratu-_nvalorant)/_nvalorant)*100
_ndifcli  :=((_ncliatu-_ncliant)/_ncliant)*100
_ndifprmed:=((_nprmedatu-_nprmedant)/_nprmedant)*100

_cquantant:=transform(_nquantant,"@E 999,999")
_cvalorant:=transform(_nvalorant,"@E 999,999,999.99")
_ccliant  :=transform(_ncliant  ,"@E 999,999")
_cprmedant:=transform(_nprmedant,"@E 99,999,999.999")
_cquantatu:=transform(_nquantatu,"@E 999,999")
_cvaloratu:=transform(_nvaloratu,"@E 999,999,999.99")
_ccliatu  :=transform(_ncliatu  ,"@E 999,999")
_cprmedatu:=transform(_nprmedatu,"@E 99,999,999.999")
_cdifquant:=transform(_ndifquant,"@E 99999.99")
_cdifvalor:=transform(_ndifvalor,"@E 99999.99")
_cdifcli  :=transform(_ndifcli  ,"@E 99999.99")
_cdifprmed:=transform(_ndifprmed,"@E 99999.99")

@ 005,005 say "         "+dtoc(_dantini)+" a "+dtoc(_dantfim)+"   "+dtoc(_ddataini)+" a "+dtoc(_ddatafim)+"   Cresc." object ovar
ovar:setfont(ofont)
@ 015,005 say "Quant.               "+_cquantant+"               "+_cquantatu color CLR_HBLUE,CLR_WHITE object ovar
ovar:setfont(ofont)
if _ndifquant<0
	@ 015,180 say _cdifquant+" %" color CLR_HRED,CLR_WHITE object ovar
	ovar:setfont(ofont)
else
	@ 015,180 say _cdifquant+" %" color CLR_HBLUE,CLR_WHITE object ovar
	ovar:setfont(ofont)
endif
@ 030,005 say "Valor         "+_cvalorant+"        "+_cvaloratu color CLR_HBLUE,CLR_WHITE object ovar
ovar:setfont(ofont)
if _ndifvalor<0
	@ 030,180 say _cdifvalor+" %" color CLR_HRED,CLR_WHITE object ovar
	ovar:setfont(ofont)
else
	@ 030,180 say _cdifvalor+" %" color CLR_HBLUE,CLR_WHITE object ovar
	ovar:setfont(ofont)
endif
@ 045,005 say "Cadastro             "+_ccliant+"               "+_ccliatu color CLR_HBLUE,CLR_WHITE object ovar
ovar:setfont(ofont)
if _ndifcli<0
	@ 045,180 say _cdifcli+" %" color CLR_HRED,CLR_WHITE object ovar
	ovar:setfont(ofont)
else
	@ 045,180 say _cdifcli+" %" color CLR_HBLUE,CLR_WHITE object ovar
	ovar:setfont(ofont)
endif
@ 060,005 say "Pr.medio      "+_cprmedant+"        "+_cprmedatu color CLR_HBLUE,CLR_WHITE object ovar
ovar:setfont(ofont)
if _ndifprmed<0
	@ 060,180 say _cdifprmed+" %" color CLR_HRED,CLR_WHITE object ovar
	ovar:setfont(ofont)
else
	@ 060,180 say _cdifprmed+" %" color CLR_HBLUE,CLR_WHITE object ovar
	ovar:setfont(ofont)
endif
@ 005,230 bmpbutton type 1 action _sai()
activate dialog odlg2

/*
         99/99/99 a 99/99/99   99/99/99 a 99/99/99    Cresc. 
Quant.               999.999               999.999 99999,99%
Valor         999.999.999,99        999.999.999,99 99999,99%
Clientes             999.999               999.999 99999,99%
Pr.medio      99.999.999,999        99,999,999.999 99999,99%
*/
return

static function _vendas()
procregua(sc5->(lastrec()))
sc5->(dbseek(_cfilsc5+dtos(_dantini),.t.))
while ! sc5->(eof()) .and.;
		sc5->c5_filial==_cfilsc5 .and.;
		sc5->c5_emissao<=_dantfim
	incproc("Calculando vendas do periodo anterior... "+dtoc(sc5->c5_emissao))
	if ! sc5->c5_tipo$"BD"
		sc6->(dbseek(_cfilsc6+sc5->c5_num))
		while ! sc6->(eof()) .and.;
				sc6->c6_filial==_cfilsc6 .and.;
				sc6->c6_num==sc5->c5_num
			sf4->(dbseek(_cfilsf4+sc6->c6_tes))
			if sf4->f4_duplic=="S" .and.;
				sf4->f4_estoque=="S"
				_nquantant+=sc6->c6_qtdven
				_nvalorant+=sc6->c6_valor
			endif
			sc6->(dbskip())
		end
	endif
	sc5->(dbskip())
end
sc5->(dbseek(_cfilsc5+dtos(_ddataini),.t.))
while ! sc5->(eof()) .and.;
		sc5->c5_filial==_cfilsc5 .and.;
		sc5->c5_emissao<=_ddatafim
	incproc("Calculando vendas do periodo atual... "+dtoc(sc5->c5_emissao))
	if ! sc5->c5_tipo$"BD"
		sc6->(dbseek(_cfilsc6+sc5->c5_num))
		while ! sc6->(eof()) .and.;
				sc6->c6_filial==_cfilsc6 .and.;
				sc6->c6_num==sc5->c5_num
			sf4->(dbseek(_cfilsf4+sc6->c6_tes))
			if sf4->f4_duplic=="S" .and.;
				sf4->f4_estoque=="S"
				_nquantatu+=sc6->c6_qtdven
				_nvaloratu+=sc6->c6_valor
			endif
			sc6->(dbskip())
		end
	endif
	sc5->(dbskip())
end
return

static function _clientes()
procregua(sa1->(lastrec()))
sa1->(dbseek(_cfilsa1))
while ! sa1->(eof()) .and.;
		sa1->a1_filial==_cfilsa1
	incproc("Calculando clientes cadastrados...")
	if sa1->a1_dtcad>=_dantini .and.;
		sa1->a1_dtcad<=_dantfim
		_ncliant++
	elseif sa1->a1_dtcad>=_ddataini .and.;
			 sa1->a1_dtcad<=_ddatafim
		_ncliatu++
	endif
	sa1->(dbskip())
end
return

static function _sai()
close(odlg1)
close(odlg2)
return

static function _vdataini()
_lok:=.t.
if empty(_ddataini)
	_lok:=.f.
	msgstop("Data inicial deve ser informada!")
elseif ! empty(_ddatafim)
	if _ddataini>_ddatafim
		_lok:=.f.
		msgstop("Data inicial nao pode ser maior que data final!")
	else
		_ndias  :=(_ddatafim-_ddataini)+1
		_dantini:=_ddataini-_ndias
		_dantfim:=_ddatafim-_ndias
	endif
endif
return(_lok)

static function _vdatafim()
_lok:=.t.
if empty(_ddatafim)
	_lok:=.f.
	msgstop("Data final deve ser informada!")
else
	if _ddatafim<_ddataini
		_lok:=.f.
		msgstop("Data final nao pode ser menor que data inicial!")
	else
		_ndias  :=(_ddatafim-_ddataini)+1
		_dantini:=_ddataini-_ndias
		_dantfim:=_ddatafim-_ndias
	endif
endif
return(_lok)

static function _vantini()
_lok:=.t.
if empty(_dantini)
	_lok:=.f.
	msgstop("Data inicial deve ser informada!")
elseif ! empty(_dantfim)
	if _dantini>_dantfim
		_lok:=.f.
		msgstop("Data inicial nao pode ser maior que data final!")
	endif
endif
return(_lok)

static function _vantfim()
_lok:=.t.
if empty(_dantfim)
	_lok:=.f.
	msgstop("Data final deve ser informada!")
else
	if _dantfim<_dantini
		_lok:=.f.
		msgstop("Data final nao pode ser menor que data inicial!")
	endif
endif
return(_lok)

