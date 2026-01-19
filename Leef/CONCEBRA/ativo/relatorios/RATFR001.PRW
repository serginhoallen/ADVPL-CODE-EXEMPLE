#include "TOTVS.CH"   
#include "Fileio.ch"   
#INCLUDE "topconn.ch"     

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±/ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±=Programa  = RATFR001 = Autor = Diego Bueno           = Data = 31/01/15 =±±
±±vƒƒƒƒƒƒƒƒƒƒ˜ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ˜ƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±=Locacao   = GWAYA            =Contato = diego@gwaya.com                =±±
±±vƒƒƒƒƒƒƒƒƒƒ˜ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±=Descricao = Impress„o do Mapa de Imobilizado.                          =±±
±±=          = Utilizado para apoio na conciliacao do Ativo Fixo X Ctb.   =±±
±±=          =                                      			          =±±
±±vƒƒƒƒƒƒƒƒƒƒ˜ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±=Parametros=                                      				      =±±
±±vƒƒƒƒƒƒƒƒƒƒ˜ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±=Retorno   = NIL                                                        =±±
±±vƒƒƒƒƒƒƒƒƒƒ˜ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±=Aplicacao = SIGAPCP                                                    =±±
±±vƒƒƒƒƒƒƒƒƒƒ˜ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±=Uso       = Bradel                                                    =±±
±±vƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒ¬ƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±=Analista Resp.=  Data  = Bops = Manutencao Efetuada                    =±±
±±vƒƒƒƒƒƒƒƒƒƒƒƒƒƒ˜ƒƒƒƒƒƒƒƒ˜ƒƒƒƒƒƒ˜ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±=              =  /  /  =      =                                        =±±
±±=              =  /  /  =      =                                        =±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
???????????????????????????????????????????????????????????????????????????*/

User Function RATFR001()

///ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//= Declaracao de Variaveis                                             =
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Local   aArea 		:= GetArea()
Local   cQry          := ""
Local   cEol          := chr(13)+chr(10)

Private cPerg       := "CATFR001  "

////////////////////////////////////////////////////////////////////////
///Cria as perguntas no SX1
////////////////////////////////////////////////////////////////////////
ValidPerg()
if !Pergunte(cPerg,.t.)
	return
endif

cFilialDe     := mv_par01
cFilialAte    := mv_par02
cGrupoDe      := mv_par03
cGrupoAte     := mv_par04
cBaseDe 	  := mv_par05
cBaseAte      := mv_par06
cChapaDe      := mv_par07
cChapaAte     := mv_par08
cTipoDe       := mv_par09
cTipoAte      := mv_par10
cContaDe      := mv_par11
cContaAte     := mv_par12 
cCCustoDe     := mv_par13
cCCustoAte    := mv_par14
dAquisiDe     := DtoS(mv_par15)
dAquisiAte    := DtoS(mv_par16)
dBaixaDe      := DtoS(mv_par17)
dBaixaAte     := DtoS(mv_par18)

cQry:="	    SELECT N1_FILIAL, N3_TIPO, N1_CBASE, N1_ITEM, N3_CCONTAB,N3_CDEPREC,N3_CCDEPR,N3_CCORREC, "+cEOL
cQry+="	            N3_CCUSTO,N1_AQUISIC,N1_CHAPA,N1_NFISCAL,N1_NSERIE,N1_DESCRIC,N1_VLAQUIS, "+cEOL
cQry+="	            N3_AMPLIA1,(N3_VORIG1+N3_AMPLIA1) AS ATUALIZADO,N3_TPDEPR,N3_TXDEPR1,N3_VRCBAL1,N3_VRCMES1, "+cEOL
cQry+="	            N3_VRDMES1,N3_VRCACM1,N3_VRDACM1, N3_VORIG1+N3_AMPLIA1-N3_VRDACM1 AS RESIDUAL,N1_BAIXA,N1_STATUS,N3_VORIG1,N3_VRDBAL1   "+cEOL
cQry+="	          FROM  "+RetSqlName("SN1")+" SN1     "+cEOL
cQry+="	            LEFT JOIN  "+RetSqlName("SN3")+" SN3 ON N3_FILIAL = N1_FILIAL AND N3_CBASE = N1_CBASE "+cEOL
cQry+="	                AND N3_ITEM = N1_ITEM  "+cEOL
cQry+="	                AND SN1.D_E_L_E_T_ = SN3.D_E_L_E_T_ "+cEOL
cQry+="	        WHERE SN1.D_E_L_E_T_ <> '*' "+cEOL
cQry+="	            AND N1_FILIAL BETWEEN '"+cFilialDe+"' AND '"+cFilialAte+"' "+cEOL
cQry+="	            AND N1_GRUPO   BETWEEN '"+cGrupoDe+"' AND '"+cGrupoAte+"' "+cEOL
cQry+="	            AND N1_CBASE  BETWEEN '"+cBaseDe+"' AND '"+cBaseAte+"' "+cEOL
cQry+="	            AND N1_CHAPA  BETWEEN '"+cChapaDe+"' AND '"+cChapaAte+"' "+cEOL
cQry+="	            AND N3_TIPO  BETWEEN '"+cTipoDe+"' AND '"+cTipoAte+"' "+cEOL
cQry+="	            AND N3_CCONTAB  BETWEEN '"+cContaDe+"' AND '"+cContaAte+"' "+cEOL
cQry+="	            AND N3_CCUSTO  BETWEEN '"+cCCustoDe+"' AND '"+cCCustoAte+"' "+cEOL
cQry+="	            AND N1_AQUISIC  BETWEEN '"+dAquisiDe+"' AND '"+dAquisiAte+"' "+cEOL
cQry+="	            AND N1_BAIXA BETWEEN '"+dBaixaDe+"' AND '"+dBaixaAte+"' "+cEOL
cQry+="	    GROUP BY  N1_FILIAL, N3_TIPO, N1_CBASE, N1_ITEM, N3_CCONTAB,N3_CDEPREC,N3_CCDEPR,N3_CCORREC, "+cEOL
cQry+="	            N3_CCUSTO,N1_AQUISIC,N1_CHAPA,N1_NFISCAL,N1_NSERIE,N1_DESCRIC,N1_VLAQUIS, "+cEOL
cQry+="	            N3_AMPLIA1,N1_VLAQUIS+N3_AMPLIA1,N3_TPDEPR,N3_TXDEPR1,N3_VRCBAL1,N3_VRCMES1, "+cEOL
cQry+="	            N3_VRDMES1,N3_VRCACM1,N3_VRDACM1, N1_VLAQUIS,N3_AMPLIA1,N3_VRDACM1,N1_BAIXA,N1_STATUS,N3_VORIG1,N3_VRDBAL1      "+cEOL

cQry := ChangeQuery(cQry)
	
if Select("TRB") > 0
	TRB->(DbCloseArea())
endif

//MemoWrite("C:\temp\catfr001.sql",cQry)
	
TcQuery cQry New Alias "TRB"  // cria o arquivo temporario

TcSetField("TRB","N3_TXDEPR1","N",TamSx3("N3_TXDEPR1")[1],TamSx3("N3_TXDEPR1")[2])
TcSetField("TRB","N3_VRCBAL1","N",TamSx3("N3_VRCBAL1")[1],TamSx3("N3_VRCBAL1")[2])
TcSetField("TRB","N3_VRDMES1","N",TamSx3("N3_VRDMES1")[1],TamSx3("N3_VRDMES1")[2])
TcSetField("TRB","N3_VRCACM1","N",TamSx3("N3_VRCACM1")[1],TamSx3("N3_VRCACM1")[2])
TcSetField("TRB","N1_VLAQUIS","N",TamSx3("N1_VLAQUIS")[1],TamSx3("N1_VLAQUIS")[2])
TcSetField("TRB","N3_AMPLIA1","N",TamSx3("N3_AMPLIA1")[1],TamSx3("N3_AMPLIA1")[2])
TcSetField("TRB","ATUALIZADO","N",TamSx3("N3_AMPLIA1")[1],TamSx3("N3_AMPLIA1")[2])
TcSetField("TRB","N3_VORIG1","N",TamSx3("N3_VORIG1")[1],TamSx3("N3_VORIG1")[2])
TcSetField("TRB","RESIDUAL","N",TamSx3("N3_AMPLIA1")[1],TamSx3("N3_AMPLIA1")[2])            
TcSetField("TRB","N3_VRDBAL1","N",TamSx3("N3_VRDBAL1")[1],TamSx3("N3_VRDBAL1")[2])            

TcSetField("TRB","N1_BAIXA","D",8,0)                                                       
TcSetField("TRB","N1_AQUISIC","D",8,0)

dbSelectArea("TRB") 
TRB->(dbGoTop())

fATFR01Excel() // Gera em planilha excel
	
TRB->(DbCloseArea())
RestArea(aArea)
Return         


/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±/ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±=Programa   = ValidPerg  = Autor = Diego Bueno               = Data =20/03/2014=±±
±±vƒƒƒƒƒƒƒƒƒƒƒ˜ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±=Descricao  = Cria perguntas no SX1	                                         =±±
±±vƒƒƒƒƒƒƒƒƒƒƒ˜ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±=Observacao =                                                                  =±±
±±=           =                                                                  =±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
??????????????????????????????????????????????????????????????????????????????????*/

Static Function ValidPerg()
_sAlias	:=	Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg 	:=	PADR(cPerg,10)

putSx1(     cPerg,"01","Filial De           ?","."     ,"."       ,"mv_CH1","C",04,0,0,"G","","YM0","","","MV_PAR01","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"02","Filial Ate          ?","."     ,"."       ,"mv_CH2","C",04,0,0,"G","","YM0","","","MV_PAR02","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"03","Grupo de            ?","."     ,"."       ,"mv_CH3","C",04,0,0,"G","","SNG","","","MV_PAR03","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"04","Grupo Ate           ?","."     ,"."       ,"mv_CH4","C",04,0,0,"G","","SNG","","","MV_PAR04","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"05","Cod. Bem De         ?","."     ,"."       ,"mv_CH5","C",10,0,0,"G","","","","","MV_PAR05","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"06","Cod. Bem Ate        ?","."     ,"."       ,"mv_CH6","C",10,0,0,"G","","","","","MV_PAR06","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"07","Plaqueta De         ?","."     ,"."       ,"mv_CH7","C",06,0,0,"G","","","","","MV_PAR07","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"08","Plaqueta Ate        ?","."     ,"."       ,"mv_CH8","C",06,0,0,"G","","","","","MV_PAR08","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"09","Tipo De             ?","."     ,"."       ,"mv_CH9","C",02,0,0,"G","","G1","","","MV_PAR09","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"10","Tipo Ate            ?","."     ,"."       ,"mv_CHA","C",02,0,0,"G","","G1","","","MV_PAR10","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"11","Conta De            ?","."     ,"."       ,"mv_CHB","C",20,0,0,"G","","CT1","","","MV_PAR11","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"12","Conta Ate           ?","."     ,"."       ,"mv_CHC","C",20,0,0,"G","","CT1","","","MV_PAR12","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"13","C.Custo Ate         ?","."     ,"."       ,"mv_CHD","C",09,0,0,"G","","CTT","","","MV_PAR13","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"14","C.Custo Ate         ?","."     ,"."       ,"mv_CHE","C",09,0,0,"G","","CTT","","","MV_PAR14","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"15","Data Aquisicao De   ?","."     ,"."       ,"mv_CHF","D",08,0,0,"G","","","","","MV_PAR15","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"16","Data Aquisicao Ate  ?","."     ,"."       ,"mv_CHG","D",08,0,0,"G","","","","","MV_PAR16","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"17","Data Baixa De       ?","."     ,"."       ,"mv_CHH","D",08,0,0,"G","","","","","MV_PAR17","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"18","Data Baixa Ate      ?","."     ,"."       ,"mv_CHI","D",08,0,0,"G","","","","","MV_PAR18","","","","","","","","","","","","","","","","")

dbSelectArea(_sAlias)

Return  

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±?Programa  CATFR01Excel   ?Autor =Diego Bueno      ? Data =  20/03/14   ?±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕp±±
±±?Desc.     = Gera a impress„o em planilha eletronica.                   ?±±
±±?          =                                                            ?±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕp±±
±±?Uso       = Crememel                                                   ?±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
?????????????????????????????????????????????????????????????????????????????
*/
Static Function fATFR01Excel()
Local oFWMSExcel := FWMSExcel():New()
Local oMsExcel
Local aCells
Local cType
Local cColumn
Local cFile
Local cFileTMP
Local cPicture
Local lTotal
Local nRow
Local nRows
Local nField
Local nFields
Local nAlign
Local nFormat
Local uCell
Local _aHeadXls :={}
Local _aColsXls :={} 
 
Local cWorkSheet := "Mapa de Imobilizado "+AllTrim(SM0->M0_FILIAL)+" em "+DtoC(Date())+" as "+Time()
Local cTable     := cWorkSheet
Local lTotalize  := .F.
Local lPicture   := .F.
Local cStatus 	 := ""

dbSelectArea("TRB") 
TRB->(dbGoTop())

_aHeadXls := {"Filial","Tipo","Cod Bem","Item","Conta","Cta Desp Dep","Cta Dep Acum","Conta Correc","Centro de Custo","Data de Aquisicao", ;
		"Plaqueta","Nota Fiscal","Serie","Descricao","Valor de Aquisicao","Ampliacao","Valor Atualizado","Tipo Depr.", ;
		"Tx.An.Depr.1","Corre Bal M1","Corre Mes M1","Depr Mes M1","Depre Bal M1","Corr Acum M1","Depr.Acum M1"," Valor Residual","Data de Baixa","Status"} 

While !TRB->(Eof())

	if TRB->N1_STATUS == '0'
		cStatus := "Pendente de classificacao"
	elseif TRB->N1_STATUS =='1'	
		cStatus := "Em Uso"
	elseif TRB->N1_STATUS =='2'
		cStatus := "Bloqueado por usuario"
	elseif TRB->N1_STATUS =='3'
		cStatus := "Bloqueado por local"
	elseif TRB->N1_STATUS =='4'
		cStatus := "Transferencia interna entre filiais"
	endif

	aAdd(_aColsXls,{TRB->N1_FILIAL,TRB->N3_TIPO,TRB->N1_CBASE,TRB->N1_ITEM,TRB->N3_CCONTAB,TRB->N3_CDEPREC, ;
           TRB->N3_CCDEPR,TRB->N3_CCORREC,TRB->N3_CCUSTO,TRB->N1_AQUISIC,TRB->N1_CHAPA,TRB->N1_NFISCAL, ;
           TRB->N1_NSERIE,TRB->N1_DESCRIC,TRB->N3_VORIG1,TRB->N3_AMPLIA1,TRB->ATUALIZADO,TRB->N3_TPDEPR, ;
           TRB->N3_TXDEPR1,TRB->N3_VRCBAL1,TRB->N3_VRCMES1,TRB->N3_VRDMES1,TRB->N3_VRDBAL1,TRB->N3_VRCACM1,TRB->N3_VRDACM1,TRB->RESIDUAL,TRB->N1_BAIXA, cStatus })
	TRB->(DbSkip())		
	
End

If Len(_aColsXls) > 0
	 
	BEGIN SEQUENCE
	 
	oFWMSExcel:AddworkSheet(cWorkSheet)
	oFWMSExcel:AddTable(cWorkSheet,cTable)
	      
	nFields := Len( _aHeadXls )
	For nField := 1 To nFields
	      cType   := "C"
	      cType := ValType(_aColsXls[1][nField])
	      nAlign  := IF(cType=="C",1,IF(cType=="N",3,2))
	      nFormat := IF(cType=="D",4,IF(cType=="N",2,1))
	      cColumn := _aHeadXls[nField]
	      lTotal  := .F. // ( lTotalize .and. cType == "N" )
	      oFWMSExcel:AddColumn(@cWorkSheet,@cTable,@cColumn,@nAlign,@nFormat,@lTotal)
	Next nField 
	 
	oFWMSExcel:CBGCOLOR2LINE := '#FFFFFF'
	oFWMSExcel:CBGCOLORLINE  := '#FFFFFF'
	 
	aCells := Array(nFields)
	nRows  := Len( _aColsXls )
	For nRow := 1 To nRows
	      IncProc("Gerando planilha.. [Linha: "+TRANSFORM(nRow,"@E 999999")+"]")
	     For nField := 1 To nFields
	          uCell := _aColsXls[nRow][nField]
	          If Valtype(uCell) == "D" .AND. EMPTY(uCell)
	                aCells[nField] := space(8)
	          Else
	                aCells[nField] := uCell
	          Endif
	     Next nField
	     oFWMSExcel:AddRow(@cWorkSheet,@cTable,aClone(aCells))
	Next nRow
	oFWMSExcel:Activate()
	 
	cFile := ( CriaTrab( NIL, .F. ) + ".xls" )
	 
	While File( cFile )
	     cFile := ( CriaTrab( NIL, .F. ) + ".xls" )
	End While
	 
	oFWMSExcel:GetXMLFile( cFile )
	oFWMSExcel:DeActivate()
	 
	IF .NOT.( File( cFile ) )
	     cFile := ""
	     BREAK
	EndIF
	 
	cFileTMP := ( GetTempPath() + cFile )
	IF .NOT.( __CopyFile( cFile , cFileTMP ) )
	     fErase( cFile )
	     cFile := ""
	     BREAK
	EndIF
	 
	fErase( cFile )
	 
	cFile := cFileTMP
	 
	IF .NOT.( File( cFile ) )
	     cFile := ""
	     BREAK
	EndIF
	 
	IF .NOT.( ApOleClient("MsExcel") )
	     BREAK
	EndIF
	 
	oMsExcel:= MsExcel():New()
	oMsExcel:WorkBooks:Open( cFile )
	oMsExcel:SetVisible( .T. )
	oMsExcel:= oMsExcel:Destroy()
	END SEQUENCE
	 
	oFWMSExcel := FreeObj( oFWMSExcel )

else
	MsgInfo("Não há dados para serem impressos!","VERIFIQUE OS PARAMETROS") 

endif
Return( cFile )