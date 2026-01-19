//{IX} ================================================================================
//{IX} 000041 = User Function T5A(lGerPed) //Tela 5A - Inclusão/Alteração de Cotação  (H)                   // FONTE C:\MACHADO
//{IX} 000249 = static function fillbrw5a(pAtu)  // carrega itens da cotação
//{IX} 000301 = static function tblSUB  // cria tabela temporaria SUBH que será exibida na tela
//{IX} 000343 = Static Function Reservar()  //Funcao executada ao Marcar/Desmarcar um registro.
//{IX} 000555 = static function infoprd  // chama tela de informações do produto
//{IX} 000561 = Static Function InfoLot  // mostra lotes selecionados para o Produto
//{IX} 000583 = static function fwprd  // chama tela de followup do produto
//{IX} 000589 = static function fwcli  // chama tela de followup do cliente
//{IX} 000595 = static function t5Fim  // confirma saida.
//{IX} 000603 = Static Function UBMarcar(nPar)    // marca/desmarca itens
//{IX} 000638 = static function geraPDF()
//{IX} 000644 = Static Function t5aB8(pPrd, pVal, pQtd)   //  seleção de Lote Manual
//{IX} 000709 = static function t5ab8a(cRet)
//{IX} 000721 = static function geraped   // gera pedido de venda
//{IX} 001096 = static function dscpag  // popula descricao da cond pagamento
//{IX} 001114 = static function conf_rgng(l_rtcndpag,msg_bloq)
//{IX} 001147 = static Function listFopg()   // popula simulação de parcelamento
//{IX} 001164 = static Function fdbompara()
//{IX} 001174 = static function simfrt  // chama simfrete
//{IX} 001218 = static function dsctra  // popula descricao da transportadora
//{IX} 001246 = STATIC FUNCTION STST5(PM)      // MOSTRA STATUS DA OPERACAO
//{IX} 001250 = User Function SelPag   // apresenta formas de pgto permitidas para o cliente
//{IX} 001258 = User Function regOPER(pCli, pLoj, pTip, pPrd) // Regra campo SC6_OPER
//{IX} 001270 = static function vlltok(pcod, pdias, pquant)  //pre validação de atendimento de validade minima dos lotes
//{IX} 001415 = static function RecDsdob()  // altera quantidade do produto
//{IX} 001460 = static function desdobra(pFechar)   // desdobra produto em lotes na cotacao
//{IX} 001534 = USER FUNCTION LFIMPT5A  // apresenta impostos
//{IX} 001585 = user function blqdia(pCodCli,pLoja,pProduto, pQuant)
//{IX} 001643 = Static Function SnhExc(pextot, pexcli)
//{IX} 001723 = static function chksenha
//{IX} 001740 = user Function CCNSenha(pMtv)  // Pedido de senha para processos gerais
//{IX} 001779 = static function ccnsenha01(pMtv)  // confirmação
//{IX} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#include "TOPCONN.CH"
#DEFINE ENTER CHR(13)+CHR(10)
User Function T5A(lGerPed) //Tela 5A - Inclusão/Alteração de Cotação  (H)                   // FONTE C:\MACHADO
   // Leef Tecnologia - Katieli de Oliveira - Fevereiro/2018
   // Chamada por T5 é obrigatória pois herda conteudo de variaveis PRIVATE declaradas em T5:
   //    aMes, aSitu, aEsta, aOrig, aOric, aVINom, aVICod, aVENom, aVECod, CodUsu, AdmOk, aFilSit
   // -----------------------------------------------
   Local tmpfile
   Local cFunBkp := FunName()
   Default lGerPed := .F.
   Private lPodeAlt:=.f.  // indica se os lotes podem ser definicod pelo CCN
   Private tHarea:=getarea()
   //
   Private xMark:=Getmark()
   //
   Private c5Frete  := 0
   Private filSUA   :=xFilial("SUA")
   Private filSA1   :=xFilial("SA1")
   Private filSA3   :=xFilial("SA3")
   Private filAC8   :=xFilial("AC8")
   Private filSU5   :=xFilial("SU5")
   Private filSB1   :=xFilial("SB1")
   Private filSB2   :=xFilial("SB2")
   Private filSC6   :=xFilial("SC6")
   Private filZA6   :=xFilial("ZA6")
   Private filSB8   :=xFilial("SB8")
   Private filSA4   :=xFilial("SA4")
   Private filSE4   :=xFilial("SE4")
   //
   Private aHCoBrw1 := {}
   Private aHHoBrw1 := {}
   Private cContat    := Space(1)
   Private nFrete     := 0
   Private nLucPed    := 0
   Private noBrw1  := 0
   Private nTotConf   := 0
   Private nTotSel    := 0
   Private lRetT5a    := {}
   //
   Private dBomPara  := Ctod("")
   Private n5aValMin := date()
   Private cfCodTr   := Space(6)
   Private cfCndPag  := Space(3)
   Private cfDscPag  := Space(40)
   Private cfOrdCmp  := Space(15)
   Private cUAMAVISO := Space(45)
   Private cUAMAVISOF:= Space(45)
   Private cUAMENNOT1:= Space(200)
   Private cUAMENNOTA:= Space(200)
   Private nfTpFrt   := "1"
   Private MLVALPED  := supergetmv("ML_VALPED",.F.,7)   // VALIDADE DO PEDIDO.
   Private LFVLCURTA := UPPER(ALLTRIM(supergetmv("LF_VLCURTA",.F.,"")))   // Lista de Tipos (B1_TIPO) que devem obedecer a validade curta do cliente (A1_MDIAVLT)
   Private lRetT15   := {}
   PRIVATE aFoPg     := {} // Array com a forma de pagamento
   Private cNomTran  :=space(40)
   //
   // verificar se ficaram reservas pendentes em caso de queda de sistema - 07/12/20
   // IF !empty(cReserva:=jatemrsv('T5A='+SUBH->UBNUM+subh->ubitem+subh->ubproduto))
   //
   SetPrvt("oHFont1","oHFont2","oHFont3","oHDlg1","oHSay1","oHSay2","oHSay3","oHSay4","oHSay5","oHSay6","oHSay7","oHSay8")
   SetPrvt("oHSay10","oHSay12","oHSay13","oHSay18","oHSay21","oHSay29","oHSay30","oHSay31","oHSay22","oHSay11","oHSay14")
   SetPrvt("oHSay16","oHSay17","oHSay19","oHSay20","oHSay23","oHSay24","oHSay25","oHSay26","oHSay27","oHSay28","oHSay32")
   SetPrvt("oHBtn1","oHBrw1","oHGet23","oHGet24","oHGet25","oHBtn5","oHBtn6","oHBtn7","oHBtn9","oGrp1","oHBtn10","oHBtn11")
   //
   //
   SetFunName("T5A")
   dbselectarea("SUA")
   dbsetorder(1)  // filial+num
   dbseek(filsua+c5codigo)
   INCLUI:=.F. // necessario para correta iniciliação dos campos.
   RegToMemory("SUA",.f.)
   //
   dbselectarea("SA1")
   dbsetorder(1)
   dbseek(filSA1+SUA->UA_CLIENTE+sua->ua_loja)
   if sa1->a1_exigpdf=='1'
      MSGALERT("Cliente exige PDF antecipado !","ATENCAO")
   endif
   cfCndPag:=SA1->A1_COND
   cfDscPag:=posicione("SE4", 1, filSE4+cfCndPag, "E4_DESCRI")
   cfCep:=sa1->a1_cep                            // <<<<< CEP nao é utilizado em SIMFRETE, mantido apenas para atender o layout.
   //
   lValidCli := u_FB001VLC(SUA->UA_CLIENTE, sua->ua_loja, "C", .T.)        // valida documentos 10/04/19
   IF !lValidCli
      MSGALERT("Cliente tem documentos Vencidos !","ALERTA")
   endif
   //
   tmpfile:=tblSUB()  // cria a tabela temporaria SUBH para TELA
   Aadd(aHHoBrw1, {"OK"       ,"","X"           ,"@!"           })
   Aadd(aHHoBrw1, {"UBITEMPC" ,"","Item"        ,"@!"           })
   Aadd(aHHoBrw1, {"UBITEM"   ,"","Item"        ,"@!"           })
   Aadd(aHHoBrw1, {"UBPRODUTO","","Codigo"      ,"@!"           })
   Aadd(aHHoBrw1, {"UBDESCR"  ,"","Descricao"   ,"@!"           })
   Aadd(aHHoBrw1, {"UBCF"     ,"","CFOP"        ,"@!"           })
   Aadd(aHHoBrw1, {"UBDTVALID","","Validade"    ,"@!"           })
   Aadd(aHHoBrw1, {"UBLOTECTL","","Lote"        ,"@!"           })
   Aadd(aHHoBrw1, {"UBUM"     ,"","UM"          ,"@!"           })
   Aadd(aHHoBrw1, {"UBQUANT"  ,"","Qtdade"      ,"@E 999,999"})
   Aadd(aHHoBrw1, {"UBVRUNIT" ,"","Pr.Unitario" ,"@E 99,999.99999"})
   Aadd(aHHoBrw1, {"UBST"     ,"","Subst.Trib"  ,"@E 999,999.99" })
   Aadd(aHHoBrw1, {"UBVLRITEM","","Vlr.Total"   ,"@E 9,999,999.99"})
   Aadd(aHHoBrw1, {"UBMPLUCRO","","Lucro(%)"    ,"@E 999.99"     })
   //Define as cores dos itens de legenda.
   aCores := {}
   aAdd(aCores,{"EMPTY(SUBH->UBNUMPV)" ,"BR_VERDE"   })
   aAdd(aCores,{"!EMPTY(SUBH->UBNUMPV)","BR_VERMELHO"})
   //
   oHFont1     := TFont():New( "MS Sans Serif",0,-11,,.T.,0,,700,.F.,.F.,,,,,, )
   oHFont2     := TFont():New( "MS Sans Serif",0,-24,,.T.,0,,700,.F.,.F.,,,,,, )
   oHFont3     := TFont():New( "MS Sans Serif",0,-16,,.T.,0,,700,.F.,.F.,,,,,, )
   oFtSts     := TFont():New( "MS Sans Serif",0,-16,,.T.,0,,700,.F.,.F.,,,,,, )
   //
   oHDlg1      := MSDialog():New( 096,238,685,1585,"TELA T5A - Confirmação de Quantidades - 15/12/2022",,,.F.,,,,,,.T.,,,.T. )
   //
   oHSay1      := TSay():New( 004,004,{||"Código"}           ,oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oHSay2      := TSay():New( 004,036,{||"Data Inc."}        ,oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oHSay3      := TSay():New( 004,080,{||"Data Valid."}      ,oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oHSay4      := TSay():New( 004,128,{||"Cód.Cliente"}      ,oHDlg1,,,.F.,.F.,.F.,.T.,CLR_RED,CLR_WHITE  ,032,008)
   oHSay5      := TSay():New( 004,176,{||"CNPJ"}             ,oHDlg1,,,.F.,.F.,.F.,.T.,CLR_RED,CLR_WHITE  ,032,008)
   oHSay6      := TSay():New( 004,232,{||"Razão Social"}     ,oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oHSay7      := TSay():New( 004,404,{||"Classif."}         ,oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,024,008)
   oHSay8      := TSay():New( 004,436,{||"Risco"}            ,oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,020,008)
   oHSay9      := TSay():New( 004,468,{||"Score"}            ,oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,020,008)
   oHSay10     := TSay():New( 004,500,{||"Estado"}           ,oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,020,008)
   oHSay12     := TSay():New( 024,004,{||"Vendedor Interno"} ,oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,056,008)
   oHSay13     := TSay():New( 024,116,{||"Vendedor Externo"} ,oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,056,008)
   oHSay43     := TSay():New( 024,212,{||"Operador"} ,oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,056,008)
   oHSay18     := TSay():New( 024,/*212*/310,{||"Contato/Comprador"},oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,064,008)
   oHSay21     := TSay():New( 048,004,{||"Faturar Dia:"},oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oHSay29     := TSay():New( 204,524,{||"Frete-Pedido (C5)"},oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,048,008)
   oHSay29     := TSay():New( 220,524,{||"Total Selecionado"},oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,048,008)
   oHSay30     := TSay():New( 236,524,{||"Total Confirmado:"},oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,048,008)
   oHSay31     := TSay():New( 224,272,{||"Frete:"}           ,oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,028,008)
   oHSay22     := TSay():New( 252,545,{||"Lucro %"}          ,oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,027,008)
   oHSay11     := TSay():New( 024,404,{||"Tipo De Operacao"}    ,oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,048,008)
   oHSay14     := TSay():New( 012,004,{|| c5Codigo}          ,oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oHSay15     := TSay():New( 012,036,{|| d5DtInc }          ,oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oHSay16     := TSay():New( 012,080,{|| d5DtVal }          ,oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oHSay17     := TSay():New( 012,128,{|| c5CodCli}          ,oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oHSay19     := TSay():New( 012,176,{|| c5cnpj  }          ,oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,048,008)
   oHSay20     := TSay():New( 012,232,{|| c5RazSoc}          ,oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,116,008)
   oHSay23     := TSay():New( 012,404,{|| c5Classi}          ,oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,025,008)
   oHSay24     := TSay():New( 012,436,{|| c5Risco }          ,oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,025,008)
   oHSay25     := TSay():New( 012,468,{|| c5Score }          ,oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,025,008)
   oHSay26     := TSay():New( 012,500,{|| c5Uf    }          ,oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,025,008)
   oHSay27     := TSay():New( 032,004,{|| c5VenInt},oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,096,008)
   oHSay28     := TSay():New( 032,116,{|| c5VenExt},oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,084,008)
   oHSay44     := TSay():New( 032,212,{|| c5Ven3xt},oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,148,008)
   oHSay32     := TSay():New( 032,310,{|| c5Contat},oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,148,008)
   oHSay33     := TSay():New( 032,404,{|| c5TpVndn},oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,096,008)
   oHSay34     := TSay():New( 204,060,{||"Condição de Pagto"},oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,076,008)
   oHSay35     := TSay():New( 204,004,{||"Ordem de Compra"},oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,056,008)
   oHSay36     := TSay():New( 224,060,{||"Transportadora"},oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,044,008)
   oHSay37     := TSay():New( 204,288,{||"Tipo Frete"},oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oHSay38     := TSay():New( 244,004,{||"Mens. Para Nota Fiscal"},oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,068,008)
   oHSay39     := TSay():New( 264,004,{||"Aviso Fatura"},oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,072,008)
   oHSay40     := TSay():New( 264,172,{||"Aviso Financeiro"},oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,072,008)
   oHSay41     := TSay():New( 024,500,{||"Validade Minima"},oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,072,008)
   oHSay42     := TSay():New( 032,500,{||"VAL MINIMA"},oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,072,008)
   oHSTS       := TSay():New( 204,524,{||""},oHDlg1,,oFtSts,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_YELLOW,140,012)
   //
   oHBtn1      := TButton():New( 012,356,"FollowUp",oHDlg1,{||fwcli()},037,012,,,,.T.,,"",,,,.F. )
   oHGet5      := TGet():New( 056,004,{|u| If(PCount()>0,dBomPara:=u,dBomPara)},oHDlg1,044,008,'',{||fdbompara()},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","dBomPara",,)
   oHBtn2      := TButton():New( 056,072,"Selecionar Todos" ,oHDlg1,{||UBMarcar(1)},052,012,,,,.T.,,"",,,,.F. )
   oHBtn3      := TButton():New( 056,128,"Desmarcar Todos"  ,oHDlg1,{||UBMarcar(2)},052,012,,,,.T.,,"",,,,.F. )
   oHBtn4      := TButton():New( 056,236,"Sel. Lote"        ,oHDlg1,{||T5aB8(SUBH->UBPRODUTO, n5ValCur, SUBH->UBQUANT )},037,012,,,,.T.,,"",,,,.F. )
   oHBtn5      := TButton():New( 056,284,"Limpa Lote"       ,oHDlg1,{||T5aB8(SUBH->UBPRODUTO, n5ValCur, 0 )},037,012,,,,.T.,,"",,,,.F. )
   oHBtn6      := TButton():New( 056,380,"Info"             ,oHDlg1,{||InfoPrd()},037,012,,,,.T.,,"",,,,.F. )
   oHBtn6A     := TButton():New( 056,460,"Lotes"            ,oHDlg1,{||InfoLot()},037,012,,,,.T.,,"",,,,.F. )
   oHBtn12     := TButton():New( 056,576,"Impostos"         ,oHDlg1,{||u_lfimpT5A()},037,012,,,,.T.,,"",,,,.F. )
   oHBtn7      := TButton():New( 008,576,"Gerar PDF"        ,oHDlg1 ,{||gerapdf()},052,012,,,,.T.,,"",,,,.F. )
   oHBtn8      := TButton():New( 028,576,"Enviar Por E-Mail",oHDlg1,,052,012,,,,.T.,,"",,,,.F. )
   //
   oHGet8      := TGet():New( 212,004,{|u| If(PCount()>0,cfOrdCmp:=u,cfOrdCmp)},oHDlg1,044,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cfOrdCmp",,)
   oHGet7      := TGet():New( 212,060,{|u| If(PCount()>0,cfCndPag:=u,cfCndPag)},oHDlg1,024,008,'999',{||dscpag()},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SE4","cfCndPag",,)
   oHGet6      := TGet():New( 212,092,{|u| If(PCount()>0,cfDscPag:=u,cfDscPag)},oHDlg1,176,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cfDscPag",,)
   //oFCBox1     := TComboBox():New( 212,288,{|u| If(PCount()>0,nftpFrt:=u,nftpFrt)},{"CIF","FOB"},044,010,oHDlg1,,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,nftpFrt )
   oFCBox1     := TComboBox():New( 212,288,{|u| If(PCount()>0,nftpFrt:=u,nftpFrt)},{"CIF"},044,010,oHDlg1,,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,nftpFrt )  // cleiton skype 09/11/21 - machado
   //
   oHBtn11     := TButton():New( 228,004,"SIMFRETE",oHDlg1,{||simfrt()},037,012,,,,.T.,,"",,,,.F. )
   oHGet9      := TGet():New( 232,060,{|u| If(PCount()>0,cNomTran:=u,cNomTran)},oHDlg1,152,008,'',         ,CLR_BLACK,CLR_WHITE,       ,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cNomTran",,)
   oHGet3      := TGet():New( 232,272,{|u| If(PCount()>0,nFrete:=u,nFrete)},oHDlg1,060,012,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,oHFont3,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nFrete",,)
   //
   oHGet11     := TGet():New( 252,004,{|u| If(PCount()>0,cUAMENNOTA:=u,cUAMENNOTA)},oHDlg1,160,008,'',     ,CLR_BLACK,CLR_WHITE,       ,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cUAMENNOTA",,)
   oHGet10     := TGet():New( 252,172,{|u| If(PCount()>0,cUAMENNOT1:=u,cUAMENNOT1)},oHDlg1,160,008,'',     ,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cUAMENNOT1",,)
   oHGet13     := TGet():New( 272,004,{|u| If(PCount()>0,cUAMAVISO:=u,cUAMAVISO)},oHDlg1,160,008,'',       ,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cUAMAVISO",,)
   oHGet12     := TGet():New( 272,172,{|u| If(PCount()>0,cUAMAVISOF:=u,cUAMAVISOF)},oHDlg1,160,008,'',     ,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cUAMAVISOF",,)
   //
   oHGet14     := TGet():New( 204,576,{|u| If(PCount()>0,c5Frete:=u,c5Frete)},oHDlg1,060,012,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,oHFont3,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","c5Frete ",,)
   oHGet1      := TGet():New( 220,576,{|u| If(PCount()>0,nTotSel:=u,nTotSel)},oHDlg1,060,012,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,oHFont3,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nTotSel",,)
   oHGet2      := TGet():New( 236,576,{|u| If(PCount()>0,nTotConf:=u,nTotConf)},oHDlg1,060,012,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,oHFont3,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nTotConf",,)
   oHGet4      := TGet():New( 252,576,{|u| If(PCount()>0,nLucPed:=u,nLucPed)},oHDlg1,060,012,'@E 999.99',,CLR_BLACK,CLR_WHITE,oHFont3,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nLucPed",,)
   oFLBox1     := TListBox():New( 204,352,,,128,080,,oHDlg1,,CLR_BLACK,CLR_WHITE,.T.,,,,"",,,,,,, )
   cIndexName := Criatrab(Nil,.F.)
   cIndexKey  := "UBITEM"
   fillbrw5a(.f.)
   oHBrw1 := MsSelect():New( "SUBH","OK","",aHHoBrw1,.F.,@xMark,{072,004,200,664},,, oHDlg1,,aCores)
   oHBrw1 :bMark := {|| Reservar()}
   oHBtn9      := TButton():New( 268,516,"Gerar Pedido",oHDlg1,{||geraped()},052,012,,,,.T.,,"",,,,.F. )
   oHBtn10     := TButton():New( 268,592,"Cancelar",oHDlg1,{||T5Fim()},037,012,,,,.T.,,"",,,,.F. )
   oHSay42:SetText(dtoc(date()+n5ValCur))
   oHDlg1:Activate(,,,.T.)
   //cFilter := ''
   //IndRegua("SUB5", cIndexName, cIndexKey,, cFilter, "Aguarde. Selecionando Registros....")
   DbSelectArea("SUB5")
   dbsetorder(sub5ordem)
   dbgotop()
   SetFunName(cFunBkp)
Return lGerPed
//****************************************
static function fillbrw5a(pAtu)  // carrega itens da cotação
   //cFilter    := " OK = '" + cMark + "'"
   //IndRegua("SUB5", cIndexName, cIndexKey,, cFilter, "Aguarde. Selecionando Registros....")
   DbSelectArea("SUB5")   // é a tabela com todos itens da T5
   dbsetorder(sub5ordem)  // varival declarada private em T5. // 27/02/21
   nTotSel := 0
   dbselectarea("SUBH")  // eh a tabela que aparecera na tela
   zap
   dbselectarea("SUB5")
   dbgotop()
   do while !eof()
      if SUB5->OK==cMark
         dbselectarea("SUBH")
         reclock("SUBH",.t.)
         //SUBH->OK       :=za6->za6_ok
         //SUBH->OK       :=cMark
         SUBH->UBNUM    :=SUB5->UBNUM
         SUBH->UBITEM   :=SUB5->UBITEM
         SUBH->UBITEMPC :=SUB5->UBITEMPC
         SUBH->UBPRODUTO:=SUB5->UBPRODUTO
         SUBH->UBLOCAL  :=SUB5->UBLOCAL
         SUBH->UBDESCR  :=POSICIONE("SB1",1,filSB1+SUB5->UBPRODUTO,"B1_DESC")
         SUBH->UBCF     :=SUB5->UBCF
         SUBH->UBTES    :=SUB5->UBTES
         SUBH->UBUM     :=SUB5->UBUM
         SUBH->UBQUANT  :=SUB5->UBQUANT
         SUBH->UBVRUNIT :=SUB5->UBVRUNIT
         SUBH->UBVLRITEM:=SUB5->UBVLRITEM
         SUBH->UBMPLUCRO:=SUB5->UBMPLUCRO
         SUBH->UBPRESP  :=SUB5->UBPRESP
         SUBH->UBNUMPV  :=SUB5->UBNUMPV
         SUBH->UBITEMPV :=SUB5->UBITEMPV
         SUBH->UBST     :=SUB5->UBST
         SUBH->UBLTFIXO :=SUB5->UBLTFIXO
         msunlock()
         nTotSel := nTotSel+SUB5->UBVLRITEM
         if !empty(SUBH->OK)
            nLucTemp:= ((nLucPed*nTotConf)/100)  +  ((SUBH->UBVLRITEM * SUBH->UBMPLUCRO) /100)
            nLucPed := (nLucTemp * 100) / nTotConf
         endif
      EndIf
      dbselectarea("SUB5")
      dbskip()
   enddo
   dbselectarea("SUBH")
   dbsetorder(sub5ordem)  // SUBH->UBDESCR
   DBGOTOP()
   if patu==NIL
      oHBrw1:oBrowse:Refresh(.t.)
   endif
return .t.
//****************************************
static function tblSUB  // cria tabela temporaria SUBH que será exibida na tela
   Local aFds := {}
   Local cSUB
   // area pode ter ficado aberta desde a ultima utilização, testa e fecha para recriar.
   if SELECT("SUBH")>0
      dbselectarea("SUBH")
      dbclosearea()
   endif
   AADD(aFds, {"OK"       ,"C",02,0})
   Aadd(aFds, {"UBITEMPC" ,"C",06,0})
   Aadd(aFds, {"UBITEM"   ,"C",02,0})
   Aadd(aFds, {"UBPRODUTO","C",15,0})
   Aadd(aFds, {"UBLOCAL"  ,"C",02,0})
   Aadd(aFds, {"UBDESCR"  ,"C",90,0})
   Aadd(aFds, {"UBCF"     ,"C",05,0})
   Aadd(aFds, {"UBDTVALID","D",08,0})
   Aadd(aFds, {"UBUM"     ,"C",02,0})
   Aadd(aFds, {"UBQUANT"  ,"N",14,5})
   Aadd(aFds, {"UBVRUNIT" ,"N",14,5})
   Aadd(aFds, {"UBVLRITEM","N",14,2})
   Aadd(aFds, {"UBMPLUCRO","N",11,4})
   Aadd(aFds, {"UBPRESP"  ,"C",01,0})
   Aadd(aFds, {"UBNUMPV"  ,"C",06,0})
   Aadd(aFds, {"UBTES"    ,"C",03,0})
   Aadd(aFds, {"UBITEMPV" ,"C",02,0})
   Aadd(aFds, {"UBNUM"    ,"C",06,0})
   Aadd(aFds, {"UBRESERVA","C",06,0})
   Aadd(aFds, {"UBQTDRESE","N",14,5})
   Aadd(aFds, {"UBLOTECTL","C",40,0})
   Aadd(aFds, {"UBST"     ,"N",12,2})
   Aadd(aFds, {"UBLTFIXO" ,"C",01,0}) // quando L indica que item dispensa regra de validade curta ->C6_LTFIXO  // 20/12/22
   cSUB := CriaTrab( aFds, .T. )
   cSUB2:= CriaTrab( NIL, .F. )
   Use (cSUB) Alias SUBH New Exclusive
   DBCREATEINDEX(cSUB  ,"UBITEM" ,{ || UBITEM })
   DBCREATEINDEX(cSUB2 ,"UBDESCR",{ || UBDESCR })
   dbClearind()
   dbSetIndex( cSUB)
   dbSetIndex( cSub2)
   dbsetorder(sub5ordem)  // variavel declarada private em T5
return cSUB
//*********************************************
Static Function Reservar()  //Funcao executada ao Marcar/Desmarcar um registro.
   Local cReserva := ''
   Local nLucTemp := 0
   if empty(dBomPara)
      alert("Informe a Data de Faturamento !")
      If Marked("OK")
         dbselectarea("SUBH")
         RecLock("SUBH",.F.)
         SUBH->OK := ""         // nao deixa marcar
         msunlock()
         oHBrw1:oBrowse:Refresh()
      endif
      return
   endif
   if empty(SUBH->ubnumpv)
      If Marked("OK")
         // ------------------------------
         // chamado 44305 - verificar disponibilidade de lotes cfe valid min
         if empty(SUBH->UBLOTECTL) .and. n5Valcur>0
            if !vlltok(SUBH->UBPRODUTO, n5ValCur, SUBH->UBQUANT)
               dbselectarea("SUBH")
               RecLock("SUBH",.F.)
               SUBH->OK := ""
               msunlock()
               return
            endif
         endif
         // ------------------------------
         nFrete := 0
         nLucTemp  := ((nLucPed*nTotConf)/100)  +  ((SUBH->UBVLRITEM * SUBH->UBMPLUCRO) /100)
         //Novo lucro total
         nTotConf := nTotConf + SUBH->UBVLRITEM
         // Calcula novo % Lucro
         nLucPed  := (nLucTemp * 100) / nTotConf
         if alltrim(SUBH->UBLOTECTL)=="TABAUX"
            dbselectarea("SUBL")
            dbseek(subh->ubitem+subh->ubproduto)
            do while !eof() .and. subh->ubitem+subh->ubproduto==subl->ubitem+subl->ubproduto
               cReserva := GetSx8Num("SC0","C0_NUM")
               If a430Reserv({1,"VD",'',c5VenInt,filSUA, 'T5A='+SUBH->UBNUM+subh->ubitem+subh->ubproduto},;
                  cReserva,;
                  SUBH->UBPRODUTO,;
                  POSICIONE("SB1",1,filSB1+SUBH->UBPRODUTO,"B1_LOCPAD"),;
                  SUBL->UBQUANT,;
                  {'',SUBL->UBLOTECTL,'',''})
                  ConfirmSx8()
                  dbselectarea("SC0")
                  msunlock()
                  dbselectarea("SB2")
                  msunlock()
                  //
                  dbselectarea("SUBH")
                  RecLock("SUBH",.F.)
                  SUBH->OK        := xMark
                  SUBH->UBRESERVA := "TABAUX"
                  SUBH->UBLOTECTL := "TABAUX"
                  SUBH->UBQTDRESE := SUBH->UBQUANT
                  msunlock()
                  dbselectarea("SUBL")
                  RecLock("SUBL",.F.)
                  SUBL->UBRESERVA := CRESERVA
                  SUBL->UBQTDRESE := SUBL->UBQUANT
                  msunlock()
                  dbselectarea("SUBH")
               Else
                  RollBackSx8()
                  dbselectarea("SC0")
                  msunlock()
                  dbselectarea("SB2")
                  msunlock()
                  nTotConf := nTotConf - SUBH->UBVLRITEM
                  nLucTemp := ((nLucPed*nTotConf)/100)  +  ((SUBH->UBVLRITEM * SUBH->UBMPLUCRO) /100)
                  nLucPed  := (nLucTemp * 100) / nTotConf
                  msgalert("Não Foi Possivel Reservar Estoque Pra Este Item !", "Atenção Verifique Disponibilidade")
                  dbselectarea("SUBH")
                  RecLock("SUBH",.F.)
                  SUBH->OK := ""
                  msunlock()
                  dbselectarea("SUBH")
                  dbselectarea("SB2")
                  dbsetorder(1)  // filil+cod+local
                  dbseek(filSB2+SUBH->UBPRODUTO+'01')
                  t11aDsp:=SaldoSB2()
                  msgalert("Saldo Disponivel Agora : "+transform(t11aDsp,"@E 999,999,999"), "Atenção")
                  dbselectarea("SUBH")
               EndIf
               dbselectarea("SUBL")
               dbskip()
            enddo
            dbselectarea("SUBH")
         else
            cReserva := GetSx8Num("SC0","C0_NUM")
            If a430Reserv({1,"VD",'',c5VenInt,filSUA, 'T5A='+SUBH->UBNUM+subh->ubitem+subh->ubproduto},;
               cReserva,;
               SUBH->UBPRODUTO,;
               POSICIONE("SB1",1,filSB1+SUBH->UBPRODUTO,"B1_LOCPAD"),;
               SUBH->UBQUANT,;
               {'',SUBH->UBLOTECTL,'',''})
               ConfirmSx8()
               dbselectarea("SC0")
               msunlock()
               dbselectarea("SB2")
               msunlock()
               dbselectarea("SUBH")
               RecLock("SUBH",.F.)
               SUBH->OK        := xMark
               SUBH->UBRESERVA := cReserva
               SUBH->UBQTDRESE := SUBH->UBQUANT
               msunlock()
               dbselectarea("SUBH")
            Else
               RollBackSx8()
               dbselectarea("SC0")
               msunlock()
               dbselectarea("SB2")
               msunlock()
               nTotConf := nTotConf - SUBH->UBVLRITEM
               nLucTemp := ((nLucPed*nTotConf)/100)  +  ((SUBH->UBVLRITEM * SUBH->UBMPLUCRO) /100)
               nLucPed  := (nLucTemp * 100) / nTotConf
               msgalert("Não Foi Possivel Reservar Estoque Pra Este Item !", "Atenção Verifique Disponibilidade")
               dbselectarea("SUBH")
               RecLock("SUBH",.F.)
               SUBH->OK := ""
               msunlock()
               dbselectarea("SUBH")
               dbselectarea("SB2")
               dbsetorder(1)  // filil+cod+local
               dbseek(filSB2+SUBH->UBPRODUTO+'01')
               t11aDsp:=SaldoSB2()
               msgalert("Saldo Disponivel Agora : "+transform(t11aDsp,"@E 999,999,999"), "Atenção")
               dbselectarea("SUBH")
            EndIf
         endif
      Else
         nFrete := 0
         nLucTemp   := ((nLucPed*nTotConf)/100)  -  ((SUBH->UBVLRITEM * SUBH->UBMPLUCRO) /100)
         //Novo lucro total
         nTotConf := nTotConf - SUBH->UBVLRITEM
         // Calcula novo % Lucro
         nLucPed  := (nLucTemp * 100) / iif(nTotConf==0,1,nTotConf)
         if alltrim(SUBH->UBLOTECTL)=="TABAUX"
            dbselectarea("SUBL")
            dbseek(subh->ubitem+subh->ubproduto)
            do while !eof() .and. subh->ubitem+subh->ubproduto==subl->ubitem+subl->ubproduto
               DbSelectArea('SC0')
               SC0->(DbSetOrder(1))
               SC0->(DbSeek(filSUA+SUBL->UBRESERVA))
               a430Reserv({3,SC0->C0_TIPO,SC0->C0_DOCRES,SC0->C0_SOLICIT,SC0->C0_FILRES},;
               SC0->C0_NUM,;
               SC0->C0_PRODUTO,;
               SC0->C0_LOCAL,;
               SC0->C0_QUANT,;
               { SC0->C0_NUMLOTE,;
               SC0->C0_LOTECTL,;
               SC0->C0_LOCALIZ,;
               SC0->C0_NUMSERI})
               //
               dbselectarea("SC0")
               msunlock()
               dbselectarea("SB2")
               msunlock()
               dbselectarea("SUBH")
               RecLock("SUBH",.F.)
               SUBH->OK        := ""
               SUBH->UBRESERVA := ''
               SUBH->UBLOTECTL := ""
               SUBH->UBQTDRESE := 0
               msunlock()
               dbselectarea("SUBL")
               //
               reclock("SUBL",.f.)
               dbdelete()
               msunlock()
               //
               DBSKIP()
            enddo
            dbselectarea("SUBH")
         else
            DbSelectArea('SC0')
            SC0->(DbSetOrder(1))
            SC0->(DbSeek(filSUA+SUBH->UBRESERVA))
            a430Reserv({3,SC0->C0_TIPO,SC0->C0_DOCRES,SC0->C0_SOLICIT,SC0->C0_FILRES},;
            SC0->C0_NUM,;
            SC0->C0_PRODUTO,;
            SC0->C0_LOCAL,;
            SC0->C0_QUANT,;
            { SC0->C0_NUMLOTE,;
            SC0->C0_LOTECTL,;
            SC0->C0_LOCALIZ,;
            SC0->C0_NUMSERI})
            //
            dbselectarea("SC0")
            msunlock()
            dbselectarea("SB2")
            msunlock()
            dbselectarea("SUBH")
            RecLock("SUBH",.F.)
            SUBH->OK        := ""
            SUBH->UBRESERVA := ''
            SUBH->UBQTDRESE := 0
            msunlock()
            dbselectarea("SUBH")
         endif
      Endif
      oHBrw1:oBrowse:Refresh()
   endif
   restarea(tHarea)
   oHGet1:CtrlRefresh()
   oHGet2:CtrlRefresh()
   oHGet4:CtrlRefresh()
Return
//*********************************************
static function infoprd  // chama tela de informações do produto
   local t5area:=getarea()
   u_T9()
   restarea(t5area)
return
//*********************************************
Static Function InfoLot  // mostra lotes selecionados para o Produto
   local areaLt:=getarea()
   Private oLtFont1 := TFont():New( "Courier New",0,-11,,.F.,0,,400,.F.,.F.,,,,,, )
   Private cLtMGet1:="Validade   Quantidade    Lote"+CRLF
   SetPrvt("oDlgLt","oLtPanel1","oLtMGet1","oLtBtn1")
   if alltrim(subh->ublotectl)<>"TABAUX"
      return .t.
   endif
   dbselectarea("SUBL")
   dbseek(subh->ubitem+subh->ubproduto)
   do while !eof() .and. subh->ubitem+subh->ubproduto==subl->ubitem+subl->ubproduto
      cLtMGet1:=cLtMGet1+dtoc(subl->UBDTVALID)+"  "+transform(subl->UBQUANT,"999,999,999")+"  "+subl->UBLOTECTL+CRLF
      dbskip()
   enddo
   oDlgLt   := MSDialog():New( 092,232,479,706,"Lotes Selecionados",,,.F.,,,,,,.T.,,,.T. )
   oLtPanel1:= TPanel():New( 004,004,SUBH->UBPRODUTO+"-"+SUBH->UBDESCR,oDlgLt,,.F.,.F.,,,220,020,.T.,.F. )
   oLtMGet1 := TMultiGet():New( 028,004,{|u| If(PCount()>0,cLtMGet1:=u,cLtMGet1)},oDlgLt,220,136,oLtFont1,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.T.,,,.F.,,  )
   oLtBtn1  := TButton():New( 168,096,"OK",oDlgLt,{||oDlgLt:End()},037,012,,,,.T.,,"",,,,.F. )
   oDlgLt:Activate(,,,.T.)
   restarea(areaLt)
Return
//*********************************************
static function fwprd  // chama tela de followup do produto
   local t5area:=getarea()
   u_T10('SUBH')
   restarea(t5area)
return
//*********************************************
static function fwcli  // chama tela de followup do cliente
   local t5area:=getarea()
   u_T7()
   restarea(t5area)
return
//*********************************************
static function t5Fim  // confirma saida.
   IF mlaltcota<>'S'
      oHDlg1:End()
   ENDIF
   oHDlg1:End()
   restarea(tHarea)
return .t.
//*********************************************
Static Function UBMarcar(nPar)    // marca/desmarca itens
   if empty(dBomPara)
      alert("Informe a Data de Faturamento !")
      oHBrw1:oBrowse:Refresh()
      return
   endif
   dbSelectArea("SUBH")
   dbGoTop()
   if nPar==1
      While SUBH->(!EOF())
         If !Marked("OK")
            Reclock("SUBH",.F.)
            SUBH->OK := xMark
            MsUnlock()
            Reservar()
         End If
         dbSelectArea("SUBH")
         SUBH->(dbSkip())
      EndDo
   elseif nPar==2
      While SUBH->(!EOF())
         If Marked("OK")
            Reclock("SUBH",.F.)
            SUBH->OK := ""
            MsUnlock()
            Reservar()
         EndIf
         dbSelectArea("SUBH")
         SUBH->(dbSkip())
      EndDo
   endif
   oHBrw1:oBrowse:Refresh()
   oHBrw1:oBrowse:GoBottom()
Return
//*****************************************
static function geraPDF()
   local t5area:=getarea()
   u_T5b('pdf')
   restarea(t5area)
return
//*********************************************
Static Function t5aB8(pPrd, pVal, pQtd)   //  seleção de Lote Manual
   Local oOK    := LoadBitmap(GetResources(),'br_verde')
   Local oNO    := LoadBitmap(GetResources(),'br_vermelho')
   local b8area :=getarea()
   local FilSB8 :=xfilial("SB8")
   local tmlote :=0
   local b8qry
   Private datamin:=date()+pval
   Private nqtdsol:=pqtd
   if !empty(SUBH->OK) .OR. !empty(SUBH->UBRESERVA)
      msgalert("Desmarque antes de selecionar Lote.", "Item ja reservado")
      return .t.
   endif
   if pqtd==0
      RECLOCK("SUBH",.F.)
      SUBH->UBDTVALID:=ctod("")
      SUBH->UBLOTECTL:=""
      MSUNLOCK()
      return .t.
   endif
   dbselectarea("SB8")
   tmlote:=len(sb8->b8_lotectl)
   b8qry:="SELECT CAST(B8_DTVALID AS DATETIME) AS B8DTVALID, B8_SALDO-B8_EMPENHO AS B8SALDO, B8_LOTECTL AS B8LOTECTL"
   b8qry+=" FROM "+retsqlname("SB8")+" B8 "
   b8qry+=" WHERE B8_FILIAL='"+FILSB8+"'"
   b8qry+=" AND B8_PRODUTO='"+pPrd+"'"
   b8qry+=" AND B8_SALDO-B8_EMPENHO>0"
   b8qry+=" AND B8_LOCAL='01'"
   b8qry+=" AND B8.D_E_L_E_T_=' '"
   b8qry:= ChangeQuery(b8qry)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,b8qry),"QSB8",.T.,.T.)
   dbgotop()
   aBrowse:={}
   do while !eof()
      aadd(aBrowse, {(QSB8->b8dtvalid>=datamin .or. Qsb8->b8saldo>nQtdSol), Qsb8->b8lotectl, Qsb8->b8dtvalid, Qsb8->b8saldo})
      dbskip()
   enddo
   DBSELECTAREA("QSB8")
   DBCLOSEAREA()
   if len(aBrowse)==0
      alert("Não Existem Lotes Disponiveis !")
      DBSELECTAREA("SUBH")
      return .t.
   endif
   tb8cod:="Codigo: "+pprd
   tb8des:="Descricao: "+SUBH->UBDESCR
   tb8val:="Validade Minima: "+DTOC(datamin)
   asort(aBrowse,,,{|a,b| a[2]<b[2]})
   ob8Dlg := MSDialog():New( 092,232,487,927,"Selecao de Lote - Armazem 01",,,.F.,,,,,,.T.,,,.T. )
   oB8Say1:= TSay():New( 004,008,{||tb8cod},ob8Dlg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,104,008)
   oB8Say2:= TSay():New( 012,008,{||tb8des},ob8Dlg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,328,008)
   oB8Say3:= TSay():New( 000,232,{||tb8val},ob8Dlg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,104,008)
   oBrowse:= TCBrowse():New( 024,004, 340/*largura*/, 142/*altura*/,, {'','Lote','Validade','Disponib'},{20,tmlote,50,50}, ob8Dlg,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )
   oBrowse:SetArray(aBrowse)
   oBrowse:bLine := {||{ If(aBrowse[oBrowse:nAt,01],oOK,oNO),;
   aBrowse[oBrowse:nAt,02],;
   aBrowse[oBrowse:nAt,03],;
   Transform(aBrowse[oBrowse:nAT,04],'@E 999,999.99') } }
   oBrowse:bLDblClick := {|| t5ab8a() }
   ob8Btn1:= TButton():New( 172,112,"Seleciona",ob8Dlg,{|| t5ab8a() },037,012,,,,.T.,,"",,,,.F. )
   ob8Btn2:= TButton():New( 172,176,"Fecha",ob8Dlg,{|| ob8dlg:End() },037,012,,,,.T.,,"",,,,.F. )
   ob8Dlg:Activate(,,,.T.)
   RESTAREA(B8AREA)
Return
//********************************
static function t5ab8a(cRet)
   if nqtdsol>aBrowse[oBrowse:nAT,04]
      msgalert("Este Lote Nao tem Quantidade suficiente para at]ender o Pedido","AVISO")
   else
      RECLOCK("SUBH",.F.)
      SUBH->UBDTVALID:=aBrowse[oBrowse:nAt,03]
      SUBH->UBLOTECTL:=aBrowse[oBrowse:nAt,02]
      MSUNLOCK()
      ob8dlg:End()
   endif
return
//********************************
static function geraped   // gera pedido de venda
   Local nParPer   := GetMV("FB_MBALPV")
   Local cMsg      := "Pedido Será bloqueado por frete superior"
   local ltudobem  :=.t.
   local Cubpedint :=""
   local ablqtot   :={}  // resumo dos bloqueios por dia
   local ablqcli   :={}  // resumo dos bloqueios por dia
   local ablqdia   :={}  // bloqueio por dia
   Local Nx
   Local i
   //=====================================================
   if nTotConf<=0
      MSGALERT("Nenhum item selecionado !","Aviso")
      return .t.
   endif
   if empty(cfCndPag)
      msgalert("Falta Prazo de Pagamento !","Aviso")
      return .t.
   endif
   if ofCBox1:nAt<1
      msgalert("Especifique o tipo de Frete !","Aviso")
      return .t.
   endif
   if empty(cNomTran) .and. nfTpFrt=="CIF"
      msgalert("Indique a transportadora !","Aviso")
      return .t.
   endif
   if dBomPara<date()
      msgalert("Data Invalida para Faturamento !","Aviso")
      return .t.
   endif
   if c5Frete>0
      if !u_ccnsenha( "Frete "+transform(c5frete, "@E 9,999.99"))
         return .t.
      endif
   endif
   dbselectarea("SUA")
   dbsetorder(1)  // filial+num
   dbseek(filsua+c5codigo)
   reclock("SUA",.f.)
   sua->ua_mennota:=cUAMENNOTA
   sua->ua_mennot1:=cUAMENNOT1
   sua->ua_maviso :=cUAMAVISO
   sua->ua_mavisof:=cUAMAVISOF
   sua->ua_numpcom:=cfOrdCmp
   msunlock()
   dbselectarea("SA1")
   dbsetorder(1)
   dbseek(filSA1+SUA->UA_CLIENTE+sua->ua_loja)
   //=====================================================
   // valida regras de negocio
   ltudobem:=.t.
   //=====================================================
   //validação do frete
   _nPerc := SUA->UA_MSFRETE * 100 / nTotConf
   if _nPerc >= nParPer
      cmsg:=cmsg+ENTER
      cmsg:=cmsg+"% Frete  : "+transform(_nperc,"@E 999.99%")+ENTER
      cmsg:=cmsg+"% Maximo : "+transform(nparper,"@E 999.99%")+ENTER
      cmsg:=cmsg+"R$ Frete : "+transform(SUA->UA_MSFRETE,"@E 999,999.99")+ENTER
      cmsg:=cmsg+"R$ Pedido: "+transform(nTotConf       ,"@E 999,999.99")
      msgInfo(cMsg)
   endif
   //=====================================================
   // regras de negocio
   IF LTUDOBEM
      if !FtRegraNeg(SUA->UA_CLIENTE, SUA->UA_LOJA, , cfCndPag)
         MSGALERT("Haverá bloqueio por regra de negocio","Aviso de Bloqueio Futuro")
      endif
   ENDIF
   //=====================================================
   // chamado 50762 - limites diarios
   // b1_base2 = p/dia/p/cliente
   // b1_base3 = p/dia/p/produto
   if ltudobem
      dbselectarea("SUBH")
      dbgotop()
      do while !eof()
         IF !empty(SUBH->OK)
            nUbQuant:=0
            if alltrim(SUBH->UBLOTECTL)=="TABAUX"
               dbselectarea("SUBL")
               dbseek(subh->ubitem+subh->ubproduto)
               do while !eof() .and. subh->ubitem+subh->ubproduto==subl->ubitem+subl->ubproduto
                  nUbQuant:=nUbQuant+SUBL->UBQUANT
                  dbskip()
               enddo
            else
               nUbQuant:= SUBH->UBQUANT
            endif
            ablqdia:=U_blqdia(SUA->UA_CLIENTE,sua->ua_loja,subh->ubproduto, nUbQuant )
            for i:=1 to len(ablqdia)
               //{produto , descricao,limtot,limcli, totven, excesso, C/T}
               if ablqdia[i][7]=="T"
                  aadd(ablqtot, ablqdia[i])
               else
                  aadd(ablqcli, ablqdia[i])
               endif
            next
         endif
         dbselectarea("SUBH")
         dbskip()
      enddo
      if len(ablqTOT)>0 .or. len(ablqcli)>0
         lTudoBem:=SnhExc(ablqtot, ablqcli)
      endif
   endif
   //=====================================================
   if !lTudoBem
      MsgAlert( "O Pedido nao sera gerado pois ira gerar bloqueios!", "Cotacao com Bloqueios")
      ohDlg1:End()
   else
      //=====================================================
      // stst5("Removendo Reservas da Cotação")
      CursorWait()
      dbselectarea("SUBH")
      dbgotop()
      do while !eof()
         If !empty(SUBH->UBRESERVA)
            if alltrim(SUBH->UBRESERVA)="TABAUX"
               dbselectarea("SUBL")
               dbseek(subh->ubitem+subh->ubproduto)
               do while !eof() .and. subh->ubitem+subh->ubproduto==subl->ubitem+subl->ubproduto
                  DbSelectArea('SC0')
                  DbSetOrder(1)
                  DbSeek(filSUA+SUBL->UBRESERVA)
                  a430Reserv({3,SC0->C0_TIPO,SC0->C0_DOCRES,SC0->C0_SOLICIT,SC0->C0_FILRES},;
                  SC0->C0_NUM,;
                  SC0->C0_PRODUTO,;
                  SC0->C0_LOCAL,;
                  SC0->C0_QUANT,;
                  { SC0->C0_NUMLOTE,;
                  SC0->C0_LOTECTL,;
                  SC0->C0_LOCALIZ,;
                  SC0->C0_NUMSERI})
                  dbselectarea("SUBH")
                  RECLOCK("SUBH",.F.)
                  SUBH->UBRESERVA:=""
                  SUBH->UBDTVALID:=CTOD("")
                  MSUNLOCK()
                  dbselectarea("SUBL")
                  dbskip()
               enddo
            else
               DbSelectArea('SC0')
               DbSetOrder(1)
               DbSeek(filSUA+SUBH->UBRESERVA)
               a430Reserv({3,SC0->C0_TIPO,SC0->C0_DOCRES,SC0->C0_SOLICIT,SC0->C0_FILRES},;
               SC0->C0_NUM,;
               SC0->C0_PRODUTO,;
               SC0->C0_LOCAL,;
               SC0->C0_QUANT,;
               { SC0->C0_NUMLOTE,;
               SC0->C0_LOTECTL,;
               SC0->C0_LOCALIZ,;
               SC0->C0_NUMSERI})
               dbselectarea("SUBH")
               RECLOCK("SUBH",.F.)
               SUBH->UBRESERVA:=""
               SUBH->UBDTVALID:=CTOD("")
               MSUNLOCK()
            endif
         endif
         dbselectarea("SUBH")
         dbskip()
      enddo
      dbselectarea("SC0")
      msunlock()
      dbselectarea("SB2")
      msunlock()
      dbselectarea("SUBH")
      dbgotop()
      //
      // Mauricio - Solutio - 25/03/2021 - Comentada linha abaixo
      // Jorge Alberto - Solutio - 30/06/2021 - Variaveis Publicas não devem ter o conteúdo alterado !!!
      ////bRefresh:={||}
      //
      aCab:={}
      aAdd(aCab, {"C5_BANCO"  , SUA->UA_NBANCO , Nil})
      aAdd(aCab, {"C5_BOMPARA", dBomPara  , NIL})
      aAdd(aCab, {"C5_CLIENTE", SUA->UA_CLIENTE, Nil})
      aAdd(aCab, {"C5_COMIS2" , SUA->UA_COMIS2 , Nil})
      aAdd(aCab, {"C5_CONDPAG", cfCndPag  , Nil})
      aAdd(aCab, {"C5_EMISSAO", dDataBase  , Nil})
      aAdd(aCab, {"C5_FRETE"  , c5Frete, Nil})
      aAdd(aCab, {"C5_GERAWMS", '1'   , Nil})
      aAdd(aCab, {"C5_IDBION" , SUA->UA_CODBION, Nil})  // MACHADO 290720
      aAdd(aCab, {"C5_LOJACLI", SUA->UA_LOJA , Nil})
      aAdd(aCab, {"C5_LOJAENT", SUA->UA_LOJA , Nil})
      aAdd(aCab, {"C5_MAVISO" , u_LimpaCE(sua->ua_maviso) , NIL})
      aAdd(aCab, {"C5_MAVISOF", u_LimpaCE(sua->ua_mavisof), NIL})
      aAdd(aCab, {"C5_MDTLIM" , date()+MLVALPED, NIL})
      aAdd(aCab, {"C5_MENNOTA", Alltrim(u_LimpaCE(SUA->UA_MENNOTA)), NIL})
      aAdd(aCab, {"C5_MENNOT1", u_LimpaCE(SUA->UA_MENNOT1), NIL})
      aAdd(aCab, {"C5_MPEDTD" , SUA->UA_MPEDTD, Nil}) //Adicionado Diógnes
      aAdd(aCab, {"C5_MFIDELI", SUA->UA_MFIDELI, Nil})
      aAdd(aCab, {"C5_MNOME"  , SA1->A1_NOME  , Nil})
      aAdd(aCab, {"C5_MNVEND" , SUA->UA_MVEND , Nil})
      aAdd(aCab, {"C5_MPEDFID", SUA->UA_MPEDFID, Nil})
      aAdd(aCab, {"C5_MSIGLAF", SUA->UA_MSIGLAF, Nil})
      aAdd(aCab, {"C5_MJUSFRT", SUA->UA_MJUSFRT, Nil})
      aAdd(aCab, {"C5_MMELFRT", SUA->UA_MMELFRT, Nil})
      aAdd(aCab, {"C5_MMELTRA", SUA->UA_MMELTRA, Nil})
      aAdd(aCab, {"C5_MSDIF"  , SUA->UA_MSDIF , Nil})
      aAdd(aCab, {"C5_MSFRETE", SUA->UA_MSFRETE, Nil})
      aAdd(aCab, {"C5_MTUDOF" , SUA->UA_MTUDOF  , Nil})
      //aAdd(aCab, {"C5_MPEDTD" , SUA->UA_MPEDTD  , Nil})
      aAdd(aCab, {"C5_NATUREZ", sa1->a1_NATUREZ, Nil})
      aAdd(aCab, {"C5_OPERA"  , SUA->UA_VOPE , Nil})    // MACHADO 170720
      aAdd(aCab, {"C5_TIPLIB" , "2", Nil})
      aAdd(aCab, {"C5_TIPO"   , "N"   , Nil})
      aAdd(aCab, {"C5_TIPOCLI", sa1->a1_tipo , Nil})
      aAdd(aCab, {"C5_TPFRETE", IF(ofCBox1:nAt==1,"C","F") , Nil})
      aAdd(aCab, {"C5_TRANSP" , SUA->UA_TRANSP , Nil})
      aAdd(aCab, {"C5_VEICULO", "000001"       , Nil})   // VEICULO PARA MDFE
      aAdd(aCab, {"C5_VEND1"  , SUA->UA_VEND , Nil})
      aAdd(aCab, {"C5_VEND2"  , SUA->UA_VEND2, Nil})
      DBSELECTAREA("SUBH")
      DBGOTOP()
      nX:=1
      aItens  :={}
      aItemFat:={}
      vc5num  :=""
      DO WHILE !EOF()
         IF !empty(SUBH->OK)
            aadd(aItemFat, {SUBH->UBNUM, SUBH->UBITEM, SUBH->UBPRODUTO, VC5NUM, StrZero(nX, 02),SUBH->UBLTFIXO, ""})
            //---------------------------
            vprcanv:=0          // machado chamado 52101
            vprcanv:=u_ANVISA(SUBH->UBPRODUTO,SUA->UA_CLIENTE, SUA->UA_LOJA)
            //---------------------------
            if alltrim(SUBH->UBLOTECTL)=="TABAUX"
               dbselectarea("SUBL")
               dbseek(subh->ubitem+subh->ubproduto)
               do while !eof() .and. subh->ubitem+subh->ubproduto==subl->ubitem+subl->ubproduto
                  aTmp := {}
                  aAdd(aTmp, {"C6_ITEM"   , StrZero(nX, 02), Nil})
                  aAdd(aTmp, {"C6_PRODUTO", SUBH->UBPRODUTO, Nil})
                  aAdd(aTmp, {"C6_QTDVEN" , SUBL->UBQUANT  , Nil})
                  aAdd(aTmp, {"C6_QTDLIB" , SUBL->UBQUANT  , Nil})
                  aAdd(aTmp, {"C6_PRCVEN" , SUBH->UBVRUNIT , Nil})
                  aAdd(aTmp, {"C6_OPER"   , c5TpVndn       , Nil})
                  aAdd(aTmp, {"C6_LOCAL"  , if(C5TpVnDn=="32","10",POSICIONE("SB1",1,filSB1+SUBH->UBPRODUTO,"B1_LOCPAD"))  , Nil})
                  aAdd(aTmp, {"C6_CLI"    , SUA->UA_CLIENTE, Nil})
                  aAdd(aTmp, {"C6_LOJA"   , SUA->UA_LOJA, Nil})
                  aAdd(aTmp, {"C6_PEDCLI" , cfOrdCmp       , Nil})
                  aAdd(aTmp, {"C6_NUMPCOM", cfOrdCmp       , Nil})
                  aAdd(aTmp, {"C6_ITPC"   , SUBH->UBITEMPC , Nil})
                  aAdd(aTmp, {"C6_ITEMPC" , SUBH->UBITEMPC , Nil})
                  aAdd(aTmp, {"C6_LOTECTL", SUBL->UBLOTECTL, Nil})
                  aAdd(aTmp, {"C6_LTFIXO",  SUBH->UBLTFIXO,  Nil})   // em 20/12/22 passa a indicar que dispensa validade minima.
                  //aAdd(aTmp, {"C6_REGWMS" , '1'            , Nil}) // removido por machado em 15/10/22 a pedido do carlos devido conflito com spark
                  If (alltrim(SUA->UA_MSIGLAF)=='TDF')
                     if !(c5TpVnDn$"28/30/32")
                        //aAdd(aTMP, {"C6_SERVIC"  , SUB->UB_SERVIC,  Nil}) //Adicionado Diógnes // removido por machado em 15/12/22 a pedido do carlos devido conflito com spark
                        aAdd(aTMP, {"C6_ENDPAD"  , SUB->UB_ENDPAD,  Nil}) //Adicionado Diógnes
                     endif
                     aAdd(aTMP, {"C6_ENTREG"  , SUB->UB_DTENTRE, Nil}) //Adicionado Diógnes
                     aAdd(aTMP, {"C6_SUGENTR" , SUB->UB_DTENTRE, Nil}) //Adicionado Diógnes
                     AAdd(aTMP, {"C6_DTFIMNR" , SUB->UB_DTENTRE, Nil}) //Adicionado Diógnes
                  EndIf
                  AAdd(aTMP, {"C6_PRCANV", vprcanv  ,Nil}) // machado chamado 52101
                  aAdd(aItens, aTmp)
                  aItemFat[len(aItemFat)][7]:=SUBL->UBLOTECTL
                  nX:=nX+1
                  dbselectarea("SUBL")
                  dbskip()
               enddo
            else
               aTmp := {}
               aAdd(aTmp, {"C6_ITEM"   , StrZero(nX, 02), Nil})
               aAdd(aTmp, {"C6_PRODUTO", SUBH->UBPRODUTO, Nil})
               aAdd(aTmp, {"C6_QTDVEN" , SUBH->UBQUANT  , Nil})
               aAdd(aTmp, {"C6_QTDLIB" , SUBH->UBQUANT  , Nil})
               aAdd(aTmp, {"C6_PRCVEN" , SUBH->UBVRUNIT , Nil})
               aAdd(aTmp, {"C6_OPER"   , c5TpVndn       , Nil})
               aAdd(aTmp, {"C6_LOCAL"  , if(C5TpVnDn=="32","10",POSICIONE("SB1",1,filSB1+SUBH->UBPRODUTO,"B1_LOCPAD"))  , Nil})
               aAdd(aTmp, {"C6_CLI"    , SUA->UA_CLIENTE, Nil})
               aAdd(aTmp, {"C6_LOJA"   , SUA->UA_LOJA, Nil})
               aAdd(aTmp, {"C6_PEDCLI" , cfOrdCmp       , Nil})
               aAdd(aTmp, {"C6_NUMPCOM", cfOrdCmp       , Nil})
               aAdd(aTmp, {"C6_ITPC"   , SUBH->UBITEMPC , Nil})
               aAdd(aTmp, {"C6_ITEMPC" , SUBH->UBITEMPC , Nil})
               aAdd(aTmp, {"C6_LOTECTL", SUBH->UBLOTECTL, Nil})
               aAdd(aTmp, {"C6_LTFIXO",  SUBH->UBLTFIXO,  Nil})                     // em 20/12/22 passa a indicar que dispensa validade minima.
               //aAdd(aTmp, {"C6_REGWMS" , IF(empty(SUBH->UBLOTECTL),'3','1'), Nil})// removido por machado em 15/10/22 a pedido do carlos devido conflito com spark
               If (alltrim(SUA->UA_MSIGLAF)=='TDF')
                  if !(c5TpVnDn$"28/30/32")
                     //aAdd(aTMP, {"C6_SERVIC"  , SUB->UB_SERVIC,  Nil}) //Adicionado Diógnes
                     aAdd(aTMP, {"C6_ENDPAD"  , SUB->UB_ENDPAD,  Nil}) //Adicionado Diógnes
                  endif
                  aAdd(aTMP, {"C6_ENTREG"  , SUB->UB_DTENTRE, Nil}) //Adicionado Diógnes
                  aAdd(aTMP, {"C6_SUGENTR" , SUB->UB_DTENTRE, Nil}) //Adicionado Diógnes
                  AAdd(aTMP, {"C6_DTFIMNR" , SUB->UB_DTENTRE, Nil}) //Adicionado Diógnes
               EndIf
               AAdd(aTMP, {"C6_PRCANV", vprcanv  ,Nil}) // machado chamado 52101
               aAdd(aItens, aTmp)
               aItemFat[len(aItemFat)][7]:=SUBH->UBLOTECTL
               nX:=nX+1
            endif
         endif
         DBSELECTAREA("SUBH")
         dbskip()
      enddo
      lMsErroAuto := .F.
      MsAguarde({|| MATA410(aCab, aItens, 3)},"Processamento Gravação Pedido","Aguarde a finalização do processamento...")
      If lMsErroAuto
         mostraerro()
         CursorArrow()
         msgalert("Pedido Não Foi Gerado.", "Aviso")
      Else
         CursorArrow()
         vC5NUM:=sc5->c5_num
         msgalert("Pedido "+vC5NUM+" Gerado.", "Aviso")
         // atualiza SUB e SUB5
         dbselectarea("SUB")
         dbsetorder(1)  // filial+num+item+produto
         filSc0:=xFilial("SC0")
         cubpedint:=""   // numero do pedido pfizer
         filsz8:=xfilial("SZ8")
         FOR NX:=1 TO LEN(aItemFat)
            dbseek(filSUB+aItemFat[nx][1]+aItemFat[nx][2]+aItemFat[nx][3])
            if found()
               reclock("SUB", .f.)
               SUB->UB_NUMPV :=vc5num   // aItemFat[nx][4]
               SUB->UB_ITEMPV:=aItemFat[nx][5]
               SUB->UB_LTFIXO:=aItemFat[nx][6]
               SUB->UB_LOTE  :=aItemFat[nx][7]
               msunlock()
               IF !empty(sub->ub_pedint)
                  cubpedint:=alltrim(sub->ub_pedint)
               endif
               if !empty(sub->ub_codbio)
                  // atualiza a sz8 (bionexo)  // machado 02/04/21
                  dbselectarea("SZ8")
                  dbsetorder(1)  // filial+cod+seq
                  dbseek(filsz8+sub->ub_codbio+sub->ub_seqbio)
                  if found()
                     reclock("SZ8",.f.)
                     sz8->z8_uvlcot:="PD="+vC5NUM
                     msunlock()
                  endif
               endif
               dbselectarea("SUB")
            else
               alert("Falha [1] na atualização do numero do PV")
            endif
            if empty(SUB->UB_NUMPV)
               alert("Falha [2] na atualização do numero do PV")
            endif
         next
         lGerPed := .F.
         lRetT15:=aItemfat
         // atualiza ZZ5
         DbSelectArea("ZZ5") // Atualiza status da cotacao
         DbSetOrder(2)       // filial+ubnum
         if dbseek(xfilial("ZZ5")+c5codigo)
            reclock("ZZ5", .f.)
            zz5->zz5_status:="PEDID"
            MsUnlock()
         endif
         // limpa temporaria
         dbselectarea("SUBL")
         dbgotop()
         do while !eof()
            reclock("SUBL",.f.)
            dbdelete()
            msunlock()
            dbskip()
         enddo
         dbgotop()
      EndIf
   endif
   ohDlg1:End()
return
//***************************************************
static function dscpag  // popula descricao da cond pagamento
   Local l_rtcndpag:= .T.
   Local msg_bloq := ""
   if dBomPara<date()
      alert("Informe a data para faturamento")
      return l_rtcndpag
   endif
   if !empty(cfCndPag)
      cfDscPag:=posicione("SE4", 1, filSE4+cfCndPag, "E4_DESCRI")
      oHGet6:CtrlRefresh()
   endif
   conf_rgng(@l_rtcndpag,@msg_bloq)
   listFopg()
   if !empty(msg_bloq)
      alert(msg_bloq)
   endif
return l_rtcndpag
//***************************************************
static function conf_rgng(l_rtcndpag,msg_bloq)
   Local filAcs:=xFilial("ACS")
   Local filAct:=xFilial("ACT")
   Local t5A_area:=getarea()
   Local cRegRgr := ""
   l_rtcndpag:=.F.
   CursorWait()
   dbselectarea("ACS")
   dbsetorder(2)  // filial+cliente+loja
   dbseek(filAcs+c5CodCli+c5Loja)
   if found()
      cRegRgr := ACS->ACS_CODREG
      dbselectarea("ACT")
      dbsetorder(1)  // filial+Cod.Registro
      dbseek(filAct+cRegRgr)
      Do While !eof() .and. ACT->ACT_CODREG ==cRegRgr
         if ACT->ACT_CondPg == cfCndPag .and. ACT->ACT_TPRGNG == "1"
            l_rtcndpag:=.T.
            exit
         endif
         ACT->(DbSkip())
      enddo
   endif
   if !l_rtcndpag
      msg_bloq :=  msg_bloq + "Bloqueio por CONDICAO DE PAGAMENTO" + ENTER
      msg_bloq :=  msg_bloq + "Não irá reservar estoque !! "  + ENTER
      msg_bloq :=  msg_bloq +" Acompanhe este pedido." + ENTER
      l_rtcndpag:=.t.
   endif
   CursorArrow()
   restarea(t5A_area)
Return
//***************************************************
static Function listFopg()   // popula simulação de parcelamento
   Local aCondPa:={}
   Local aFoPg  :={}
   lOCAL NI
   aadd(aFoPg,'Par.  Dt.Venc.  Vl.Par R$')
   aCondPa := Condicao(nTotConf,cfCndPag,0,dBomPara)
   for ni:=1 to len(aCondPa)
      aadd(aFoPg,padl(ni,2,"0")+'/'+padl(Len(aCondPa),2,"0")+'  ';
      + dToC(aCondPa[ni][1])+'  ';
      + transform(aCondPa [ni][2],'@E 9,999,999.99'))
   next
   //VarInfo("aCondPa",aCondPa)
   oFLBox1:SetArray(aFoPg)
   oFLBox1:GoTop()
   oFLBox1:Refresh()
Return
//***********************************************h****
static Function fdbompara()
   Local lRet := .F.
   If dBomPara>=Date()
      n5aValMin:=dBomPara+n5ValCur
      oHSay42:SetText(dtoc(n5aValMin))
      lRet := .T.
   EndIf
   listFopg()
Return lret
//***************************************************
static function simfrt  // chama simfrete
   local t15area:=getarea()
   Local aParamBox := {}
   Local aRet := {}
   if nfTpFrt=="CIF"
      IF MLSIMFRET=="S"
         U_FB912FAT( "SUACC", "S" )
      ELSE
         // contingencia sim frete
         aAdd(aParamBox,{1,"Transportadora",Space(6),"","","SA4","",0,.T.})
         If ParamBox(aParamBox,"Seleciona transp.",@aRet)
            M->UA_TRANSP := aRet[1]
         Endif
      Endif
      //campos populado pela rotina
      //M->UA_TRANSP  := aRetWS[1]  // TRANSPORTE  C 6
      //M->UA_FRETE   := Val(StrTran(StrTran(aRetWS[2],'.',''),',','.'))  // VALOR Frete N 14 2
      //M->UA_MJUSFRT := aRetWS[3]  // JUST Frete   C 250
      //M->UA_MMELFRT := Val(StrTran(StrTran(aRetWS[4],'.',''),',','.'))  // MELHOR Frete  N 14 2
      //M->UA_MMELTRA := aRetWS[5]  // MELHOR TRANSPORTADOR  C 6
      //M->UA_MSDIF   := M->UA_FRETE - M->UA_MMELFRT  // DIF FRETE N 12 2
      //M->UA_MSFRETE := Val(StrTran(StrTran(aRetWS[2],'.',''),',','.'))   // FRETE SimFrete  N 12 2
      restarea(t15area)
      dbselectarea("SUA")
      dbsetorder(1)  // filial+num
      dbseek(filsua+c5codigo)
      reclock("SUA",.f.)
      SUA->UA_TRANSP  :=M->UA_TRANSP
      SUA->UA_FRETE   :=M->UA_FRETE
      SUA->UA_MJUSFRT :=M->UA_MJUSFRT
      SUA->UA_MMELFRT :=M->UA_MMELFRT
      SUA->UA_MMELTRA :=M->UA_MMELTRA
      SUA->UA_MSDIF   :=M->UA_MSDIF
      SUA->UA_MSFRETE :=M->UA_MSFRETE
      msunlock()
      //
      cNomTran:= posicione("SA4",1,filSA4+M->UA_TRANSP  ,"A4_NOME")
      nFrete  := M->UA_FRETE
      //
   else
      msgalert("SIMFRETE apenas para operações CIF","SIMFRETE")
   endif
return  .t.
//***************************************************
static function dsctra  // popula descricao da transportadora
   if empty(cfNomTr) .and. !empty(cfCodTr)
      cfNomTr:=posicione("SA4", 1, filSA4+cfCodTr, "A4_NOME")
   endif
return .t.
//***************************************************
// pontos de entrada do pedido de venda
//MT410TOK FB001VLC *****
//   FVALCOLS *****
//   FVALRSTR FB902TMK ValdCom fBlockUf ******
//      fBlockSegm ******
//      fBlockClie ******
//      fBlockFabr ******
//      fBlockGrup ******
//      fBlockProd ******
//   FB912FAT FB909FAT *****
//
//M410LIOK FB904FAT *****
//
//A410AGRV FTRACKER FB212FAT *****
//
//M410STTS FB206FAT *****
//   FB904TMK FB902EST *****
//   FB906EST *****
//   FULTCOMPRA MT103UPC ******
//   FB210FAT *****
//   FB928FAT *****
//***************************************************
STATIC FUNCTION STST5(PM)      // MOSTRA STATUS DA OPERACAO
   oHSTS:SetText(PM)
RETURN
//***************************************************
User Function SelPag   // apresenta formas de pgto permitidas para o cliente
   SetPrvt("opDlg1","opLBox1","opBtn1")
   opDlg1  := MSDialog():New( 092,232,489,509,"Condições de Pagamento",,,.F.,,,,,,.T.,,,.T. )
   opLBox1 := TListBox():New( 004,004,,,124,164,,opDlg1,,CLR_BLACK,CLR_WHITE,.T.,,,,"",,,,,,, )
   opBtn1  := TButton():New( 176,044,"OK",opDlg1,{||opDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   opDlg1:Activate(,,,.T.)
Return
//***************************************************
User Function regOPER(pCli, pLoj, pTip, pPrd) // Regra campo SC6_OPER
   // Leef - koliveira - 27/02/19
   Local cTesRet := ""
   // Mauricio - Solutio - 25/03/2021 - Comentada linha abaixo
   // Jorge Alberto - Solutio - 30/06/2021 - Variaveis Publicas não devem ter o conteúdo alterado !!!
   // bRefresh:={||}
   ut5:=FWIsInCallStack('U_T5')
   IF !ut5
      cTesRet :=MaTesInt(2,,pCli,pLoj,If(pTip$'DB',"F","C"),pPrd,"C6_TES")
   endif
Return cTesRet
//*********************************************
static function vlltok(pcod, pdias, pquant)  //pre validação de atendimento de validade minima dos lotes
   local ni
   Private lret:=.f.
   Private aSaldo
   Private cQtMGet1
   Private cQtSay3    := Space(1)
   Private cQtSay4    := Space(1)
   Private cQtSay5    := Space(1)
   Private lPodeCur   := .F.
   Private nNewQt     := 0
   SetPrvt("oLtDlg1","oLtSay1","oLtSay2","oLtMGet1","oLtBtn1")
   SetPrvt("oQtDlg1","oLtSay1","oSay1","oSay2","oQtSay3","oQtSay4","oQtSay5","oQtMGet1","oQtBtn4","oQtBtn1")
   SetPrvt("oGet1","oQtBtn3")
   //
   dbselectarea("SB1")
   dbsetorder(1)
   //dbseek(filSB1+SUB5->UBPRODUTO)  // machado - alterado para usar o parametro pcod 29/10/20
   dbseek(filSB1+pcod)
   //
   CursorWait()
   nDiasVld := pdias
   cCodPro  := pcod
   cLocal   := "01"
   nQtd     := pquant
   nQtd2UM  := nil
   cLoteCtl := nil
   cNumLote := nil
   cLocaliza:= nil
   cNumSer  := nil
   aTravas  := nil
   lBaixaEmp:= nil
   cLocalAte:= nil
   lConsVenc:= .F.
   aLotesFil:= nil
   lEmpPrevisto:= nil
   dDataRef    := dDataBase
   lInfoWms    := nil
   cOP         := nil
   lSaldo      := nil
   nPercPrM    := nil
   lAtuSB2     := nil
   IF sb1->b1_tipo$lfvlcurta  // deve validar os lotes 29/10/20
      //verifico o saldo por lote do Produto
      aSaldo := SldPorLote( cCodPro, cLocal, nQtd, nQtd2UM, cLoteCtl, cNumLote, cLocaliza, cNumSer, aTravas, lBaixaEmp, cLocalAte, lConsVenc, aLotesFil, lEmpPrevisto, dDataRef, lInfoWms, cOP, lSaldo, nPercPrM, lAtuSB2 )
      showdsd:=.f.
      if Len( aSaldo ) ==1
         if aSaldo[1][7]>=n5aValMin
            dbselectarea("SUBH")
            if lPodealt
               RecLock("SUBH",.F.)
               SUBH->UBLOTECTL:=aSaldo[1][1]
               SUBH->UBDTVALID:=aSaldo[1][7]
               msunlock()
            endif
            lRet:=.t.
         else
            showdsd:=.t.
         endif
      endif
      if Len( aSaldo )<>1 .or. showdsd
         dbselectarea("SA1")
         dbsetorder(1)
         dbseek(filSA1+SUA->UA_CLIENTE+sua->ua_loja)
         if sa1->a1_mdiavlt>0
            reclock("SA1", .f.)
            sa1->a1_mdiavlt:=sa1->a1_mdiavlt*-1     // necessario para obter tambem os validade curta
            msunlock()
         endif
         aSaldo := SldPorLote( cCodPro, cLocal, 999999999, nQtd2UM, cLoteCtl, cNumLote, cLocaliza, cNumSer, aTravas, lBaixaEmp, cLocalAte, lConsVenc, aLotesFil, lEmpPrevisto, dDataRef, lInfoWms, cOP, lSaldo, nPercPrM, lAtuSB2 )
         dbselectarea("SA1")
         if sa1->a1_mdiavlt<0
            reclock("SA1", .f.)
            sa1->a1_mdiavlt:=sa1->a1_mdiavlt*-1     // retorna para original
            msunlock()
         endif
         nasaldo:=0
         aeval(aSaldo,{|x| nasaldo:=nasaldo+x[5]})
         if Len( aSaldo ) == 0
            alert("Produto Sem Saldo de Lotes Aptos Neste Momento.")
            lRet:=.f.
         elseif nasaldo<nqtd
            alert("Lotes Aptos Qtd Máxima Disponivel : "+transform(nasaldo, "999,999,999"))
         endif
         dbselectarea("SB1")
         dbsetorder(1)
         //dbseek(filSB1+SUB5->UBPRODUTO)// machado - alterado para usar o parametro pcod 04/01/22
         dbseek(filSB1+pcod)
         cQtMGet1:="Qtd Disp  Validade    Lote"+ENTER
         qtdcur:=0
         qtdlon:=0
         for ni:=1 to len(aSaldo)
            cQtMGet1:=cQtMGet1+str(aSaldo[ni][5],8,0)+"  "+dtoc(asaldo[ni][7])+"  "+asaldo[ni][1]+"  "+if(asaldo[ni][7]<n5aValMin,"Curta","")+ENTER
            if sb1->b1_tipo$lfvlcurta
               if asaldo[ni][7]<n5aValMin
                  qtdcur:=qtdcur+aSaldo[ni][5]
               else
                  qtdlon:=qtdlon+aSaldo[ni][5]
               endif
            else
               qtdlon:=qtdlon+aSaldo[ni][5]
            endif
         next
         IF  !(sb1->b1_tipo$lfvlcurta)  // nao avalia a validade 07/08/20
            lPodeCur:=.T.  // como não tem controle por tipo, permite curta  20/08/20
            if lPodeAlt
               lRet:=DESDOBRA(.f.)
            endif
         ELSE
            oQtFont1 := TFont():New( "Courier New",0,-11,,.F.,0,,400,.F.,.F.,,,,,, )
            oQtDlg1  := MSDialog():New( 092,232,586,795,"Seleção de Lotes Disponiveis-04012022",,,.F.,,,,,,.T.,,,.T. )
            oPanel1  := TPanel():New( 000,016,"PRD",oQtDlg1,,.F.,.F.,,,240,020,.T.,.F. )
            oPanel2  := TPanel():New( 024,016,""   ,oQtDlg1,,.F.,.F.,,,240,040,.T.,.F. )
            oPanel3  := TPanel():New( 068,016,""   ,oQtDlg1,,.F.,.F.,,,240,036,.T.,.F. )
            oQtSay3  := TSay():New( 004,008,{||"VldMin"},oPanel2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,076,008)
            oQtSay4  := TSay():New( 028,008,{||"QtLon"} ,oPanel2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,136,008)
            oQtSay5  := TSay():New( 016,008,{||"QtCur"} ,oPanel2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,140,008)
            //
            oCBox1   := TCheckBox():New( 008,008,"Permitir Validade Curta",{|u| If(PCount()>0,lPodeCur:=u,lPodeCur)},oPanel3,076,008,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
            if lPodeAlt
               oQtBtn3a := TButton():New( 020,008,"Desdobra",oPanel3,{||lRet:=DESDOBRA()},037,012,,,,.T.,,"",,,,.F. )
               //
               oSay2    := TSay():New( 008,088,{||"OU"},oPanel3,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,016,008)
               //
               oSay1    := TSay():New( 008,100,{||"Altere Quantidade Para :"},oPanel3,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,060,008)
               oGet1    := TGet():New( 008,175,{|u| If(PCount()>0,nNewQt:=u,nNewQt)},oPanel3,036,008,'999,999,999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nNewQt",,)
               oQtBtn2  := TButton():New( 020,175,"Aplica",oPanel3,{||RecDsdob()},036,012,,,,.T.,,"",,,,.F. )
            endif
            //
            oQtMGet1 := TMultiGet():New( 108,004,{|u| If(PCount()>0,cQtMGet1:=u,cQtMGet1)},oQtDlg1,268,112,oQtFont1,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.T.,,,.F.,,  )
            oQtBtn4  := TButton():New( 224,124,"CANCELA",oQtDlg1,{||oQtDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
            oQtBtn3  := TButton():New( 224,044,"   OK  ",oQtDlg1,{||lRet:=DESDOBRA(.T.)},037,012,,,,.T.,,"",,,,.F. )
            oPanel1:SetText(SUBH->UBPRODUTO+"-"+SUBH->UBDESCR+" Tipo: "+sb1->b1_tipo)
            oQtSay3:SetText("Validade Minima : "+dtoc(n5aValMin))
            oQtSay4:SetText("Qtd. Com Validade Minima.: "+transform(qtdlon,"999,999,999"))
            oQtSay5:SetText("Qtd. Com Validade Curta..: "+transform(qtdcur,"999,999,999"))
            //
            oQtDlg1:Activate(,,,.T.)
         endif
      endif
   else
      lret:=.t.
   endif
   CursorArrow()
return lRet
//*********************************************
static function RecDsdob()  // altera quantidade do produto
   local b1qe
   local qtsugi
   local qtsugs
   if !lPodeAlt
      return .t.
   endif
   b1qe:=posicione("SB1",1,filsb1+SUBH->UBPRODUTO,"B1_QE")
   If nNewQt % B1QE <> 0
      qtsugi:=int(nNewQt/B1QE)-1
      qtsugs:=int(nNewQt/B1QE)+1
      qtsugi:=qtsugi*B1QE
      qtsugs:=qtsugs*B1QE
      MsgStop( "Quantidade digitada não é multiplo de B1_QE = " + cValToChar( B1QE ) + "!" + CRLF + ;
      "Quantidades sugeridas " + alltrim(str(qtsugi))+" ou "+alltrim(str(qtsugs)), "Atenção!!![T5A]" )
      return .f.
   endif
   dbselectarea("SUB")
   dbsetorder(1)  // filial+num+item+produto
   dbseek(filsub+sua->UA_NUM+subh->UBITEM+subh->UBPRODUTO)
   if !FOUND()
      alert("ERRO DE SINCRONIA - QTD NAO FOI ALTERADA NA COTACAO !")
   else
      reclock("SUB",.f.)
      SUB->UB_QUANT  :=nNewQt
      SUB->UB_VLRITEM:=nNewQt*SUB->UB_VRUNIT
      msunlock()
      dbselectarea("SUB5")
      dbsetorder(1)  // ubitem  // mantem assim pq será restaurada qdo sair da rotina
      dbseek(subh->UBITEM)
      reclock("SUB5",.f.)
      SUB5->UBQUANT  :=nNewQt
      SUB5->UBVLRITEM:=nNewQt*SUB5->UBVRUNIT
      msunlock()
   endif
   dbselectarea("SUBH")
   reclock("SUBH",.f.)
   SUBH->UBQUANT  :=nNewQt
   SUBH->UBVLRITEM:=nNewQt*SUBH->UBVRUNIT
   msunlock()
   oQtDlg1:End()
   oHBrw1:oBrowse:Refresh(.t.)
   lAltQtd:=.t.
return .t.
//*********************************************
static function desdobra(pFechar)   // desdobra produto em lotes na cotacao
   local ni
   local np
   local adsd:={}
   local onqtd:=nqtd
   if !lPodeAlt
      if lPodeCur
         dbselectarea("SUBH")
         reclock("SUBH",.F.)
         SUBH->UBLTFIXO:="L"    // indica que o item esta dispensado de validade curta
         msunlock()
      endif
      if pFechar
         oQtDlg1:End()
      endif
      return .t.
   endif
   if (!lPodeCur .and. nqtd>qtdlon) .or. (nqtd>qtdlon+qtdcur)
      alert("Operação Invalida, Não Há Saldo Suficiente !")
      return .f.
   endif
   for ni:=1 to len(asaldo)
      if  asaldo[ni][7]>=n5aValMin .or. lPodeCur
         np:=ascan(adsd, {|x|x[1]==asaldo[ni][1]})
         if asaldo[ni][5]>=onqtd
            //          lote         ,quant, validade
            if np>0
               adsd[np][2]:=adsd[np][2]+onqtd
            else
               aadd(adsd, {asaldo[ni][1],onqtd,asaldo[ni][7]})
            endif
            onqtd:=0
         else
            if np>0
               adsd[np][2]:=adsd[np][2]+asaldo[ni][5]
            else
               aadd(adsd, {asaldo[ni][1],asaldo[ni][5],asaldo[ni][7]})
            endif
            onqtd:=onqtd-asaldo[ni][5]
         endif
      endif
      if onqtd==0
         exit
      endif
   next
   // exclui quaisquer ocorrencias, vale sempre a ultima
   dbselectarea("SUBL")
   dbseek(subh->ubitem+subh->ubproduto)
   do while !eof() .and. subh->ubitem+subh->ubproduto==subl->ubitem+subl->ubproduto
      dbdelete()
      dbskip()
   enddo
   // inclui nova distribuição
   for ni:=1 to len(adsd)
      dbselectarea("SUBL")
      reclock("SUBL",.t.)
      SUBL->UBITEM   :=SUBH->UBITEM
      SUBL->UBPRODUTO:=SUBH->UBPRODUTO
      SUBL->UBDTVALID:=adsd[ni][3]
      SUBL->UBQUANT  :=adsd[ni][2]
      SUBL->UBLOTECTL:=adsd[ni][1]
      msunlock()
   next
   dbselectarea("SUBH")
   RecLock("SUBH",.F.)
   SUBH->UBLOTECTL:="TABAUX"
   SUBH->UBDTVALID:=dBomPara+n5Valcur
   msunlock()
   lRet   :=.t.
   if pFechar
      oQtDlg1:End()
   endif
return .t.
//*********************************************
USER FUNCTION LFIMPT5A  // apresenta impostos
   local filsb1:=xfilial("SB1")
   local cTipo := Posicione("SA1",1,xFilial("SA1") + c5CodCli + c5Loja,"A1_TIPO")
   MaFisIni(c5CodCli,;                      // 01 - Codigo Cliente/Fornecedor
   c5loja,;                                 // 02 - Loja do Cliente/Fornecedor
   "C",;                                    // 03 - C:Cliente , F:Fornecedor
   "N",;                                    // 04 - Tipo da NF
   cTipo,;                                  // 05 - Tipo do Cliente/Fornecedor
   MaFisRelImp("MT100", {"SF2", "SD2"}),;   // 06 - Relacao de Impostos que suportados no arquivo
   ,;                                       // 07 - Tipo de complemento
   ,;                                       // 08 - Permite Incluir Impostos no Rodape .T./.F.
   "SB1",;                                  // 09 - Alias do Cadastro de Produtos - ("SBI" P/ Front Loja)
   "MATA461")                               // 10 - Nome da rotina que esta utilizando a funcao
   //Enquanto houver itens
   dbselectarea("SUBH")
   dbgotop()
   DO WHILE !EOF()
      IF !empty(SUBH->OK)
         //Adiciona o item nos tratamentos de impostos
         dbselectarea("SB1")
         dbsetorder(1)
         DbSeek(filsb1+subh->ubproduto)
         cTes := MaTesInt(2,c5TpVndn,c5CodCli,c5Loja,"C",SB1->B1_COD)
         MaFisAdd(subh->ubproduto,;    // 01 - Codigo do Produto                    ( Obrigatorio )
         cTes       ,;             // 02 - Codigo do TES                        ( Opcional )
         subh->ubquant ,;          // 03 - Quantidade                           ( Obrigatorio )
         subh->ubvrunit,;          // 04 - Preco Unitario                       ( Obrigatorio )
         0              ,;         // 05 - Desconto
         ""           ,;           // 06 - Numero da NF Original                ( Devolucao/Benef )
         ""             ,;         // 07 - Serie da NF Original                 ( Devolucao/Benef )
         0,;                       // 08 - RecNo da NF Original no arq SD1/SD2
         0,;                       // 09 - Valor do Frete do Item               ( Opcional )
         0,;                       // 10 - Valor da Despesa do item             ( Opcional )
         0,;                       // 11 - Valor do Seguro do item              ( Opcional )
         0,;                       // 12 - Valor do Frete Autonomo              ( Opcional )
         subh->ubvlritem,;         // 13 - Valor da Mercadoria                  ( Obrigatorio )
         0,;                       // 14 - Valor da Embalagem                   ( Opcional )
         SB1->(RecNo()),;          // 15 - RecNo do SB1
         0)                        // 16 - RecNo do SF4
      endif
      dbselectarea("SUBH")
      dbskip()
   EndDo
   dbselectarea("SUBH")
   dbgotop()
   oXDlg1:= MSDialog():New( 092,232,322,970,"Impostos",,,.F.,,,,,,.T.,,,.T. )
   OXMP1 := MaFisRodape(1,oXDlg1, ,{004,008,356,100},,.T. )
   oXDlg1:Activate(,,,.T.)
   MaFisEnd()
RETURN .T.
//****************************************************
user function blqdia(pCodCli,pLoja,pProduto, pQuant)
   // chamado 50762 - limites de venda diarios
   local aret   :={}
   local dqry   :=""
   local aBDarea:=getarea()
   LOCAL b1area :=SB1->(GetArea())
   local d2area :=SD2->(GetArea())
   local filSB1 :=xFilial("SB1")
   local filSD2 :=xFilial("SD2")
   local filSF4 :=xFilial("SF4")
   local limdc, limdt, vndt, vndc
   vndt:=pquant
   vndc:=pquant
   dbselectarea("SB1")
   dbsetorder(1)
   dbseek(filsb1+pProduto)
   limdc:=VAL(sb1->b1_base3)  // limite por dia por cliente
   limdt:=VAL(sb1->b1_base2)  // limite por dia total
   if limdt>0
      // TOTAL POR DIA
      dqry:="SELECT SUM(D2_QUANT) AS QTVEN FROM "+retsqlname("SD2")+" D2 ""
      dqry+=" INNER JOIN "+retsqlname("SF4")+" F4 ON (F4_FILIAL='"+FILSF4+"' AND D2_TES=F4_CODIGO AND F4.D_E_L_E_T_=' ' AND F4_DUPLIC='S')"
      dqry+=" WHERE D2_COD='"+pProduto+"' AND D2_EMISSAO='"+dtos(date())+"'"
      dqry+=" AND D2.D_E_L_E_T_=' ' AND D2_FILIAL='"+filsd2+"'"
      TCQUERY dqry NEW ALIAS 'XSD2'
      dbgotop()
      if !eof()
         vndt:=vndt+xsd2->qtven
      endif
      if vndt>limdt
         aadd(aRet,{pProduto, left(sb1->b1_desc,30), limdt, limdc , xsd2->qtven, vndt   ,"T"})
         //    {produto                        , limtot,limcli, totven     , excesso}
      endif
      dbclosearea()
   endif
   if limdc>0
      // POR CLIENTE POR DIA
      dqry:="SELECT SUM(D2_QUANT) AS QTVEN FROM "+retsqlname("SD2")+" D2 ""
      dqry+=" INNER JOIN "+retsqlname("SF4")+" F4 ON (F4_FILIAL='"+FILSF4+"' AND D2_TES=F4_CODIGO AND F4.D_E_L_E_T_=' ' AND F4_DUPLIC='S')"
      dqry+=" WHERE D2_COD='"+pProduto+"' AND D2_EMISSAO='"+dtos(date())+"'"
      dqry+=" AND D2.D_E_L_E_T_=' ' AND D2_FILIAL='"+filsd2+"'"
      dqry+=" AND D2_CLIENTE='"+pcodcli+"' AND D2_LOJA='"+ploja+"'"
      TCQUERY dqry NEW ALIAS 'XSD2'
      dbgotop()
      if !eof()
         vndc:=vndc+xsd2->qtven
      endif
      if vndc>limdc
         aadd(aRet,{pProduto, left(sb1->b1_desc,30), limdt, limdc , xsd2->qtven, vndc   ,"C"})
         //    {produto                        , limtot,limcli, totven     , excesso}
      endif
      dbclosearea()
   ENDIF
   restarea(d2area)
   restarea(b1area)
   restarea(abdarea)
return aret
//****************************************************
Static Function SnhExc(pextot, pexcli)
   Local nOpc := GD_INSERT+GD_DELETE+GD_UPDATE
   local aHoBrwT :={}
   local aHoBrwC :={}
   local ni, nj
   Local lok      := .f.
   local snharea  :=getarea()
   Private aCoBrwT :={}
   Private aCoBrwC :={}
   Private aChfCod:= {}
   Private aChfNom:= {}
   Private aChfSen:= {}
   Private cCSenha:= Space(8)
   Private nCAutoriz
   dbselectarea("Z04")
   dbsetorder(1)  // filial+nome
   dbgotop()
   do while !eof()
      if ALLTRIM(Z04->Z04_MSBLQL) == '2' .AND. ALLTRIM(Z04->Z04_MODULO) == 'CRM'
         aadd(aChfCod, Z04->Z04_CODPRT)
         aadd(aChfNom, Z04->Z04_NOME)
         aadd(aChfSen, Z04->Z04_SENHA)
      EndIf
      dbskip()
   enddo
   if len(aChfNom)==0
      msgAlert("Cadastre Administradores","Falta Z04")
      return .T.
   endif
   //--------------------------------------------
   Aadd(aHoBrwt,{"Produto"  ,"","@!"        ,15,0,"","","C","","" })
   Aadd(aHoBrwt,{"Descricao","","@!"        ,30,0,"","","C","","" })
   Aadd(aHoBrwt,{"LimTotDia","","@E 999,999",07,0,"","","N","","" })
   Aadd(aHoBrwt,{"LimCliDia","","@E 999,999",07,0,"","","N","","" })
   Aadd(aHoBrwt,{"Vendido"  ,"","@E 999,999",07,0,"","","N","","" })
   Aadd(aHoBrwt,{"Total"    ,"","@E 999,999",07,0,"","","N","","" })
   For nI := 1 To LEN(pextot)
      alinha:=array(7)
      for nj:=1 to len(pextot[ni])
         alinha[nj]:=pextot[ni][nj]
      next
      alinha[7]:=.f.
      Aadd(aCoBrwt,alinha)
   Next
   //--------------------------------------------
   Aadd(aHoBrwc,{"Produto"  ,"","@!"        ,15,0,"","","C","","" })
   Aadd(aHoBrwc,{"Descricao","","@!"        ,30,0,"","","C","","" })
   Aadd(aHoBrwc,{"LimTotDia","","@E 999,999",07,0,"","","N","","" })
   Aadd(aHoBrwc,{"LimCliDia","","@E 999,999",07,0,"","","N","","" })
   Aadd(aHoBrwc,{"Vendido"  ,"","@E 999,999",07,0,"","","N","","" })
   Aadd(aHoBrwc,{"Total"    ,"","@E 999,999",07,0,"","","N","","" })
   For nI := 1 To LEN(pexcli)
      alinha:=array(7)
      for nj:=1 to len(pexcli[ni])
         alinha[nj]:=pexcli[ni][nj]
      next
      alinha[7]:=.f.
      Aadd(aCoBrwc,alinha)
   Next
   //--------------------------------------------
   SetPrvt("oExFon","oExDlg","oExSay1","oExSay2","oExGrp1","oExBoxT","oExGrp2","oExBoxC","oExGet1","oExBtn1","oExBtn2","oExCBx1")
   oExFon     := TFont():New( "Courier New",0,-11,,.F.,0,,400,.F.,.F.,,,,,, )
   oExDlg     := MSDialog():New( 092,232,636,1039,"Vendas Acima do Limite Diário",,,.F.,,,,,,.T.,,,.T. )
   oExSay1    := TSay():New( 248,008,{||"Autorizado Por"},oExDlg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,044,008)
   oExSay2    := TSay():New( 248,164,{||"Senha"},oExDlg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oExGrp1    := TGroup():New( 004,004,120,392,"Excede Vendas Totais",oExDlg,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oExGrp2    := TGroup():New( 124,004,240,392,"Excede Vendas Por Cliente",oExDlg,CLR_BLACK,CLR_WHITE,.T.,.F. )
   //
   oExBrwT      := MsNewGetDados():New(012,008,116,388,nOpc,'AllwaysTrue()','AllwaysTrue()','',{},0,99,'AllwaysTrue()','','AllwaysTrue()',oExGrp1,aHoBrwT,aCoBrwT )
   sleep(1000)
   oExBrwC      := MsNewGetDados():New(132,008,236,388,nOpc,'AllwaysTrue()','AllwaysTrue()','',{},0,99,'AllwaysTrue()','','AllwaysTrue()',oExGrp2,aHoBrwC,aCoBrwC )
   //
   oExGet1    := TGet():New( 248,196,{|u| If(PCount()>0,ccSenha:=u,ccSenha)},oExDlg,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.T.,"","cCSenha",,)
   oExBtn1    := TButton():New( 248,280,"Autoriza",oExDlg,{||lOk:=chksenha()},037,012,,,,.T.,,"",,,,.F. )
   oExBtn2    := TButton():New( 248,352,"Fecha",oExDlg,{||oEXDlg:End()},037,012,,,,.T.,,"",,,,.F. )
   oExCBx1    := TComboBox():New( 248,056,{|u| If(PCount()>0,ncautoriz:=u,ncautoriz)},aChfNom,092,010,oExDlg,,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,ncautoriz )
   oExDlg:Activate(,,,.T.)
   restarea(snharea)
Return LOK
//****************************************************
static function chksenha
   local lret:=.t.
   local i
   if achfsen[oExCBx1:nAt]<>cCSenha
      msgalert("Senha Invalida ","Acesso negado")
      lret:=.f.
   endif
   //----------------
   For i:=1 to len(aCoBrwt)
      u_logccn( achfCod[oExCBx1:nAt], SUA->UA_VEND, SUA->UA_NUM,"", aCoBrwt[i][1], "Limite TOTAL Qtd Venda Excedido Limite : "+str(aCoBrwt[i][3],6,0)+" Autoriz : "+str(aCoBrwt[i][6],6,0))
   next
   For i:=1 to len(aCoBrwC)
      u_logccn( achfCod[oExCBx1:nAt], SUA->UA_VEND, SUA->UA_NUM,"", aCoBrwC[i][1], "Limite CLIENTE Qtd Venda Excedido Limite : "+str(aCoBrwC[i][4],6,0)+" Autoriz : "+str(aCoBrwC[i][6],6,0))
   next
   oExDlg:End()
return lret  // o retorno indica se pode ou nao prosseguir.
//****************************************************
user Function CCNSenha(pMtv)  // Pedido de senha para processos gerais
   // Leef Tecnologia - Paulo Machado - 01/11/2021
   // -----------------------------------------------
   Local lRet:=.f.
   local snharea:=getarea()
   Private cCSenha  := Space(8)
   Private nCAutoriz
   default pMtv:="Autorização Geral"
   SetPrvt("oCDlg1","oCSay1","oCSay2","oCSay3","oCSay4","oCBtn1","oCBtn2","oCGet1","oCGet3","oCCBox1","oCCBox2")
   aChfCod:={}
   aChfNom:={}
   aChfSen:={}
   dbselectarea("Z04")
   dbsetorder(1)  // filial+nome
   dbgotop()
   do while !eof()
      if ALLTRIM(Z04->Z04_MSBLQL) == '2' .AND. ALLTRIM(Z04->Z04_MODULO) == 'CRM'
         aadd(aChfCod, Z04->Z04_CODPRT)
         aadd(aChfNom, Z04->Z04_NOME)
         aadd(aChfSen, Z04->Z04_SENHA)
      EndIf
      dbskip()
   enddo
   if len(aChfNom)==0
      msgAlert("Cadastre Administradores","Falta Z04")
      return .t.
   endif
   oCDlg1  := MSDialog():New( 092,232,348,578,"Autorizaçao CCN para:",,,.F.,,,,,,.T.,,,.T. )
   oCSay1  := TSay():New( 004,012,{||pMtv},oCDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,048,008)
   oCSay2  := TSay():New( 024,012,{||"Autorizado Por"},oCDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,052,008)
   oCSay3  := TSay():New( 044,012,{||"Senha"},oCDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oCCBox1 := TComboBox():New( 032,012,{|u| If(PCount()>0,nCAutoriz:=u,nCAutoriz)},aChfNom,144,010,oCDlg1,,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,nCAutoriz )
   oCGet3  := TGet():New( 052,012,{|u| If(PCount()>0,cCSenha:=u,cCSenha)},oCDlg1,060,008,'@K',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.T.,"","cCSenha",,)
   oCBtn1  := TButton():New( 096,036,"Confirmar",oCDlg1,{||lRet:=ccnsenha01(pMtv)},037,012,,,,.T.,,"",,,,.F. )
   oCBtn2  := TButton():New( 096,092,"Cancelar",oCDlg1,{||ocDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   oCDlg1:Activate(,,,.T.)
   restarea(snharea)
Return lRet
//*****************************************
static function ccnsenha01(pMtv)  // confirmação
   local lret   :=.t.
   Local cLogTxT := ''
   if achfsen[oCCBox1:nAt]<>cCSenha
      msgalert("Senha Invalida ","Acesso negado")
      lret:=.f.
   else
      cLogTxT := pMtv
      //        USRADM              , USRCCN      , COTA       , ITEM , PROD , HIST
      u_logccn( achfCod[oCCBox1:nAt], SUA->UA_VEND, SUA->UA_NUM,""    , ""   , cLogTxT )
   endif
   ocDlg1:End()
return lret
//****************************************************************
