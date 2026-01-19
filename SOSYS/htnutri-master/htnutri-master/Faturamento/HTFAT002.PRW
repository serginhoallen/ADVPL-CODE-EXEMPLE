#include "rwmake.ch"
#include "topconn.ch"

user function HTFAT002()
nordem  :=""
tamanho :="M"
limite  :=132
titulo  :="RELACAO DE PEDIDOS PARA COTACAO DE FRETE"
cdesc1  :="Este programa ira emitir a relacao de pedidos para cotacao de frete"
cdesc2  :=""
cdesc3  :=""
cstring :="SC6"
areturn :={"Zebrado",1,"Administracao",1,2,1,"",1}
nomeprog:="HTFAT002"
wnrel   :="HTFAT002"
alinha  :={}
nlastkey:=0
lcontinua:=.t.

cperg:=""

wnrel:=setprint(cstring,wnrel,cperg,@titulo,cdesc1,cdesc2,cdesc3,.f.,"",.t.,tamanho,"",.f.)

if nlastkey==27
	set filter to
	return
endif

setdefault(areturn,cstring)

ntipo:=if(areturn[4]==1,15,18)

if nlastkey==27
	set filter to
	return
endif

rptstatus({|| rptdetail()})
return

//*******************************************
//Funcao rptdetail - impressao do relatorio
//*******************************************

static function rptdetail()
cbcont:=0
m_pag :=1
li    :=80
cbtxt :=space(10)

cabec1:="PEDIDO  VALOR FRETE CLIENTE   P    PESO QUANT.          VALOR TRANSP CIDADE               UF   NF   CONHEC SERIE"
cabec2:=""

_cfilsa1:=xfilial("SA1")
_cfilsb1:=xfilial("SB1")
_cfilsc5:=xfilial("SC5")
_cfilsc6:=xfilial("SC6")
_cfilsc9:=xfilial("SC9")
_cfilsf4:=xfilial("SF4")
sa1->(dbsetorder(1))
sb1->(dbsetorder(1))
sc5->(dbsetorder(1))
sc6->(dbsetorder(1))
sc9->(dbsetorder(1))
sf4->(dbsetorder(1))

processa({|| _querys()})

setprc(0,0)

setregua(sc5->(lastrec()))

_ntotped:=0
_ntotpeso:=0
_ntotquant:=0
_ntotfrete:=0
_ccliant:=space(8)
//_npfrete:=getmv("MV_PFRETE")

tmp1->(dbgotop())
while ! tmp1->(eof()) .and.;
		lcontinua
	incregua()
	sa1->(dbseek(_cfilsa1+tmp1->cliente+tmp1->loja))
	sc6->(dbseek(_cfilsc6+tmp1->pedido))
	sf4->(dbseek(_cfilsf4+sc6->c6_tes))
   SB1->(dbSeek(xFilial()+SC6->C6_PRODUTO))
   	
  //	_nvalfrete:=round(tmp1->valor*_npfrete,2)
	
	if prow()==0 .or. prow()>55
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,ntipo)
	endif
	@ prow()+1,000 PSAY tmp1->pedido
	if tmp1->cliente+tmp1->loja==_ccliant
		@ prow(),006 PSAY "c" // COMPLEMENTO
	endif
	@ prow(),008   PSAY "___________"
	@ prow(),020   PSAY tmp1->cliente+"/"+tmp1->loja
	@ prow(),030   PSAY sa1->a1_pessoa
	@ prow(),032   PSAY tmp1->peso  picture "@E 9999.9999"
	@ prow(),040   PSAY tmp1->quant picture "@E 999999"
	//@ prow(),047   PSAY _nvalfrete picture "@E 999,999,999.99"
	@ prow(),062   PSAY tmp1->transp
	@ prow(),069   PSAY substr(sa1->a1_mun,1,20)
	@ prow(),090   PSAY sa1->a1_est
	@ prow(),093   PSAY "______"
	@ prow(),100   PSAY "______"
//	@ prow(),109   PSAY if(sf4->f4_nrlivro=="9","X","2")
  // If SB1->B1_TIPO == "BJ"
   //    @ prow(),111   PSAY "Bj"
   //Else
    //   @ prow(),111   PSAY "Co"
   //EndIf
	
	_ntotped++
	_ntotpeso+=tmp1->peso
	_ntotquant+=tmp1->quant
//	_ntotfrete+=_nvalfrete
	_ccliant:=tmp1->cliente+tmp1->loja
	tmp1->(dbskip())
	if labortprint
		@ prow()+2,000 PSAY "***** CANCELADO PELO OPERADOR *****"
		lcontinua:=.f.
	endif
end

if prow()>0 .and.;
	lcontinua
	@ prow()+1,000 PSAY replicate("-",limite)
	@ prow()+1,000 PSAY str(_ntotped,4)+" PEDIDO(S)"
	@ prow(),032   PSAY _ntotpeso  picture "@E 9999.9999"
	@ prow(),040   PSAY _ntotquant picture "@E 99999999"
	@ prow(),047   PSAY _ntotfrete picture "@E 999,999,999.99"
	roda(cbcont,cbtxt)
endif

tmp1->(dbclosearea())

set device to screen

if areturn[5]==1
	set print to
	dbcommitall()
	ourspool(wnrel)
endIf

ms_flush()
return

static function _querys()
procregua(1)

incproc("Selecionando pedidos...")

_cquery:=" SELECT"
_cquery+=" C6_NUM PEDIDO,C6_CLI CLIENTE,C6_LOJA LOJA,"
_cquery+=" SUM(C6_QTDVEN*B1_PESO) PESO,SUM(C6_QTDVEN) QUANT,"
_cquery+=" SUM(C6_QTDVEN*C6_PRCVEN) VALOR,C5_TRANSP TRANSP"
_cquery+=" FROM "
_cquery+=  retsqlname("SB1")+" SB1,"
_cquery+=  retsqlname("SC5")+" SC5,"
_cquery+=  retsqlname("SC6")+" SC6"
_cquery+=" WHERE"
_cquery+="     SB1.D_E_L_E_T_<>'*'"
_cquery+=" AND SC5.D_E_L_E_T_<>'*'"
_cquery+=" AND SC6.D_E_L_E_T_<>'*'"
_cquery+=" AND B1_FILIAL='"+_cfilsb1+"'"
_cquery+=" AND C5_FILIAL='"+_cfilsc5+"'"
_cquery+=" AND C6_FILIAL='"+_cfilsc9+"'"
_cquery+=" AND C6_NOTA='      '"
_cquery+=" AND C6_NUM=C5_NUM"
_cquery+=" AND C5_TPFRETE<>'F'"
_cquery+=" AND C6_PRODUTO=B1_COD"
_cquery+=" GROUP BY C6_NUM,C6_CLI,C6_LOJA,C5_TRANSP"
_cquery+=" ORDER BY C6_CLI,C6_LOJA,C6_NUM"

_cquery:=changequery(_cquery)

tcquery _cquery alias "TMP1" new
tcsetfield("TMP1","PESO"   ,"N",07,2)
tcsetfield("TMP1","QUANT"  ,"N",06,0)
tcsetfield("TMP1","VALOR"  ,"N",12,2)
return

/*
PEDIDO  VALOR FRETE CLIENTE   P    PESO QUANT.          VALOR TRANSP CIDADE               UF   NF   CONHEC SERIE
999999X ___________ 999999/99 X 9999,99 999999 999.999.999,99 999999 XXXXXXXXXXXXXXXXXXXX XX ______ ______   X
*/
