//{HT} ================================================================================
//{HT} 000011 = User Function CmpNFE(pcNota, pcSerie, pcForne)
//{HT} 000178 = Static function AtuMen
//{HT} 000204 = Static Function GravaEnt
//{HT} 000306 = Static Function F3A4E
//{HT} 000325 = Static Function Cargaent
//{HT} ================================================================================
#include "PROTHEUS.CH"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
User Function CmpNFE(pcNota, pcSerie, pcForne)
   //=====================================================//
   //MODULO: COM
   //NOMEAR: INFNFENT.PRW
   //NOMEFU: CMPNFE
   //INICIO: 23/03/11
   //APL001: Permite gravação de dados complementares na NF de entrada e Preview do DANFE.
   //TABELA: SF1
   //CHM001: Menu principal, PE_MT100AGR()
   //DEP001: DfeHT1(); AtuMen(); CargaEnt(); Grava(); F3A4E();
   //PAR001:
   //ALT001:
   //=====================================================//
   Local aArea    := GetArea()
   Private cCnpjFor   := Space(14)
   Private cCnpjTra   := Space(14)
   Private cCodFor    := Space(6)
   Private cCodTra    := Space(6)
   Private cEspecie   := Space(15)
   Private cMensa
   Private cMunFor    := Space(15)
   Private cNomFor    := Space(40)
   Private cNomMot    := Space(15)
   Private cNomTra    := Space(25)
   Private cNota      := Space(9)
   Private cNumAe     := Space(6)
   Private cNumCont   := Space(6)
   Private cPlaca1    := Space(7)
   Private cPlaca2    := Space(7)
   Private cPlaca3    := Space(7)
   Private cSerie     := Space(3)
   Private cUfpl1     := Space(2)
   Private cUfpl2     := Space(2)
   Private cUfpl3     := Space(2)
   Private nBaseIcm   := 0
   Private nPbruto    := 0
   Private nPliqui    := 0
   Private nValbrut   := 0
   Private nValCof    := 0
   Private nValFun    := 0
   Private nValIcm    := 0
   Private nValInss   := 0
   Private nValIrf    := 0
   Private nValmerc   := 0
   Private nValPis    := 0
   Private nValSest   := 0
   Private nVolume    := 0
   Private nFrete     := "1-CIF"
   Private oXML
   SetPrvt("oDlg1" ,"oGrp1" ,"oPanel1","oFld1","oMGet1")
   SetPrvt("oSay1" ,"oSay2" ,"oSay3"  ,"oSay4","oSay5","oSay6","oSay7","oSay8","oSay9")
   SetPrvt("oSay10","oSay11","oSay12" ,"oSay13","oSay14","oSay15","oSay16","oSay17","oSay18","oSay19")
   SetPrvt("oSay20","oSay21","oSay22" ,"oSay23","oSay24","oSay25","oSay26","oSay27","oSay28","oSay29")
   SetPrvt("oSay30","oSay31","oSay32" ,"oSay33","oSay34","oSay35","oSay36","oSay37","oSay38","oSay39")
   SetPrvt("oSay40","oSay41","oSay42")
   SetPrvt("oGet1" ,"oGet2" ,"oGet3"  ,"oGet4" ,"oGet5","oGet6","oGet7","oGet8","oGet9")
   SetPrvt("oGet10","oGet11","oGet12" ,"oGet13","oGet14","oGet15","oGet16","oGet17","oGet18","oGet19")
   SetPrvt("oGet20","oGet21","oGet22" ,"oGet23","oGet24","oGet25","oGet26","oGet27","oGet28","oGet29")
   SetPrvt("oGet30","oGet31","oGet32" ,"oGet33","oGet34","oGet35","oGet36","oGet37" ,"oGet38")
   SetPrvt("oGet39","oGet40")
   SetPrvt("oBtn1" ,"oBtn2" ,"oBtn3"  ,"oBtn4" ,"oCBox1")
   if pcNota<>NIL
      cNota  :=pcNota
      cSerie :=pcSerie
      cCodFor :=pcForne
   endif
   oDlg1      := MSDialog():New( 106,271,670,966,"Informações do Documento de Entrada",,,.F.,,,,,,.T.,,,.T. )
   oPanel1    := TPanel():New( 004,000,"DADOS COMPLEMENTARES NOTA DE ENTRADA",oDlg1,,.F.,.F.,,,344,020,.T.,.F. )
   oFld1      := TFolder():New( 044,004,{"Remetente","Mensagens"},{},oDlg1,,,,.T.,.F.,340,230,)
   oGrp1      := TGroup():New( 136,008,220,332,"Valores",oFld1:aDialogs[1],CLR_BLACK,CLR_WHITE,.T.,.F. )
   oMGet1     := TMultiGet():New( 012,012,{|u| If(PCount()>0,cMensa:=u,cMensa)},oFld1:aDialogs[2],312,150,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.F.,,,.F.,,  )
   oCBox1     := TComboBox():New( 060,252,{|u| If(PCount()>0,nFrete:=u,nFrete)},{"1-CIF","2-FOB","3-TERC","4-SEM FR"},072,010,oFld1:aDialogs[1],,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,"nFrete" )
   oBtn1      := TButton():New( 028,292,"Imprime",oDlg1,{||u_DfeHt1(sf1->f1_doc, sf1->f1_serie, sf1->f1_fornece, 1 )},037,012,,,,.T.,,"",,,,.F. )
   oBtn2      := TButton():New( 108,272,"GRAVA",oFld1:aDialogs[1],{||Gravaent()},037,012,,,,.T.,,"",,,,.F. )
   oBtn3      := TButton():New( 180,180,"ATUALIZA",oFld1:aDialogs[2],{||AtuMen()},037,012,,,,.T.,,"",,,,.F. )
   oSay1      := TSay():New( 028,008,{||"Serie :"}   ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay2      := TSay():New( 028,065,{||"Nota"}    ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay3      := TSay():New( 028,180,{||"Cod.Forn:"} ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay4      := TSay():New( 144,016,{||"Vlr.Mercadoria"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,044,008)
   oSay5      := TSay():New( 156,016,{||"Vlr.Bruto"}   ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,044,008)
   oSay6      := TSay():New( 168,016,{||"Base ICM"}    ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay7      := TSay():New( 180,016,{||"Vlr. ICM"}    ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay8      := TSay():New( 192,016,{||"PIS"}       ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay9      := TSay():New( 204,016,{||"COFINS"}     ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay10     := TSay():New( 148,140,{||"IRRF"}      ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay11     := TSay():New( 160,140,{||"SEST"}      ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay12     := TSay():New( 172,140,{||"INSS"}      ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay13     := TSay():New( 184,140,{||"FUNRURAL"}    ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay14     := TSay():New( 012,008,{||"CodForn"}      ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay15     := TSay():New( 012,088,{||"Razao S."}     ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay16     := TSay():New( 024,008,{||"CNPJ"}        ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay17     := TSay():New( 024,128,{||"Municipio"}   ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay18     := TSay():New( 048,008,{||"Transportador"} ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,036,008)
   oSay19     := TSay():New( 048,212,{||"CNPJ"}        ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay20     := TSay():New( 060,008,{||"Placa 1"}      ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay21     := TSay():New( 060,136,{||"UF Placa1"}    ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay22     := TSay():New( 072,008,{||"Placa 2"}      ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay23     := TSay():New( 072,136,{||"UF Placa2"}    ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay24     := TSay():New( 084,008,{||"Placa 3"}      ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay25     := TSay():New( 084,136,{||"UF Placa3"}    ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay26     := TSay():New( 096,008,{||"Volumes"}      ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay27     := TSay():New( 096,136,{||"Especie"}      ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay28     := TSay():New( 108,008,{||"P.Bruto"}      ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay29     := TSay():New( 108,136,{||"P.Liquido"}    ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay30     := TSay():New( 120,008,{||"Motorista"}    ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay31     := TSay():New( 012,252,{||"Contrato"}     ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay32     := TSay():New( 024,252,{||"Aut.Ent."}     ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay33     := TSay():New( 060,212,{||"Frete"}       ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet1      := TGet():New( 028,040,{|u| If(PCount()>0,cSerie:=u,cSerie)}  ,oDlg1,020,008,'',    ,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cSerie",,)
   oGet2      := TGet():New( 028,100,{|u| If(PCount()>0,cNota:=u,cNota)}  ,oDlg1,060,008,'',{||CargaEnt()},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cNota",,)
   oGet4      := TGet():New( 012,048,{|u| If(PCount()>0,cCodFor:=u,cCodFor)}  ,oFld1:aDialogs[1],032,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cCodFor",,)
   oGet5      := TGet():New( 012,116,{|u| If(PCount()>0,cNomFor:=u,cNomFor)}  ,oFld1:aDialogs[1],128,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cNomFor",,)
   oGet6      := TGet():New( 012,280,{|u| If(PCount()>0,cNumCont:=u,cNumCont)},oFld1:aDialogs[1],048,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cNumCont",,)
   oGet7      := TGet():New( 024,048,{|u| If(PCount()>0,cCnpjFor:=u,cCnpjFor)},oFld1:aDialogs[1],060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cCnpjFor",,)
   oGet8      := TGet():New( 024,168,{|u| If(PCount()>0,cMunFor:=u,cMunFor)}  ,oFld1:aDialogs[1],076,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cMunFor",,)
   oGet9      := TGet():New( 024,280,{|u| If(PCount()>0,cNumAe:=u,cNumAe)}    ,oFld1:aDialogs[1],048,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cNumAe",,)
   oGet10     := TGet():New( 048,048,{|u| If(PCount()>0,cCodTra:=u,cCodTra)}  ,oFld1:aDialogs[1],032,008,'',{||F3A4E()},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SA4","cCodTra",,)
   oGet11     := TGet():New( 048,096,{|u| If(PCount()>0,cNomTra:=u,cNomTra)}  ,oFld1:aDialogs[1],104,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cNomTra",,)
   oGet12     := TGet():New( 048,252,{|u| If(PCount()>0,cCnpjTra:=u,cCnpjTra)},oFld1:aDialogs[1],076,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cCnpjTra",,)
   oGet13     := TGet():New( 060,048,{|u| If(PCount()>0,cPlaca1:=u,cPlaca1)}  ,oFld1:aDialogs[1],060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cPlaca1",,)
   oGet14     := TGet():New( 060,168,{|u| If(PCount()>0,cUfpl1:=u,cUfpl1)}    ,oFld1:aDialogs[1],024,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cUfpl1",,)
   oGet15     := TGet():New( 072,048,{|u| If(PCount()>0,cPlaca2:=u,cPlaca2)}  ,oFld1:aDialogs[1],060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cPlaca2",,)
   oGet16     := TGet():New( 072,168,{|u| If(PCount()>0,cUfpl2:=u,cUfpl2)}    ,oFld1:aDialogs[1],024,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cUfpl2",,)
   oGet17     := TGet():New( 084,048,{|u| If(PCount()>0,cPlaca3:=u,cPlaca3)}  ,oFld1:aDialogs[1],060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cPlaca3",,)
   oGet18     := TGet():New( 084,168,{|u| If(PCount()>0,cUfpl3:=u,cUfpl3)}    ,oFld1:aDialogs[1],024,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cUfpl3",,)
   oGet19     := TGet():New( 096,048,{|u| If(PCount()>0,nVolume:=u,nVolume)}  ,oFld1:aDialogs[1],060,008,'99999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nVolume",,)
   oGet20     := TGet():New( 096,168,{|u| If(PCount()>0,cEspecie:=u,cEspecie)},oFld1:aDialogs[1],060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cEspecie",,)
   oGet21     := TGet():New( 108,048,{|u| If(PCount()>0,nPbruto:=u,nPbruto)}  ,oFld1:aDialogs[1],060,008,'9,999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nPbruto",,)
   oGet22     := TGet():New( 108,168,{|u| If(PCount()>0,nPliqui:=u,nPliqui)}  ,oFld1:aDialogs[1],060,008,'9,999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nPliqui",,)
   oGet23     := TGet():New( 120,048,{|u| If(PCount()>0,cNomMot:=u,cNomMot)}  ,oFld1:aDialogs[1],060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cNomMot",,)
   oGet24     := TGet():New( 144,060,{|u| If(PCount()>0,nValmerc:=u,nValmerc)},oGrp1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nValmerc",,)
   oGet25     := TGet():New( 156,060,{|u| If(PCount()>0,nValbrut:=u,nValbrut)},oGrp1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nValbrut",,)
   oGet26     := TGet():New( 168,060,{|u| If(PCount()>0,nBaseIcm:=u,nBaseIcm)},oGrp1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nBaseIcm",,)
   oGet27     := TGet():New( 180,060,{|u| If(PCount()>0,nValIcm:=u,nValIcm)}  ,oGrp1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nValIcm",,)
   OGet28     := TGet():New( 192,060,{|u| If(PCount()>0,nValPis:=u,nValPis)}  ,oGrp1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nValPis",,)
   oGet29     := TGet():New( 204,060,{|u| If(PCount()>0,nValCof:=u,nValCof)}  ,oGrp1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nValCof",,)
   oGet30     := TGet():New( 148,180,{|u| If(PCount()>0,nValIrf:=u,nValIrf)}  ,oGrp1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nValIrf",,)
   oGet31     := TGet():New( 160,180,{|u| If(PCount()>0,nValSest:=u,nValSest)},oGrp1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nValSest",,)
   oGet32     := TGet():New( 172,180,{|u| If(PCount()>0,nValInss:=u,nValInss)},oGrp1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nValInss",,)
   oGet33     := TGet():New( 184,180,{|u| If(PCount()>0,nValFun:=u,nValFun)}  ,oGrp1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nValFun",,)
   oDlg1:Activate(,,,.T.)
   RestArea(aArea)
return
Static function AtuMen
   //=====================================================//
   //MODULO: COM
   //NOMEAR: INFNFENT.PRW
   //NOMEFU: ATUMEN
   //INICIO: 23/03/11
   //APL001: Força geração do XML para carregar mensagens fiscais. Atualiza montagem da mensagem na NF de entrada.
   //TABELA:
   //CHM001: CmpNfe() via botão; Cargaent()
   //DEP001: XmlNfeSef()
   //PAR001:
   //ALT001:
   //=====================================================//
   cerr  :=""
   cwar  :=""
   //PARAMIXB :={{"0",dDatabase,cSerie, cNota, SF1->F1_FORNECE,SF1->F1_loja,{}},"3.10"}
   //aXML   :=u_XmlNfeSef("0",cSerie,cNota,SF1->F1_FORNECE,SF1->F1_loja)
   
   PARAMIXB :={{"0",dDatabase,cSerie, cNota, SF1->F1_FORNECE,SF1->F1_LOJA,{}},"4.00", "2", {'',''}}
   aXML   :=u_XmlNfeSef("0",cSerie,cNota,SF1->F1_FORNECE,SF1->F1_loja)  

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
Static Function GravaEnt
   //=====================================================//
   //MODULO: COM
   //NOMEAR: INFNFENT.PRW
   //NOMEFU: GRAVAEnt
   //INICIO: 23/03/11
   //APL001: Grava dados complementares em SF1
   //TABELA:
   //CHM001: CmpNFe() via botão
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local lOk:=""
   if !empty(sf1->f1_chvnfe)
      Alert("Nota Transmitida não pode ser alterada !!")
      Return .t.
   endif
   if valtype(nfrete)<>"C"
      NFRETE:="1-CIF"
      Return .t.
   endif
   IF !(len(alltrim(cPlaca1)+alltrim(cufpl1))==0 .or. len(alltrim(cPlaca1)+alltrim(cufpl1))==9)
      Lok+="V"
   ENDIF
   IF !(len(alltrim(cPlaca2)+alltrim(cufpl2))==0 .or. len(alltrim(cPlaca2)+alltrim(cufpl2))==9)
      Lok+="V"
   ENDIF
   IF !(len(alltrim(cPlaca3)+alltrim(cufpl3))==0 .or. len(alltrim(cPlaca3)+alltrim(cufpl3))==9)
      Lok+="V"
   ENDIF
   IF !(!empty(cespecie) .and. nVolume>0)
      Lok+="E"
   ENDIF
   IF !(nPbruto>=nPliqui .and. nPliqui>0)
      lok+="P"
   ENDIF
   IF !(nFrete$"1-CIF2-FOB3-TERC4-SEM FR")
      lok+="F"
   ENDIF
   if     "V"$lok
      alert("Verifique se as Placas estão no SCHEMA.")
      lok:=""
   elseif "E"$lok
      alert("Especie ou Volume incorretos.")
   elseif "P"$lok
      alert("Pesos incorretos.")
   elseif "M"$lok
      alert("Falta Motoristas.")
   elseif "F"$lok
      alert("Tipo de Frete incorreto.")
   endif
   if !empty(lok)
      alert("Não gravei NADA !")
      Return .t.
   endif
   dbselectarea("SF1")
   reclock("SF1",.f.)
   sf1->f1_transp :=cCodTra
   sf1->f1_placa  :=cPlaca1
   sf1->f1_ESTPLA :=cUfPl1
   sf1->f1_PLACA2 :=cPlaca2
   sf1->f1_ESTPLA2:=cUfPl2
   sf1->f1_PLACA3 :=cPlaca3
   sf1->f1_ESTPLA3:=cUfPl3
   sf1->f1_VOLUME1:=nVolume
   SF1->F1_ESPECI1:=cEspecie
   sf1->f1_PBRUTO :=nPBruto
   sf1->f1_PLIQUI :=nPliqui
   sf1->f1_MOTORIS:=cNomMot
   IF   nFrete=="1-CIF"
      sf1->f1_tpfrete:="C"
   ELSEIF nFrete=="2-FOB"
      sf1->f1_tpfrete:="F"
   ELSEIF nFrete=="3-TERC"
      sf1->f1_tpfrete:="T"
   ELSEIF nFrete=="4-SEM FR"
      sf1->f1_tpfrete:="S"
   ENDIF
   msunlock()
   dbselectarea("SD1")
   dbsetorder(1)
   dbseek(sf1->f1_filial+sf1->f1_doc+sf1->f1_serie+sf1->f1_fornece)
   dbselectarea("SC7")
   DBSETORDER(1)
   dbseek(sd1->d1_filial+sd1->d1_pedido)
   do while !eof() .and. sd1->d1_filial+sd1->d1_pedido==sc7->c7_filial+sc7->c7_num
      reclock("SC7",.f.)
      sc7->c7_tpfrete:=sf1->f1_tpfrete
      msunlock()
      dbskip()
   enddo
   dbselectarea("SF1")
   alert("Dados Gravados !")
Return
Static Function F3A4E
   //=====================================================//
   //MODULO: COM
   //NOMEAR: INFNFENT.PRW
   //NOMEFU: F3A4
   //INICIO: 23/03/11
   //APL001: Carrega variáveis da tela de complemento com ddos do transportador
   //TABELA:
   //CHM001: CmpNFe() via VALID
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   dbselectarea("SA4")
   dbsetorder(1)
   dbseek(xFilial("SA4")+cCodTra)
   cNomTra  :=sa4->a4_NOME
   cCnpjTra :=sa4->a4_CGC
Return .t.
Static Function Cargaent
   //=====================================================//
   //MODULO: COM
   //NOMEAR: INFNFENT.PRW
   //NOMEFU: CARGAent
   //INICIO: 23/03/11
   //APL001: Carrega variaveis após posicionamento do ponteiro em SF1
   //TABELA:
   //CHM001: CmpNfe via VALID
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local penultima:=padl(val(cnota)-1,9,"0")
   cNota:=padl(alltrim(cnota),9,"0")
   cQuery := "SELECT * FROM SF1010"
   cQuery += " WHERE F1_FILIAL='"+xFilial("SF1")+"'"
   cQuery += " AND F1_SERIE='"+cSerie+"'"
   cQuery += " AND F1_DOC='"+cNota+"'"
   cQuery += " AND F1_FORMUL='S'
   cQuery += " AND D_E_L_E_T_=' '
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TBSF1",.F.,.T.)
   dbselectarea("TBSF1")
   DbGoTop()
   cCodFor := TBSF1->F1_FORNECE
   DBCloseArea()
   dbselectarea("SF1")
   dbsetorder(1)
   dbseek(xFilial("SF1")+cNota+cSerie+cCodFor)
   if !Found()
      alert("Nota não localizada !")
      return .t.
   endif
   if !empty(sf1->f1_chvnfe)
      Alert("Nota Transmitida não pode ser alterada !!")
   endif
   if !empty(sf1->f1_especi1)
      cCodTra  := SF1->F1_TRANSP
      cEspecie := SF1->F1_ESPECI1
      cPlaca1  := SF1->F1_PLACA
      cUfpl1   := SF1->F1_ESTPLA
      cPlaca2  := SF1->F1_PLACA2
      cUfpl2   := SF1->F1_ESTPLA2
      cPlaca3  := SF1->F1_PLACA3
      cUfpl3   := SF1->F1_ESTPLA3
      cNomMot  := SF1->F1_MOTORIS
      nVolume  := SF1->F1_VOLUME1
      nPBruto  := SF1->F1_PBRUTO
      nPliqui  := SF1->F1_PLIQUI
      IF   sf1->f1_tpfrete=="C"
         nFrete:="1-CIF"
      ELSEIF sf1->f1_tpfrete=="F"
         nFrete:="2-FOB"
      ELSEIF sf1->f1_tpfrete=="T"
         nFrete:="3-TERC"
      ELSEIF sf1->f1_tpfrete=="S"
         nFrete:="4-SEM FR"
      ENDIF
   else
      cQuery := "SELECT * FROM SF1010"
      cQuery += " WHERE F1_FILIAL='"+xFilial("SF1")+"'"
      cQuery += " AND F1_SERIE='"+cSerie+"'"
      cQuery += " AND F1_DOC='"+penultima+"'"
      cQuery += " AND F1_FORMUL='S'
      cQuery += " AND D_E_L_E_T_=' '
      cQuery := ChangeQuery(cQuery)
      DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TBSF1",.F.,.T.)
      DbGoTop("TBSF1")
      cCodTra  := TBSF1->F1_TRANSP
      cEspecie := TBSF1->F1_ESPECI1
      cPlaca1  := TBSF1->F1_PLACA
      cUfpl1   := TBSF1->F1_ESTPLA
      cPlaca2  := TBSF1->F1_PLACA2
      cUfpl2   := TBSF1->F1_ESTPLA2
      cPlaca3  := TBSF1->F1_PLACA3
      cUfpl3   := TBSF1->F1_ESTPLA3
      cNomMot  := TBSF1->F1_MOTORIS
      IF   sf1->f1_tpfrete=="C"
         nFrete:="1-CIF"
      ELSEIF sf1->f1_tpfrete=="F"
         nFrete:="2-FOB"
      ELSEIF sf1->f1_tpfrete=="T"
         nFrete:="3-TERC"
      ELSEIF sf1->f1_tpfrete=="S"
         nFrete:="4-SEM FR"
      ENDIF
      dbselectarea("TBSF1")
      DBCloseArea()
      dbselectarea("SA2")
      dbsetorder(1)
      dbseek(xFilial("SA2")+sf1->f1_fornece)
      dbselectarea("SD1")
      dbsetorder(1)
      dbseek(SF1->F1_FILIAL+SF1->F1_DOC+SF1->F1_SERIE)
      nPbruto  :=0
      nPliqui  :=0
      nFrete   :=1
      do while !eof() .and. ((SF1->F1_FILIAL+SF1->F1_DOC+SF1->F1_SERIE)==(SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE))
         nPLiqui+=sd1->d1_quant
         nPBruto+=Max(sd1->d1_qtdbrt,sd1->d1_quant)
         dbskip()
      enddo
      dbselectarea("SD1")
      dbsetorder(1)
      dbseek(SF1->F1_FILIAL+SF1->F1_DOC+SF1->F1_SERIE)
      nVolume :=0
      If !empty(sd1->d1_pedido) .and. (cFilAnt>="41" .and. cFilAnt<="49")
         cQuery := "SELECT Count(*) NFARDO "
         cQuery += " FROM ZF2010"
         cQuery += " WHERE ZF2_PC = '"+SD1->D1_PEDIDO+"' "
         cQuery += " AND D_E_L_E_T_ <> '*' "
         cQuery := ChangeQuery(cQuery)
         DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TBZF2",.F.,.T.)
         DbGoTop("TBZF2")
         If !EOF("TBZF2")
            nVolume:= TBZF2->NFARDO
         Endif
         DBSELECTAREA("TBZF2")
         DBCloseArea()
      endif
   endif
   dbselectarea("SA2")
   dbsetorder(1)
   dbseek(xFilial("SA2")+sf1->f1_fornece)
   dbselectarea("SD1")
   dbsetorder(1)
   dbseek(SF1->F1_FILIAL+SF1->F1_DOC+SF1->F1_SERIE)
   dbselectarea("SC7")
   dbsetorder(1)
   dbseek(SD1->D1_FILIAL+SD1->D1_PEDIDO)
   dbselectarea("SA4")
   dbsetorder(1)
   dbseek(xFilial("SA4")+cCodTra)
   cNomFor  :=sa2->a2_nome
   cCnpjFor :=sa2->a2_cgc
   cMunFor  :=sa2->a2_mun
   cNomTra  :=sA4->a4_nome
   cCnpjTra :=SA4->A4_CGC
   cNumCont :=SC7->C7_NUMSC
   cNumAe   :=sD1->D1_PEDIDO
   nValmerc :=SF1->F1_VALMERC
   nValbrut :=SF1->F1_VALBRUT
   nBaseIcm :=SF1->F1_BASEICM
   nValIcm  :=sf1->f1_VALICM
   nValPis  :=sf1->f1_VALIMP5
   nValCof  :=sf1->f1_VALIMP6
   nValIrf  :=sf1->f1_VALIRF
   nValSest :=SF1->F1_VALSEST
   nValInss :=SF1->F1_INSS
   nValFun  :=sf1->f1_CONTSOC
   // força geração do XML para carregar mensagens fiscais
   ATUMEN()
Return
