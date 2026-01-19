#define NFE_PRIMEIRA	1
#define NFE_UNICA		3
#define NFE_MAE			5
#define NFE_FILHA		6

#define CONTAINER	1
#define PESO		2
#define MARCA		3

static cProcess	  := nil
static aContainer := nil
static nChoose

/*/{Protheus.doc} User Function EICDI154
	(Ponto de Entrada na geração da nota fiscal de importação)
	@type  function
	@author 
	@since 
	@version 
	@param ParamIXB,array,Argumentos do PE
	@obs
/*/

user function EICDI154
	do case
    case Alltrim(ParamIxb) == "GRAVACAO_SF1"
        AADD(aCab,{"F1_FRETE" ,0 ,Nil})
        AADD(aCab,{"F1_SEGURO" ,0 ,Nil})
    endcase
return
