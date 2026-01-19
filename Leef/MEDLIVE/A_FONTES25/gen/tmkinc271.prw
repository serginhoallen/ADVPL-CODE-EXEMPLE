#include "protheus.ch"
#include "tbiconn.ch"

user function tmkinc271()

private lMsErroAuto := .f.                                       

//PREPARE ENVIRONMENT EMPRESA '99' FILIAL '01'

aCabec := {}            
aItens := {}            
alert('tmkinc271')
aAdd(aCabec,{"UA_CLIENTE"   ,"000001"                ,nil})          
aAdd(aCabec,{"UA_LOJA"      ,"01"                    ,nil})          
aAdd(aCabec,{"UA_OPERADO"   ,"000001"                ,nil})  //Codigo do Operador            
aAdd(aCabec,{"UA_OPER"      ,"2"                        ,nil})  //1-Faturamento 2-Orcamento 3-Atendimento           
aAdd(aCabec,{"UA_TMK"       ,"2"                        ,nil})  //1-Ativo 2-Receptivo           
aAdd(aCabec,{"UA_CONDPG"    ,"02 "                      ,nil})  //Condicao de Pagamento         
aAdd(aCabec,{"UA_TRANSP"    ,"0044  "                ,nil})  //Transportadora            
aAdd(aCabec,{"UA_ENDCOB"    ,"                                        "         ,nil})          
aAdd(aCabec,{"UA_BAIRROC"   ,"                    "                ,nil})          
aAdd(aCabec,{"UA_MUNC"      ,"               "                ,nil})          
aAdd(aCabec,{"UA_CEPC"      ,"        "                  ,nil})          
aAdd(aCabec,{"UA_ESTC"      ,"  "                      ,nil})          
aAdd(aCabec,{"UA_ENDENT"    ,"                                        "         ,nil})          
aAdd(aCabec,{"UA_BAIRROE"   ,"                    "                ,nil})          
aAdd(aCabec,{"UA_MUNE"      ,"               "                ,nil})          
aAdd(aCabec,{"UA_CEPE"      ,"        "                  ,nil})          
aAdd(aCabec,{"UA_ESTE"      ,"RJ"                    ,nil})          
aAdd(aCabec,{"UA_PROSPEC"   ,.F.                        ,nil})          
aAdd(aCabec,{"UA_DESCONT"   ,0                    ,nil})          
aAdd(aCabec,{"UA_FRETE"     ,0                    ,nil})          
aAdd(aCabec,{"UA_DESPESA"   ,0                  ,nil})                  

for nX := 1 to 1
 aLinha := {}                

 	aAdd(aLinha,{"UB_ITEM"      ,strZero(nX,2)    ,nil})
 	aAdd(aLinha,{"UB_NUM"       ,"000031"    	  ,nil})              
    aAdd(aLinha,{"UB_PRODUTO"   ,"00001          ",nil})              
    aAdd(aLinha,{"UB_QUANT"     ,10               ,nil})              
    aAdd(aLinha,{"UB_VRUNIT"    ,47               ,nil})              
    aAdd(aLinha,{"UB_VLRITEM"   ,470              ,nil})              
    aAdd(aLinha,{"UB_TES"       ,"501"            ,nil})              

    aAdd(aItens,aLinha)         
next nX     

U_ShowArray(aCabec)
U_ShowArray(aItens)

// -- inserido por alisson para testar exemplo enviado em chamado
//MSExecAuto( { |w,x,y,z| TMKA271(w,x,y,z) }, aCabec, aItens, 3 ,"2") // "2" Televendas
TMKA271(aCabec,aItens,3,"2")

if !lMsErroAuto 
 alert("Atendimento incluido com sucesso! ")        
    //"Atendimento incluido com sucesso! "
else    
 alert("Erro na inclusao!")     
    //"Erro na inclusao!"   
    mostraerro()    
    disarmTransaction() 
    break
endif

//RESET ENVIRONMENT

return