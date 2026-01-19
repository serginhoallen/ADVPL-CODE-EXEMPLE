#include "rwmake.ch"
#include "protheus.ch"
#include "topconn.ch"   
#include "fileio.ch" 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MRPSCHD01() ºAutor  ³Luiz Fernando LFSS    º Data ³  23/09/2019º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                              							  º±±
±±º          ³			                                                  º±±    

*/  

User Function MRPSCHD1()
Private lErro,lMsErroAuto := .f.
// Abientando 
RpcClearEnv()
RPCSetType(3)
RpcSetEnv('01','01', Nil, Nil, "PCP" )
Conout('Inicio do MRP '+dtoc(dDatabase)+' Hora: '+time() )
// Abientando 
lBatch    := .T.  //-> Identifica MRP rodado em modo Batch
nTipoPer  :=  7   //-> Tipo de período 1=Diário;2=Semanal;3=Quinzenal;4=Mensal;5=Trimestral;6=Semestral;7=Diversos
nPeriodos := 20   //-> Quantidade de períodos
lPedidos  := .T.  //-> Considera Pedidos em Carteira
aTipo     := {}  //-> Array contendo Tipos de produtos a serem, se Nil, assume padrão
aGrupo    := {}  //-> Array contendo Grupos de produtos a serem considerados, se Nil, assume padrão
lGeraOpSc := .T.  //-> Gera/Não Gera OPs e SCs depois do cálculo da necessidade.
lLogMrp   := .T.  //-> Indica se monta log do MRP
cNumOpDig := "900001" //-> Número da Op Inicial
cDatabase := dtoc(dDatabase)
aPerOP := {1,3,5}
aPerSC := {1,3,5}
lMaxItemOp := .F.
aDataDiv := {}
//****************************
//* Monta a Tabela de Tipos  *
//****************************

dbSelectArea("SX5")
dbSeek(xFilial("SX5")+"02")
Conout('Tipos '+dtoc(dDatabase)+' Hora: '+time())
While (X5_FILIAL == xFilial("SX5")) .AND. (X5_TABELA == "02") .and. !Eof()
     AADD(aTipo,{.T.,SubStr(X5_chave,1,2)})
     sx5->(dbSkip())
End

//****************************
//* Monta a Tabela de Grupos *
//****************************
dbSelectArea("SBM")
dbSeek(xFilial("SBM"))

While (BM_FILIAL == xFilial("SBM")) .AND. !Eof()                    

  AADD(aGrupo,{.T.,SubStr(BM_GRUPO,1,4)})
  sbm->(dbSkip())
End 
Pergunte("MTA712",.f.)



MATA712(lBatch,{nTipoPer,nPeriodos,lPedidos,aTipo,aGrupo,lGeraOpSc,lLogMRP,cNumOpDig})
   
//RpcClearEnv()
conout('Fim do MRP '+dtoc(dDatabase)+' Hora: '+time())

Return Nil



