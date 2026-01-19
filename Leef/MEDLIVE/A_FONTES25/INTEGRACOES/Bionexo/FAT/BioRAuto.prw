user function RBioAut
   local lJaResp:=.f.
   // BioToCCN quando resposta automatica bionexo
   // testa se ja foi respondida
   oObj := WSBionexoBeanService():New()
   dbSelectArea('SZ9')
   dbsetorder(2)  // filial+origem
   dbseek(xFilial("SZ9")+"B")
   // -- preenchimento de parametros para requisitar dados
   oObj:clogin     := alltrim(SZ9->Z9_USUARIO)
   oObj:cpassword  := alltrim(SZ9->Z9_SENHA)
   oObj:coperation := "WHS"
   oObj:cparameters:= "LAYOUT=WH"
   DbSelectArea("SZ7")
   dbsetorder(2) // filial+cod
   dbseek('0101ABIWWL')
   cXml:= u_fb110fat(SZ7->Z7_COD)
   oObj:cXml := cXml
   oObj:post()
   aParamWS := strTokArr(oObj:creturn,";")
   if len(aParamWS)>1
      cStatus  := aParamWS[1]
      cData   := aParamWS[2]
   else
      cStatus  := "-1"
      cData   := dtoc(date())
   endif
   ljaresp:=.f.
   if val(cStatus) < 0
      if len(aParamWS) >1
         cMsg     := aParamWS[3]
      else
         cMsg     := alltrim(aParamWS[1])
      endif
      lJaResp:=("CRIAR RESPOSTA"$UPPER(cMsg))
   else
      alert("nao deu erro")   
   ENDIF
return   
