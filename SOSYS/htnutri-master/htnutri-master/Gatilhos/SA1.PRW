//{HT} ================================================================================
//{HT} 000009 = User Function eXML
//{HT} 000055 = User Function TFGE
//{HT} 000076 = Static Function trata
//{HT} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
User Function eXML
   //=====================================================//
   //MODULO:
   //NOMEAR: SA1.PRW
   //NOMEFU: EXML
   //INICIO: 01/01/11
   //APL001: Calcula o endereço como aparecerá no DANFE e carrega campo virtual A1_ENDXML
   //TABELA:
   //CHM001: Inicializador de campo A1_ENDXML
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local aHRet  := {"",0,"",""}
   Local cHEndereco
   Local cHEst
   Local cHComp
   Local sHXml
   if Inclui .or. Altera
      cHEndereco :=M->A1_END
      cHEst   :=M->A1_EST
      cHComp  :=M->A1_COMPLEM
      cHEndNot  :=M->A1_ENDNOT
   else
      cHEndereco :=SA1->A1_END
      cHEst   :=SA1->A1_EST
      cHComp  :=SA1->A1_COMPLEM
      cHEndNot  :=SA1->A1_ENDNOT
   endif
   //Campo ENDNOT indica que endereco participante mao esta no formato <logradouro>, <numero> <complemento>
   //Se tiver com 'S' somente o campo de logradouro sera atualizado (numero sera SN)
   If (cHEst== "DF" .Or. cHENDNOT == "1")
      aHRet[1] := cHEndereco
      aHRet[3] := "SN"
   Else
      aHRet := FisGetEnd(cHEndereco, cHEst)
   EndIf
   sHXml:=alltrim(aHRet[1])
   If aHRet[2]<>0
      sHXml:=sHXml+', '+aHRet[3]
   Else
      sHXml:=sHXml+', SN'
   EndIf
   sHXml:=sHXml+' '+alltrim(cHComp)
Return sHxml
User Function TFGE
   Private cEnder     := Space(60)
   Private cret1      := Space(60)
   Private cret2      := Space(60)
   Private cret3      := Space(60)
   Private cret4      := Space(60)
   Private cret5      := Space(60)
   SetPrvt("oDlg1","oSay1","oSay2","oGet1","oBtn1","oGet2","oGet3","oGet4","oGet5","oGet6")
   oDlg1      := MSDialog():New( 236,552,618,1136,"-TFGE",,,.F.,,,,,,.T.,,,.T. )
   oSay1      := TSay():New( 020,020,{||"Endereço"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay2      := TSay():New( 068,020,{||"Retornos"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet1      := TGet():New( 032,020,{|u| If(PCount()>0,cEnder:=u,cEnder)},oDlg1,250,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cEnder",,)
   oBtn1      := TButton():New( 044,020,"FisGetEnd",oDlg1,{||Trata()},037,012,,,,.T.,,"",,,,.F. )
   oGet2      := TGet():New( 080,020,{|u| If(PCount()>0,cret1:=u,cret1)},oDlg1,250,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cret1",,)
   oGet3      := TGet():New( 096,020,{|u| If(PCount()>0,cret2:=u,cret2)},oDlg1,250,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cret2",,)
   oGet4      := TGet():New( 112,020,{|u| If(PCount()>0,cret3:=u,cret3)},oDlg1,250,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cret3",,)
   oGet5      := TGet():New( 128,020,{|u| If(PCount()>0,cret4:=u,cret4)},oDlg1,250,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cret4",,)
   oGet6      := TGet():New( 144,020,{|u| If(PCount()>0,cret5:=u,cret5)},oDlg1,250,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cret5",,)
   oDlg1:Activate(,,,.T.)
Return
Static Function trata
   //Fisgetend recebe o endereço e a UF e retorna um array de 4 posicoes
   aret:=fisgetend(alltrim(cender),"RS")
   cret1:=aret[1]  // logradouro
   cret2:=aret[2]  // numero
   cret3:=aret[3]  // string numero
   cret4:=aret[4]  // logradouro
   cret5:=cret1+", "+ IIF(cret3<>"",cret3,"SN")
return
