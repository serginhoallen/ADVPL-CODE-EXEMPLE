//{HT} ================================================================================
//{HT} 000008 = User Function MA020ALT()
//{HT} 000055 = USER Function MMENS900
//{HT} 000064 = User Function MA020TOK()
//{HT} 000079 = USER FUNCTION VALSA2(tipo)
//{HT} 000163 = USER function valpis(a1)
//{HT} ================================================================================
User Function MA020ALT()
   //=====================================================//
   //NOMEAR: PE_CP020.PRW
   //NOMEFU: MA020ALT
   //INICIO:
   //APL001: Função de Validação da digitação, na inclusão, alteração ou exclusão do Fornecedor.
   //CHM001: Nas validações após a confirmação, antes da gravação do fornecedor,
   //DEP001: VALSA2()
   //PAR001:
   //ALT001:
   //=====================================================//
   Local lRetorno := .T.
   Local aInfo  := {}
   local HTa2Area := getarea()
   local j
 

   u_ponto("MA020ALT")
   dbSelectArea("SA2")
   dbSetOrder(1)
   dbSeek(xFilial("SA2")+M->A2_COD)
   For j:=1 to FCount()
      If FieldGet(FieldPos(FieldName(j))) <> &("M->"+(FieldName(j)))
         If Len(aInfo) == 0
            aadd(aInfo , "900-Campos alterados no cadastro do Fornecedor: " +M->A2_COD )
            aadd(aInfo , "pelo usuário: "+Substr(cUsuario,7,15) )
            aadd(aInfo , " " )
         Endif       
         tipovar:=ValType(FieldGet(FieldPos(FieldName(j))))  
         if tipovar=="U" .or. &("M->"+(FieldName(j)))==NIL
            aadd(aInfo , FieldName(j)+"=>Não pôde ser avaliado")
         else
	         If tipovar== "N"
	            cOld := Str(FieldGet(FieldPos(FieldName(j))))
	            cNew := Str(&("M->"+(FieldName(j))))
	         Elseif tipovar == "D"
	            cOld := DtoC(FieldGet(FieldPos(FieldName(j))))
	            cNew := DtoC(&("M->"+(FieldName(j))))
	         Elseif tipovar == "C"
	            cOld := FieldGet(FieldPos(FieldName(j)))
	            cNew := &("M->"+(FieldName(j)))
	         Else
	            cOld := ""
	            cNew := ""
	         Endif
   	      aadd(aInfo , FieldName(j) )
	         aadd(aInfo , "Conteúdo Anterior: "+cOld )
	         aadd(aInfo , "Novo Conteúdo....: "+cNew )
	      Endif
	   endif   
   Next
   MEnviaMail("900",aInfo)  // ENVIA MENSAGEM POR EMAIL
   RestArea(HTa2Area)
Return U_VALSA2("alt")
USER Function MMENS900
   Local m
   Local cMens := ""
   Local aInfo := PARAMIXB
   For m:=1 to Len(aInfo[1])
      cMens += aInfo[1][m]+CHR(13)+CHR(10)
   Next
Return cMens
//*******************************************************************
User Function MA020TOK()
   //=====================================================//
   //NOMEAR: PE_MA020TOK.PRW
   //NOMEFU: MA020TOK
   //INICIO:
   //APL001: Função de Validação da digitação, na inclusão, alteração ou exclusão do Fornecedor.
   //CHM001: Nas validações após a confirmação, antes da gravação do fornecedor,
   //DEP001: VALSA2()
   //PAR001:
   //ALT001:
   //=====================================================//
   u_ponto("MA020TOK")
RETURN U_VALSA2()
//*******************************************************************
USER FUNCTION VALSA2(tipo)
   //=====================================================//
   //NOMEAR: SA2.PRW
   //NOMEFU: VALSA2
   //INICIO:
   //APL001: Valida dados do cadastro de fornecedores
   //CHM001: PE_MT020TOK(); PE_MT020ALT()
   //DEP001: VALPIS();
   //PAR001:
   //ALT001: 05/07/11-validação do Pis junto com ALT e INC do cadastro de fornecedores.
   //=====================================================//
   Local lret := .T.
   Local sErr:=""
   Local aJatem:={}
   u_ponto("VALSA2")
   if M->A2_EST<>"EX"
      AJATEM:=U_SQL("SA2" , "A2_CGC+A2_INSCR" ,M->A2_CGC+M->A2_INSCR , {"A2_COD", "A2_NOME"})
      if len(aJatem)>0
         if !empty(aJatem[1]) .and. aJatem[1]<> M->A2_COD
            alert("Esta Combinação de CNPJ+I.E. já está em uso !")
            alert(aJatem[1]+"-"+alltrim(aJatem[2]))
            alert("A alteração/inclusão não será gravada !")
            return .f.
         endif
      endif
   ENDIF
   if m->a2_tipo=="F" // pessoa fisica
      if m->a2_tiporur<>"F"
         serr:=serr+" Tipo Contr.Soc."
      endif
      if m->a2_est=="EX"
         serr:=serr+" UF invalida."
      endif
      if m->a2_pais<>"105"
         serr:=serr+" Pais Invalido"
      endif
      if m->a2_reciss<>"N"
         serr:=serr+" Fisico nao retem ISS"
      endif
      IF LEN(ALLTRIM(M->A2_INSCR))>0 .AND. LEN(U_PMSONUM(M->A2_INSCR))<9
         serr:=serr+" Se não tem Insc.Est. deixe em branco"
      endif
      if m->a2_recinss<>"S"
         serr:=serr+" Fisico geralmente retem INSS"
      endif
      if m->a2_tpessoa<>"PF"
         serr:=serr+" Tipo de Pessoa Conflitante"
      endif
      if m->a2_recsest=="1" .and. empty(m->a2_codinss)
         serr:=serr+" Se tem SEST tem que ter Cod.INSS"
      endif
      if m->a2_calcirf<>"1"
         serr:=serr+" Calculo IRRF conflitante"
      endif
      if !empty(serr)
         alert(serr)
         alert(serr)
         alert(serr)
      endif
      if !u_valpis(m->a2_codinss)
         return .f.
      endif
   elseif m->a2_tipo=="J"
      if !empTy(m->a2_pfisica)
         serr:=serr+" Juridico não tem RG !"
      endif
      if !empty(serr)
         alert(serr)
         return .f.
      endif
   elseif m->a2_tipo=="X"
   else
      alert("Informe o Tipo de Pessoa !")
      return .f.
   endif
   IF M->A2_EST<>"EX"
      IF (EMPTY(M->A2_CGC))
         ALERT("Favor preencher CNPJ")
         lret:= .F.
      ENDIF
   ENDIF
Return (lret)
//*******************************************************************
USER function valpis(a1)
   //=====================================================//
   //NOMEAR: SA2.PRW
   //NOMEFU: VALPIS
   //INICIO:
   //APL001: utilizado nos cadastros de fornecedores (prestadores de servico) valida numero de PIS/PASEP
   //CHM001: valida do campo A2_CODINSS
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   local l1,l2,l3,l4,l5
   u_ponto("VALPIS")
   if empty(a1)
      return .t.
   endif  && vazio ok
   if len(alltrim(a1))<11
      alert("PIS/PASEP ou INSS Incorreto (DEVE TER 11 DIGITOS)!")
      return .f.
   endif  && >0 e <11 errado
   l1:=val(right(a1,1))
   l2:=0
   l3:=2
   for l4:=1 to 10
      l2+=(l3*val(substr(a1,11-l4,1)))
      if l3<9;l3++
      else   ;l3:=2
      endif
   next
   l6:=mod(l2,11)
   l5:=11-l6
   if l5>9
      l5:=0
   endif
   if l5<>l1
      tone(400,3)
      alert("PIS/PASEP ou INSS Incorreto !")
      return .f.
   endif
   // SE CORRETO VERIFICA SE JA NAO ESTA SENDO USADO.
   AREAPIS:=GETAREA()
   cQuery:=" SELECT A2_COD, A2_NOME FROM SA2010 WHERE D_E_L_E_T_=' ' "
   cQuery+=" AND A2_COD<>'"+M->A2_COD+"'AND A2_CODINSS='"+A1+"'"
   cQuery:=changequery(cquery)
   DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"VPIS",.F.,.T.)
   IF !eof()
      ALERT("Cod PIS em Uso no Cadastro : "+vpis->a2_cod)
      dbselectarea("VPIS")
      dbclosearea()
      restarea(areapis)
      return .f.
   endif
   dbselectarea("VPIS")
   dbclosearea()
   restarea(areapis)
return .t.
//*************************************************
