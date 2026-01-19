//{HT} ================================================================================
//{HT} 000011 = User Function CmpNFS(pcNota, pcSerie, pcForne)
//{HT} 000162 = Static Function GravaSai
//{HT} 000207 = Static Function cargasai
//{HT} 000282 = Static function Atumen1
//{HT} 000302 = Static Function F3A4S
//{HT} ================================================================================
#include "PROTHEUS.CH"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
User Function CmpNFS(pcNota, pcSerie, pcForne)
   //=====================================================//
   //NOMEAR: INFNFSAI.PRW
   //NOMEFU: CMPNFS
   //INICIO: 23/03/11
   //APL001: dados complementares da nota de SAIDA
   //CHM001: Menu Principal, PE_M460FIM
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local aArea    := GetArea()
   Private cCnpjFor   := Space(14)
   Private cCnpjTra   := Space(14)
   Private cCodCli    := Space(6)
   Private cCodTra    := Space(6)
   Private cEspecie   := Space(15)
   Private cMensa
   Private cMunCli    := Space(15)
   Private cNomCli    := Space(40)
   Private cNomMot    := Space(15)
   Private cNomTra    := Space(25)
   Private cNota      := Space(9)
   Private cNumPed    := Space(6)
   Private cNumCont   := Space(6)
   Private cVeicul1   := Space(7)
   Private cVeicul2   := Space(7)
   Private cVeicul3   := Space(7)
   Private cSerie     := Space(3)
   Private cUfpl1     := Space(2)
   Private cUfpl2     := Space(2)
   Private cUfpl3     := Space(2)
   Private cMarca     := Space(15)
   Private cNumero    := Space(10)
   Private nBaseIcm   := 0
   Private nPbruto    := 0
   Private nPliqui    := 0
   Private nValbrut   := 0
   Private nValCof    := 0
   Private nValIcm    := 0
   Private nValmerc   := 0
   Private nValPis    := 0
   Private nVolume    := 0
   Private nFriAli    := 0
   Private nFriBas    := 0
   Private nFriIcm    := 0
   Private nFriVal    := 0
   Private nFrete     := 0
   Private oXML
   IF pcSerie=='0  '
      // conhecimento de frete eletronico
      return .t.
   endif
   SetPrvt("oDlg1" ,"oPanel1" ,"oGrp1" ,"oFld1" ,"oMGet1","oBtn3" ,"oBtn1" ,"oBtn2")
   SetPrvt("oSay1"  ,"oSay2"  ,"oSay3" ,"oSay4" ,"oSay5" ,"oSay6" ,"oSay8" ,"oSay9" ,"oSay10" ,"oSay11" ,"oSay12" ,"oSay13" ,"oSay14" ,"oSay15" )
   SetPrvt("oSay16" ,"oSay17" ,"oSay18","oSay20","oSay21","oSay22","oSay23","oSay24","oSay25" ,"oSay26" ,"oSay27" ,"oSay28"  ,"oSay29" ,"oSay30" )
   SetPrvt("oSay31" ,"oSay32" ,"oSay33","oSay34")
   SetPrvt("oGet1" ,"oGet2"  ,"oGet3" ,"oGet4" ,"oGet5" ,"oGet6" ,"oGet7" ,"oGet8" ,"oGet9"  ,"oGet10" ,"oGet11" ,"oGet12" ,"oGet13" ,"oGet14" ,"oGet15" )
   SetPrvt("oGet16" ,"oGet17"  ,"oGet18","oGet19","oGet20","oGet21","oGet22","oGet23","oGet24" ,"oGet25" ,"oGet26" ,"oGet27" ,"oGet28" ,"oGet29" ,"oGet30" )
   SetPrvt("oGet31" ,"oGet32" ,"oGet33","oGet34", "oGet35")
   if pcNota<>NIL
      cNota  :=pcNota
      cSerie :=pcSerie
      cCodCli :=pcForne
   endif
   oDlg1      := MSDialog():New( 106,271,670,966,"Informações do Documento de Saída",,,.F.,,,,,,.T.,,,.T. )
   oPanel1    := TPanel():New( 004,000,"DADOS COMPLEMENTARES NOTA DE SAIDA",oDlg1,,.F.,.F.,,,344,020,.T.,.F. )
   oFld1      := TFolder():New( 044,004,{"Destinatário","Mensagens"},{},oDlg1,,,,.T.,.F.,340,230,)
   oMGet1     := TMultiGet():New( 012,012,{|u| If(PCount()>0,cMensa:=u,cMensa)},oFld1:aDialogs[2],312,150,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.F.,,,.F.,,  )
   oBtn3      := TButton():New( 080,272,"GRAVA",oFld1:aDialogs[1],{||Gravasai()},037,012,,,,.T.,,"",,,,.F. )
   oBtn4      := TButton():New( 100,272,"SAI",oFld1:aDialogs[1],{||oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   if cSerie$"Y  ,Z  "
      // CTR INTERNO NAO TEM PREVIEW
   ELSE
      oBtn2      := TButton():New( 028,292,"Imprime",oDlg1,{||u_DfeHt1(sf2->f2_doc, sf2->f2_serie, sf2->f2_cliente, 2 )},037,012,,,,.T.,,"",,,,.F. )
   ENDIF
   oBtn5      := TButton():New( 180,180,"ATUALIZA",oFld1:aDialogs[2],{||Atumen1()},037,012,,,,.T.,,"",,,,.F. )
   oGrp1      := TGroup():New( 136,008,220,332,"Valores",oFld1:aDialogs[1],CLR_BLACK,CLR_WHITE,.T.,.F. )
   oSay1 := TSay():New( 028,008,{||"Serie :"}   ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet1 := TGet():New( 028,040,{|u| If(PCount()>0,cSerie:=u,cSerie)}  ,oDlg1,020,008,'',    ,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cSerie",,)
   oSay2 := TSay():New( 028,065,{||"Nota"}    ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet2 := TGet():New( 028,100,{|u| If(PCount()>0,cNota:=u,cNota)}  ,oDlg1,060,008,'',{||cargasai()},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cNota",,)
   oSay3 := TSay():New( 028,180,{||"Cod.Clie:"} ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet3 := TGet():New( 028,210,{|u| If(PCount()>0,cCodCli:=u,cCodCli)},oDlg1,032,008,'',    ,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SA1","cCodCli",,)
   oSay4 := TSay():New( 012,008,{||"Cod.Clie"}   ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet4 := TGet():New( 012,048,{|u| If(PCount()>0,cCodCli:=u,cCodCli)} ,oFld1:aDialogs[1],032,008,''    ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cCodCli",,)
   oSay5 := TSay():New( 012,088,{||"Razao S."}  ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet5 := TGet():New( 012,116,{|u| If(PCount()>0,cNomCli:=u,cNomCli)} ,oFld1:aDialogs[1],128,008,''    ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cNomCli",,)
   oSay6 := TSay():New( 024,008,{||"CNPJ"}    ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet6 := TGet():New( 024,048,{|u| If(PCount()>0,cCnpjFor:=u,cCnpjFor)},oFld1:aDialogs[1],060,008,''    ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cCnpjFor",,)
   oSay7 := TSay():New( 024,128,{||"Municipio"}  ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet7 := TGet():New( 024,168,{|u| If(PCount()>0,cMunCli:=u,cMunCli)} ,oFld1:aDialogs[1],076,008,''    ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cMunCli",,)
   oSay8 := TSay():New( 024,252,{||"Ped.Vend"}  ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet8 := TGet():New( 024,280,{|u| If(PCount()>0,cNumPed:=u,cNumPed)} ,oFld1:aDialogs[1],048,008,''    ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cNumPed",,)
   oSay9 := TSay():New( 048,008,{||"Transportador"} ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,036,008)
   oGet9 := TGet():New( 048,048,{|u| If(PCount()>0,cCodTra:=u,cCodTra)} ,oFld1:aDialogs[1],032,008,'',{||F3A4S()},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SA4","cCodTra",,)
   oGet10:= TGet():New( 048,096,{|u| If(PCount()>0,cNomTra:=u,cNomTra)} ,oFld1:aDialogs[1],104,008,''    ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cNomTra",,)
   oSay10:= TSay():New( 048,212,{||"CNPJ"}    ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet11:= TGet():New( 048,252,{|u| If(PCount()>0,cCnpjTra:=u,cCnpjTra)},oFld1:aDialogs[1],076,008,''    ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cCnpjTra",,)
   oSay11:= TSay():New( 060,008,{||"Placa 1"}   ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet12:= TGet():New( 060,048,{|u| If(PCount()>0,cVeicul1:=u,cVeicul1)},oFld1:aDialogs[1],060,008,'@!'  ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"DA3","cVeicul1",,)
   oSay12:= TSay():New( 060,136,{||"UF Placa1"}  ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet13:= TGet():New( 060,168,{|u| If(PCount()>0,cUfpl1:=u,cUfpl1)}  ,oFld1:aDialogs[1],024,008,'@!'   ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cUfpl1",,)
   oSay13:= TSay():New( 072,008,{||"Placa 2"}   ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet14:= TGet():New( 072,048,{|u| If(PCount()>0,cVeicul2:=u,cVeicul2)},oFld1:aDialogs[1],060,008,'@!'   ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cVeicul2",,)
   oSay14:= TSay():New( 072,136,{||"UF Placa2"}  ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet15:= TGet():New( 072,168,{|u| If(PCount()>0,cUfpl2:=u,cUfpl2)}  ,oFld1:aDialogs[1],024,008,'@!'   ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cUfpl2",,)
   oSay15:= TSay():New( 084,008,{||"Placa 3"}   ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet16:= TGet():New( 084,048,{|u| If(PCount()>0,cVeicul3:=u,cVeicul3)},oFld1:aDialogs[1],060,008,'@!'   ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cVeicul3",,)
   oSay16:= TSay():New( 084,136,{||"UF Placa3"}  ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet17:= TGet():New( 084,168,{|u| If(PCount()>0,cUfpl3:=u,cUfpl3)}  ,oFld1:aDialogs[1],024,008,'@!'   ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cUfpl3",,)
   oSay17:= TSay():New( 096,008,{||"Volumes"}   ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet18:= TGet():New( 096,048,{|u| If(PCount()>0,nVolume:=u,nVolume)} ,oFld1:aDialogs[1],060,008,'999999'  ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nVolume",,)
   oSay18:= TSay():New( 096,136,{||"Especie"}   ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet19:= TGet():New( 096,168,{|u| If(PCount()>0,cEspecie:=u,cEspecie)},oFld1:aDialogs[1],060,008,'@!'   ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cEspecie",,)
   oSay19:= TSay():New( 108,008,{||"P.Bruto"}   ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet20:= TGet():New( 108,048,{|u| If(PCount()>0,nPbruto:=u,nPbruto)} ,oFld1:aDialogs[1],060,008,'9999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nPbruto",,)
   oSay20:= TSay():New( 108,136,{||"P.Liquido"}  ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet21:= TGet():New( 108,168,{|u| If(PCount()>0,nPliqui:=u,nPliqui)} ,oFld1:aDialogs[1],060,008,'9999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nPliqui",,)
   oSay21:= TSay():New( 120,008,{||"Motorista"}  ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet22:= TGet():New( 120,048,{|u| If(PCount()>0,cNomMot:=u,cNomMot)} ,oFld1:aDialogs[1],060,008,'@!'   ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cNomMot",,)
   oSay22:= TSay():New( 120,136,{||"Marca"    }  ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet23:= TGet():New( 120,168,{|u| If(PCount()>0,cMarca:=u,cMarca)} ,oFld1:aDialogs[1],060,008,'@!'   ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cMarca",,)
   oSay23:= TSay():New( 120,242,{||"Numero"   }  ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet24:= TGet():New( 120,270,{|u| If(PCount()>0,cNumero:=u,cNumero)} ,oFld1:aDialogs[1],060,008,'@!' ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cNumero",,)
   oSay24   := TSay():New( 144,016,{||"Vlr.Mercadoria"} ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,044,008)
   oSay25   := TSay():New( 156,016,{||"Vlr.Bruto"}    ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,044,008)
   oSay26   := TSay():New( 168,016,{||"Base ICM"}    ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay27   := TSay():New( 180,016,{||"Vlr. ICM"}    ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay28   := TSay():New( 192,016,{||"PIS"}       ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay29   := TSay():New( 204,016,{||"COFINS"}      ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay30   := TSay():New( 144,140,{||"Frete Incluído"} ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay31   := TSay():New( 156,140,{||"Base Frt Inc.."} ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay32   := TSay():New( 168,140,{||"Aliq Frt Inc.."} ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay33  := TSay():New( 180,140,{||"ICM  Frt Inc.."} ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay34   := TSay():New( 192,140,{||"Frete"}       ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet25:= TGet():New( 144,060,{|u| If(PCount()>0,nValmerc:=u,nValmerc)},oGrp1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nValmerc",,)
   oGet26:= TGet():New( 156,060,{|u| If(PCount()>0,nValbrut:=u,nValbrut)},oGrp1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nValbrut",,)
   oGet27:= TGet():New( 168,060,{|u| If(PCount()>0,nBaseIcm:=u,nBaseIcm)},oGrp1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nBaseIcm",,)
   oGet28:= TGet():New( 180,060,{|u| If(PCount()>0,nValIcm:=u,nValIcm)} ,oGrp1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nValIcm",,)
   OGet29:= TGet():New( 192,060,{|u| If(PCount()>0,nValPis:=u,nValPis)} ,oGrp1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nValPis",,)
   oGet30:= TGet():New( 204,060,{|u| If(PCount()>0,nValCof:=u,nValCof)} ,oGrp1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nValCof",,)
   oGet31:= TGet():New( 144,180,{|u| If(PCount()>0,nFriIcm:=u,nFriIcm)} ,oGrp1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nFriIcm",,)
   oGet32:= TGet():New( 156,180,{|u| If(PCount()>0,nFriAli:=u,nFriAli)} ,oGrp1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nFriAli",,)
   oGet33:= TGet():New( 168,180,{|u| If(PCount()>0,nFriBas:=u,nFriBas)} ,oGrp1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nFriBas",,)
   oGet34:= TGet():New( 180,180,{|u| If(PCount()>0,nFriVal:=u,nFriVal)} ,oGrp1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nFriVal",,)
   OGet35:= TGet():New( 192,180,{|u| If(PCount()>0,nFrete:=u,nFrete)}   ,oGrp1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nFrete",,)
   oDlg1:Activate(,,,.T.)
   RestArea(aArea)
return
Static Function GravaSai
   if !empty(SF2->F2_chvnfe)
      Alert("Nota Transmitida não pode ser alterada !!")
      Return .t.
   endif
   dbselectarea("SF2")
   dbsetorder(1)
   dbseek(xFilial("SF2")+cNota+cSerie)
   if !Found()
      alert("Nota não localizada !")
      return .t.
   endif
   dbselectarea("SF2")
   reclock("SF2",.f.)
   SF2->F2_transp :=cCodTra
   SF2->F2_VEICUL1:=cVeicul1
   SF2->F2_ESTPLA :=cUfPl1
   SF2->F2_VEICUL2:=cVeicul2
   SF2->F2_ESTPLA2:=cUfPl2
   SF2->F2_VEICUL3:=cVeicul3
   SF2->F2_ESTPLA3:=cUfPl3
   SF2->F2_VOLUME1:=nVolume
   SF2->F2_ESPECI1:=cEspecie
   SF2->F2_PBRUTO :=nPBruto
   SF2->F2_PLIQUI :=nPliqui
   SF2->F2_MOTORIS:=cNomMot
   SF2->F2_NUMERO :=cNumero
   SF2->F2_MARCA :=cMarca
   msunlock()
   dbselectarea("SD2")
   dbsetorder(3)  // filial+doc+serie+cliente
   dbseek(sf2->f2_filial+sf2->f2_doc+sf2->f2_serie+sf2->f2_cliente)
   IF !EMPTY(sd2->d2_pedido)
      dbselectarea("SC5")
      dbsetorder(1)
      dbseek(sd2->d2_filial+sd2->d2_pedido)
      if sc5->c5_transp<>sf2->f2_transp
         reclock("SC5",.f.)
         sc5->c5_transp:=sf2->f2_transp
         msunlock()
      endif
   ENDIF
   dbselectarea("SF2")
   alert("Dados Gravados !")
Return
Static Function cargasai
   Local lPesagem  := .F.
   Local cOper     := ""
   cNota:=padl(alltrim(cnota),9,"0")
   dbselectarea("SF2")
   dbsetorder(1)
   dbseek(xFilial("SF2")+cNota+cSerie)
   if !Found()
      alert("Nota não localizada !")
      return .t.
   endif
   if !empty(SF2->F2_chvnfe)
      Alert("Nota Transmitida não pode ser alterada !!")
   endif
   dbselectarea("SA1")
   dbsetorder(1)
   dbseek(xFilial("SA1")+SF2->F2_CLIENTE)
   dbselectarea("SA4")
   dbsetorder(1)
   dbseek(xFilial("SA4")+SF2->F2_transp)
   dbselectarea("SD2")
   dbsetorder(3) // filial+doc+serie+cliente
   dbseek(SF2->F2_FILIAL+SF2->F2_DOC+SF2->F2_SERIE)
   dbselectarea("SC6")
   dbsetorder(1)
   dbseek(SD2->D2_FILIAL+SD2->D2_PEDIDO)
   DbSelectArea("SB1")
   DbSetOrder(1)
   cCodCli  :=SF2->F2_cliente
   cNomCli  :=SA1->A1_nome
   cCnpjFor :=SA1->A1_cgc
   cMunCli  :=SA1->A1_mun
   cCodTra  :=SF2->F2_transp
   cCnpjTra :=SA4->A4_CGC
   cNumPed  :=SD2->D2_PEDIDO
   cNomTra  :=sA4->a4_nome
   cVeicul1 :=SF2->F2_VEICUL1
   cUfpl1   :=SF2->F2_ESTPLA
   cVeicul2 :=SF2->F2_VEICUL2
   cUfpl2   :=SF2->F2_ESTPLA2
   cVeicul3 :=SF2->F2_VEICUL3
   cUfpl3   :=SF2->F2_ESTPLA3
   cNomMot  :=SF2->F2_MOTORIS
   nValmerc :=SF2->F2_VALMERC
   nValbrut :=SF2->F2_VALBRUT
   nBaseIcm :=SF2->F2_BASEICM
   nValIcm  :=SF2->F2_VALICM
   nValPis  :=SF2->F2_VALIMP5
   nValCof  :=SF2->F2_VALIMP6
   nFriIcm  :=SF2->F2_FriIcm
   nFriAli  :=SF2->F2_FriAli
   nFriBas  :=SF2->F2_FriBas
   nFriVal  :=SF2->F2_FriVal
   cMarca  :=SF2->F2_MARCA
   cNumero  :=SF2->F2_NUMERO
   nFrete   :=SF2->F2_Frete
   if !empty(sf2->f2_chvnfe)
      cEspecie :=SF2->F2_ESPECI1
      nPbruto :=SF2->F2_PBRUTO
      nPliqui :=SF2->F2_PLIQUI
      nVolume :=SF2->F2_VOLUME1
   else
      DbSelectArea("SD2")
      DbSetOrder(3)
      DO WHILE SD2->(!Eof()) .AND. SD2->D2_DOC  == SF2->F2_DOC .AND. SD2->D2_SERIE == SF2->F2_SERIE
         SB1->( DbSeek(xFilial("SB1")+ SD2->D2_COD ) )
         nPLiqui+= ( SB1->B1_PESO * SD2->D2_QUANT )   //PESO LIQUIDO
         nPBruto+= ( SB1->B1_PESBRU * SD2->D2_QUANT )    //PESO BRUTO
         nVolume+= SD2->D2_QUANT
         SD2->(DbSkip())
      Enddo
      cESPECIE  := POSICIONE("SAH",1,xFilial("SAH")+SD2->D2_UM,"AH_DESCPO")
   endif
   Atumen1()
Return
Static function Atumen1
   //APL001: força geração do XML para carregar mensagens fiscais
   //=====================================================//
   if cSerie$"Y  ,Z  "
      // frete interno não tem mensagens.
      return
   endif
   cerr:=""
   cwar:=""
   PARAMIXB :={{"1",dDatabase,cSerie, cNota, SF2->F2_CLIENTE,SF2->F2_loja,{}},"4.00", "2", {'',''}}
   aXML   :=u_XmlNfeSef("1",cSerie,cNota,SF2->F2_CLIENTE,SF2->F2_loja)  
/*   
	Default cTipo     := PARAMIXB[1,1] // PARAMIXB[1]
	Default cSerie    := PARAMIXB[1,3] // PARAMIXB[3]
	Default cNota     := PARAMIXB[1,4] // PARAMIXB[4]
	Default cClieFor  := PARAMIXB[1,5] // PARAMIXB[5]
	Default cLoja     := PARAMIXB[1,6] // PARAMIXB[6]    
	aMotivoCont 	  := PARAMIXB[1,7]
	cVerAmb     	  := PARAMIXB[2]
	cAmbiente		  := PARAMIXB[3]                  
	DEFAULT cNotaOri  := PARAMIXB[4,1]                  
	DEFAULT cSerieOri := PARAMIXB[4,2]
*/	
	   
   oXML   :=XmlParser(aXML[2],"_",@cErr, @cWar)
   cMensa :=""
   if Type("oXml:_infNFe:_infAdic:_Fisco")<>"U"
      cMensa  :=oXml:_infNFe:_infAdic:_Fisco:TEXT
   endif
   if Type("oXml:_infNFe:_infAdic:_Cpl")<>"U"
      cMensa  :=cMensa+" "+oXml:_infNFe:_infAdic:_Cpl:TEXT
   endif
Return
Static Function F3A4S
   cNomTra :=sa4->a4_NOME
   cCnpjTra :=sa4->a4_CGC
Return .t.
