
#DEFINE cEof chr(13) + chr(10)
 User Function WS_TST()

 local aPergs     := {}
 local aRet             := {}
 local oWS, aArray
 local cUrl := alltrim(GetNewPar("MV_SPEDURL","http://192.168.0.5:8080"))
 cUrl += "/NFESBRA.apw" 


 oWS := WSNFeSBRA():New()               
 oWS:_URL             := cUrl
 oWS:cUSERTOKEN        := "TOTVS"
 oWS:cID_ENT           := "000001"

 aadd( aPergs ,{1,"UF","RS","@!",'!Empty(mv_par01)',,'.T.',02,.T.})
 aadd( aPergs ,{1,"CNPJ",space(14),"99999999999999",'!Empty(mv_par02)',,'.T.',50,.T.})

 while .T. 
           
          if !( ParamBox(aPergs ,"UF e CNPJ",aRet) )
              exit
          endif

           oWS:cUF               := aRet[1]
           oWS:cCNPJ           := aRet[2]
           
           oWS:oWSCONSULTACONTRIBUINTERESULT:= NFESBRA_ARRAYOFNFECONSULTACONTRIBUINTE():New()
            
           if oWS:CONSULTACONTRIBUINTE()
           
                aArray := oWS:OWSCONSULTACONTRIBUINTERESULT:OWSNFECONSULTACONTRIBUINTE[1]
                
                MsgInfo(     iif(aArray:CRAZAOSOCIAL == NIL, "", aArray:cRAZAOSOCIAL) + cEof +;
                          iif(aArray:CCNPJ == NIL, "", aArray:CCNPJ) + cEof +;
                          iif(aArray:CIE == NIL, "", aArray:CIE) + cEof +;
                          iif(aArray:CIEATUAL == NIL, "", aArray:CIEATUAL) + cEof +;     
                          iif(aArray:CREGIMEAPURACAO == NIL, "", aArray:CREGIMEAPURACAO) + cEof +;     
                          iif(aArray:CSITUACAO == NIL, "", aArray:CSITUACAO) + cEof +;
                          iif(aArray:CUF == NIL, "", aArray:CUF) + cEof +;
                          iif(aArray:DBAIXA == NIL, "", dtoc(aArray:DBAIXA)), "Achou!" )     
           
                if aArray:OWSENDERECO != NIL
                     MsgInfo( iif(aArray:OWSENDERECO:CBAIRRO == NIL, "", aArray:OWSENDERECO:CBAIRRO) + cEof +;
                               iif(aArray:OWSENDERECO:CCEP == NIL, "", aArray:OWSENDERECO:CCEP) + cEof +;
                               iif(aArray:OWSENDERECO:CCODIGOMUNICIPIO == NIL, "", aArray:OWSENDERECO:CCODIGOMUNICIPIO) + cEof +;
                               iif(aArray:OWSENDERECO:CCOMPLEMENTO == NIL, "", aArray:OWSENDERECO:CCOMPLEMENTO) + cEof +;
                               iif(aArray:OWSENDERECO:CLOGRADOURO == NIL, "", aArray:OWSENDERECO:CLOGRADOURO) + cEof +;
                               iif(aArray:OWSENDERECO:CMUNICIPIO == NIL, "", aArray:OWSENDERECO:CMUNICIPIO) + cEof +;
                               iif(aArray:OWSENDERECO:CNUMERO == NIL, "", aArray:OWSENDERECO:CNUMERO) , "Endereço" )
                endif          
           else
                CERRO := GetWSCError()
                conout("Erro: "+ CERRO)
                MsgStop(CERRO,"Erro")
           endif
 enddo

 RETURN
 
 
