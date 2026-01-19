#Include 'Protheus.ch'



User Function MTVLDACE()

Local lRet:=.T.
Local cZZUSRVSBC := AllTrim(SuperGetMV("ZZ_USRVSBC", .F., "000000"))
Local cZZCLASSPC := AllTrim(SuperGetMV("ZZ_CLASSPC", .F., "000000"))
Local cZZUSRVSPC := AllTrim(SuperGetMV("ZZ_USRVSPC", .F., "000000"))
Local cUserSC7 
Local cCodigos 
Local nI
Local nI2

cZZUSRVSBC:=Separa(cZZUSRVSBC,"|")
cZZUSRVSPC:=Separa(cZZUSRVSPC,"|")
u_:=" "
for nI:= 1 to len(cZZUSRVSBC)

    u_+=UsrRetName(alltrim(cZZUSRVSBC[nI]))+"|"

next nI 

for nI2:= 1 to len(cZZUSRVSPC)

    u_+=UsrRetName(alltrim(cZZUSRVSPC[nI2]))+"|"

next nI2 

cZZUSRVSBC:=u_
//valida se a chamada veio do pedido de compra
if FWIsInCallStack("MATA121")
    If FieldPos("C7_USERLGI") > 0
        cUserSC7:=FWLeUserlg("C7_USERLGI", 1)
        if !EMPTY(cUserSC7)
            cCodigos :=cUserSC7 + "|" + cZZUSRVSBC
            If !(cUserName  $ cCodigos)
                lRet:=.F.
                MsgStop("Usuario não pode vizualizar documentos anexados a esse pedido", "A T E N Ç A O")
            endif 
        endif
    endif 
endif

Return lRet
