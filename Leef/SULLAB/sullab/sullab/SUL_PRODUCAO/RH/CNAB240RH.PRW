#include "rwmake.ch"
#include "totvs.ch"        
#include "protheus.ch" 
#include "FIVEWIN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍ»±±
±±ºPrograma  ³ CNAB240RH  ºAutor  ³ Reiner    º Data ³  28/04/2021   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍ   º±±
±±ºDesc.     ³  Cnab unificado da folha  - Banco do Brasil           º±±
±±º          ³                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³  SulLab                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function CNAB240RH()
                
SetPrvt("DTEMP,CNOMARQ,NARQ,NTOT,CAGENCIA,CCTACOR,cBanco,cCodConv,cDgVAg,cDgVCta")
SetPrvt("CRAZSOC,CDATAGRV,CDTTIME,CDATACRD,DDATFOL,cEndEmp,cMunEmp,cCEPEmp,cEstEmp")
SetPrvt("NSEQUEN,CSEQUEN,NSEQLOTE,CSEQLOTE,nQtdLotes,CSEQHDR,NTOTAL,CREG,NTIPO,CTIPO,")
SetPrvt("cNomeBco,oTipo,cMatIni,cMatFim")

DEFINE MSDIALOG oDlg1 TITLE "Tipo de Pagamento" FROM 0,0 TO 250,300 PIXEL
@ 010, 050 RADIO oTipo VAR nTipo 3D SIZE 90,10 PROMPT 'Folha Mensal','Adiant.Quinzenal','1a Parc.Decimo','2a Parc.Decimo','Autonomo','VEX','Ferias','Rescisao' OF oDlg1 PIXEL
@ 090, 050 BUTTON "Confirma" SIZE 40,10 PIXEL ACTION (lOk:=.T.,oDlg1:End())
@ 090, 095 BUTTON "Cancela"  SIZE 40,10 PIXEL ACTION (lOk:=.F.,oDlg1:End())
ACTIVATE DIALOG oDlg1 CENTERED 

If !lOk
   Return
Endif   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametros da rotina.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPerg := Padr("CNAB240RH",10)
AjustaSX1(cPerg)
Pergunte(cPerg)    

cTipo    := Str(nTipo,1)
cMatIni  := MV_PAR03
cMatFim  := MV_PAR04
cBanco   := MV_PAR05                      // COD. DO BANCO
cAgencia := MV_PAR06                      // COD. DA AGENCIA DA EMPRESA
cCtaCor  := MV_PAR07                      // COD. DA CONTA CORRENTE   
cCodConv := MV_PAR08                      // CODIGO DO CONVENIO
cRazSoc  := SUBS( SM0->M0_NOME,1,30 )     // RAZAO SOCIAL DA EMPRESA 
cEndEmp  := SUBS( SM0->M0_ENDCOB,1,30 )   // ENDERECO EMPRESA
cMunEmp  := SUBS( SM0->M0_CIDCOB,1,20 )   // CIDADE
cCEPEmp  := SM0->M0_CEPCOB                // CEP
cEstEmp  := SM0->M0_ESTCOB                // UF  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acessar o dados do Arquivo de Empresa SM0.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAlias := Alias()
dbSelectArea("SM0")
dbSetOrder(1)   // forca o indice na ordem certa
nRegistro := Recno()
cEmpFil   := SUBS(cNumEmp,1,2)+cFilAnt
//dbSeek(SUBS(cNumEmp,1,2)+cFilAnt)
dbSeek(cEmpFil)

If nTipo = 1 // Folha Mensal                                      
   cNomArq := "\RH\FM" + cFilAnt + cBanco + AllTrim(cAgencia) + STRZERO(DAY(DATE()),2) + STRZERO(MONTH(DATE()),2) + ".REM"
ElseIf nTipo = 2  // Adiantamento Quinzenal
   cNomArq := "\RH\AQ" + cFilAnt + cBanco + AllTrim(cAgencia) + STRZERO(DAY(DATE()),2) + STRZERO(MONTH(DATE()),2) + ".REM"
ElseIf nTipo = 3  // 1ª parcela
   cNomArq := "\RH\1P" + cFilAnt + cBanco + AllTrim(cAgencia) + STRZERO(DAY(DATE()),2) + STRZERO(MONTH(DATE()),2) + ".REM"
ElseIf nTipo = 4 // 2ª parcela
   cNomArq := "\RH\2P" + cFilAnt + cBanco + AllTrim(cAgencia) + STRZERO(DAY(DATE()),2) + STRZERO(MONTH(DATE()),2) + ".REM"
ElseIf nTipo = 5 // Autonomo
   cNomArq := "\RH\AU" + cFilAnt + cBanco + AllTrim(cAgencia) + STRZERO(DAY(DATE()),2) + STRZERO(MONTH(DATE()),2) + ".REM"
ElseIf nTipo = 6 // VEX - Valores EXtras
   cNomArq := "\RH\VX" + cFilAnt + cBanco + AllTrim(cAgencia) + STRZERO(DAY(DATE()),2) + STRZERO(MONTH(DATE()),2) + ".REM"
ElseIf nTipo = 7  // Ferias
   cNomArq := "\RH\FR" + cFilAnt + cBanco + AllTrim(cAgencia) + STRZERO(DAY(DATE()),2) + STRZERO(MONTH(DATE()),2) + ".REM"
ElseIf nTipo = 8  // Recisao
   cNomArq := "\RH\RC" + cFilAnt + cBanco + AllTrim(cAgencia) + STRZERO(DAY(DATE()),2) + STRZERO(MONTH(DATE()),2) + ".REM"
Endif   
		
If !( MsgYesNo("Confirma geracao do arquivo?") )
    Msgstop(" Rotina cancelada.")
	Return
EndIf
	
GeraCNAB()

Return
                        
//--------------------------------//
// Funcao que gera TXT            //
//--------------------------------//
Static FuncTion GeraCNAB()

nArq := FCreate(cNomArq)

DbSelectARea("SA6")
DbSetOrder(1)  // 
If dbSeek(xFilial("SA6")+cBanco+cAgencia+cCtaCor)
   cNomeBco := SUBS( SA6->A6_NOME,1,30) 
Else
   Msgstop("Banco "+cBanco+"/"+cAgencia+"/"+cCtaCor+" não encontrado.")
   Return
EndIf

If cBanco == "001"
    If len(alltrim(cAgencia))==4
        cAgencia := "0"+alltrim(cAgencia)
    ElseIf len(alltrim(cAgencia))==3
        cAgencia := "00"+alltrim(cAgencia)
    ElseIf len(alltrim(cAgencia))==2  
        cAgencia := "000"+alltrim(cAgencia) 
    EndIf 
    cDgVAg := SA6->A6_DVAGE // Iif(!Empty(SA6->A6_DVAGE),SA6->A6_DVAGE,"0") 
    If len(alltrim(cCtaCor))==11
        cCtaCor := "0"+alltrim(cCtaCor)
    ElseIf len(alltrim(cCtaCor))==10
        cCtaCor := "00"+alltrim(cCtaCor)
    ElseIf len(alltrim(cCtaCor))==9 
        cCtaCor := "000"+alltrim(cCtaCor)
    ElseIf len(alltrim(cCtaCor))==8 
        cCtaCor := "0000"+alltrim(cCtaCor)
    ElseIf len(alltrim(cCtaCor))==7 
        cCtaCor := "00000"+alltrim(cCtaCor) 
    ElseIf len(alltrim(cCtaCor))==6 
        cCtaCor := "000000"+alltrim(cCtaCor)  
    ElseIf len(alltrim(cCtaCor))==5 
        cCtaCor := "0000000"+alltrim(cCtaCor)  
     ElseIf len(alltrim(cCtaCor))==4 
        cCtaCor := "00000000"+alltrim(cCtaCor)            
    EndIf
    cDgVCta := SA6->A6_DVCTA //Iif(!Empty(SA6->A6_DVCTA),SA6->A6_DVCTA,"0")  
ElseIf cBanco == "341" 
    If len(alltrim(cAgencia))==4
        cAgencia := "0"+alltrim(cAgencia)
    ElseIf len(alltrim(cAgencia))==3
        cAgencia := "00"+alltrim(cAgencia)
    ElseIf len(alltrim(cAgencia))==2  
        cAgencia := "000"+alltrim(cAgencia) 
    EndIf
    cDgVAg := " " //Iif(!Empty(SA6->A6_DVAGE),SA6->A6_DVAGE,"0")
    cCtaCor := Str(Val(cCtaCor),10)
    If len(alltrim(cCtaCor))==11
        cCtaCor := "0"+alltrim(cCtaCor)
    ElseIf len(alltrim(cCtaCor))==10
        cCtaCor := "00"+alltrim(cCtaCor)
    ElseIf len(alltrim(cCtaCor))==9 
        cCtaCor := "000"+alltrim(cCtaCor)
    ElseIf len(alltrim(cCtaCor))==8 
        cCtaCor := "0000"+alltrim(cCtaCor)
    ElseIf len(alltrim(cCtaCor))==7 
        cCtaCor := "00000"+alltrim(cCtaCor) 
    ElseIf len(alltrim(cCtaCor))==6 
        cCtaCor := "000000"+alltrim(cCtaCor)  
    ElseIf len(alltrim(cCtaCor))==5 
        cCtaCor := "0000000"+alltrim(cCtaCor)  
    ElseIf len(alltrim(cCtaCor))==4 
        cCtaCor := "00000000"+alltrim(cCtaCor)            
    EndIf
    cDgVCta := SA6->A6_DVCTA // Iif(!Empty(SA6->A6_DVCTA),SA6->A6_DVCTA,"0") 
EndIf 

DbSelectARea("SRA")
DbSetOrder(1)

DbSelectARea("SRC")
DbSetOrder(1)
nTot := RecCount()

DbSelectARea("SRR")
DbSetOrder(1)

Processa( {|| GeraArq() } , "Gerando o Arquivo .." , "Aguarde....." )

Return

Static Function GeraArq()

  cDataGrv := STRZERO(DAY(DATE()),2)+STRZERO(MONTH(DATE()),2)+STR(YEAR(DATE()),4)        // DATA DE GRAVACAO
  cDataCrd := STRZERO(DAY(mv_par01),2)+STRZERO(MONTH(mv_par01),2)+STR(YEAR(mv_par01),4)     // DATA DO CREDITO
  cDtTime  := SUBSTR(TIME(), 1, 2)+SUBSTR(TIME(), 4, 2)+SUBSTR(TIME(), 7, 2)
   
  cParHdr  := "'MV_"+cBanco+"SEQ'"
  cSeqHdrDt:= Substr(GETMV(&cParHdr),1,8)
  cSeqHdrSq:= Substr(GETMV(&cParHdr),9,6) 
  
  If cSeqHdrDt <> cDataGrv 
     cSeqHdr  := "000001"
     cHdrDtSq := cDataGrv+cSeqHdr 
  Else
     cSeqHdr  := StrZero(Val(cSeqHdrSq)+1,6)
     cHdrDtSq := cDataGrv+cSeqHdr
  EndIf 
  
  dDatFol   := mv_par02 
  nSeqLote  := 0 
  nQtdLotes := 2
  nSequen   := 1
  nTotal    := 0   
         
  // GRAVAR NOVA SEQUENCIA NO PARAMETRO
  PutMV(&cParHdr,cHdrDtSq)
  
  ProcRegua( nTot )
         
  // Header do Arquivo - Registro Tipo 0
   If cBanco == "001" 
    //cCodConv := Alltrim(cCodConv)
    //        03     07    08     17    18           32              35      41     45     50        52   
    cReg := cBanco+"0000"+"0"+SPACE(9)+"2"+SUBST(SM0->M0_CGC,1,14)+"000"+cCodConv+"0126"+SPACE(5)+SPACE(2)
    //               57      58     70     71    72  102      132      142     143    151     157     163
    cReg := cReg+cAgencia+cDgVAg+cCtaCor+cDgVCta+"0"+cRazSoc+cNomeBco+SPACE(10)+"1"+cDataGrv+cDtTime+cSeqHdr
   //             166     171     191      211         240
    cReg := cReg+"103"+"00000"+SPACE(20)+SPACE(20)+SPACE(29)+CHR(13)+CHR(10)   
  ElseIf cBanco == "341"

    cReg := cBanco+"0000"+"0"+SPACE(6)+"081"+"2"+Iif(cFilAnt=="0302","08798468000185",SUBST(SM0->M0_CGC,1,14))+SPACE(20)+cAgencia+SPACE(1)
    cReg := cReg+cCtaCor+" "+cDgVCta+cRazSoc+cNomeBco+SPACE(10)+"1"+cDataGrv+cDtTime+"000000000"+"00000"
    cReg := cReg+SPACE(69)+CHR(13)+CHR(10)
  EndIf

  FWrite(nArq , cReg)
  nSequen := nSequen + 1   
                           
  // Header de Lote - Registro Tipo 1
  If cBanco == "001"
    //        03     07    08  09  11   13    16   17       18               32          35    41        45      50     52
    cReg := cBanco+"0001"+"1"+"C"+"30"+"01"+"046"+SPACE(1)+"2"+SUBST(SM0->M0_CGC,1,14)+"000"+cCodConv+"0126"+SPACE(5)+SPACE(2)
    //                 57      58       70    71    72   102      142      172     177     192       212     220     222   224
    cReg := cReg  +cAgencia+cDgVAg+cCtaCor+cDgVCta+"0"+cRazSoc+SPACE(40)+cEndEmp+"00000"+SPACE(15)+cMunEmp+cCEPEmp+cEstEmp+"01"
    //               230         240
    cReg := cReg  +SPACE(6)+SPACE(10)+CHR(13)+CHR(10)      
ElseIf cBanco == "341"
    cReg := cBanco+"0001"+"1"+"C"+"30"+"01"+"040"+SPACE(1)+"2"+Iif(cFilAnt=="0302","08798468000185",SUBST(SM0->M0_CGC,1,14))+"1707"+SPACE(16)+cAgencia+cDgVAg
    cReg := cReg+cCtaCor+" "+cDgVCta+cRazSoc+"01"+SPACE(28)+SPACE(10)+cEndEmp+"00000"+SPACE(15)+cMunEmp+cCEPEmp+cEstEmp
    cReg := cReg+SPACE(8)+SPACE(10)+CHR(13)+CHR(10)  
  EndIf

  FWrite(nArq , cReg)
  nSequen := nSequen + 1
  
  // Folha, adiantamento, 1a e 2a parc decimo, autonomo
  If nTipo <= 6
     LeSRC()
  Endif
  
  // Ferias ou rescisao
  If nTipo >= 7
     LeSRR()
  Endif  
  
  // Monta Registro Trailer do Lote - Registro Tipo 5
  If cBanco == "001"
     cReg := cBanco+"0001"+"5"+SPACE(9)+STRZERO(nSeqLote+nQtdLotes,6)+STRZERO(nTotal*100,18)+"000000000000000000"+"000000"+SPACE(165)+SPACE(10)+CHR(13)+CHR(10)
  ElseIf cBanco == "341" 
     cReg := cBanco+"0001"+"5"+SPACE(9)+STRZERO(nSeqLote+nQtdLotes,6)+STRZERO(nTotal*100,18)+"000000000000000000"+SPACE(171)+SPACE(10)+CHR(13)+CHR(10)  
  EndIf

  FWrite(nArq , cReg)
  nSequen := nSequen + 1
    
  // Monta Registro Trailer do Arquivo - Registro Tipo 9
  If cBanco == "001"
     cReg := cBanco+"9999"+"9"+SPACE(9)+"000001"+STRZERO(nSequen,6)+"000000"+SPACE(205)+CHR(13)+CHR(10)
  ElseIf cBanco == "341"   
     cReg := cBanco+"9999"+"9"+SPACE(9)+"000001"+STRZERO(nSequen,6)+SPACE(211)+CHR(13)+CHR(10)
  EndIf   
  FWrite(nArq , cReg)

  // Fecha o Arquivo
  FClose( nArq )

  MsgBox( " Arquivo de envio bancario criado ...","Informacao...","INFO") 
  
  If CpyS2T( cNomArq, "C:\ARQ_BCO_RH", .F. )
     Conout( 'Arquivo copiado para a sua máquina com Sucesso!' )
  Else
     Conout( 'Não foi possível copiar o arquivo para a sua máquina, verifique com o administrador.' )
  Endif 
  
Return


//------------------------------//
// Cria perguntas               //
//------------------------------//
Static Function AjustaSX1(cPerg)
DbSelectArea("SX1")
DbSetOrder(1)
If !DbSeek(cPerg + "01" )
   RecLock("SX1",.T.)
   SX1->X1_GRUPO  := cPerg
   SX1->X1_ORDEM  := "01"
   SX1->X1_PERGUNT:= "Data Crédito na C/C ?"
   SX1->X1_VARIAVL:= "mv_ch1"
   SX1->X1_TIPO   := "D"
   SX1->X1_TAMANHO:= 8
   SX1->X1_VAR01  := "mv_par01"
   SX1->X1_GSC    := "G"       
   SX1->X1_VALID:= "naovazio()"
   MsUnlock()
Endif

If !DbSeek(cPerg + "02" )
   RecLock("SX1",.T.)
   SX1->X1_GRUPO  := cPerg
   SX1->X1_ORDEM  := "02"
   SX1->X1_PERGUNT:= "Data Pagto da Folha ?"
   SX1->X1_VARIAVL:= "mv_ch2"
   SX1->X1_TIPO   := "D"
   SX1->X1_TAMANHO:= 8
   SX1->X1_VAR01  := "mv_par02"
   SX1->X1_GSC    := "G"    
   SX1->X1_VALID := "naovazio()"
   MsUnlock()
EndIf
        
If !DbSeek(cPerg + "03" )
   RecLock("SX1",.T.)
   SX1->X1_GRUPO  := cPerg
   SX1->X1_ORDEM  := "03"
   SX1->X1_PERGUNT:= "Matricula de ?"
   SX1->X1_VARIAVL:= "mv_ch3"
   SX1->X1_TIPO   := "C"
   SX1->X1_TAMANHO:= 6
   SX1->X1_VAR01  := "mv_par03"
   SX1->X1_GSC    := "G"
   SX1->X1_F3     := "SRA"
   MsUnlock()
EndIf
        
If !DbSeek(cPerg + "04" )
   RecLock("SX1",.T.)
   SX1->X1_GRUPO  := cPerg
   SX1->X1_ORDEM  := "04"
   SX1->X1_PERGUNT:= "Matricula até ?"
   SX1->X1_VARIAVL:= "mv_ch4"
   SX1->X1_TIPO   := "C"
   SX1->X1_TAMANHO:= 6
   SX1->X1_VAR01  := "mv_par04"
   SX1->X1_GSC    := "G"
   SX1->X1_F3     := "SRA"
   MsUnlock()
EndIf 

If !DbSeek(cPerg + "05" )
   RecLock("SX1",.T.)
   SX1->X1_GRUPO  := cPerg
   SX1->X1_ORDEM  := "05"
   SX1->X1_PERGUNT:= "Banco ?"
   SX1->X1_VARIAVL:= "mv_ch5"
   SX1->X1_TIPO   := "C"
   SX1->X1_TAMANHO:= 3
   SX1->X1_VAR01  := "mv_par05"
   SX1->X1_GSC    := "G"   
   SX1->X1_VALID  := "naovazio()"
   SX1->X1_F3     := "SA6"
   MsUnlock()
EndIf    

If !DbSeek(cPerg + "06" )
   RecLock("SX1",.T.)
   SX1->X1_GRUPO  := cPerg
   SX1->X1_ORDEM  := "06"
   SX1->X1_PERGUNT:= "Agência ?"
   SX1->X1_VARIAVL:= "mv_ch6"
   SX1->X1_TIPO   := "C"
   SX1->X1_TAMANHO:= 5
   SX1->X1_VAR01  := "mv_par06"
   SX1->X1_GSC    := "G"
   SX1->X1_VALID:= "naovazio()"
   SX1->X1_F3     := ""
   MsUnlock()
EndIf
        
If !DbSeek(cPerg + "07" )
   RecLock("SX1",.T.)
   SX1->X1_GRUPO  := cPerg
   SX1->X1_ORDEM  := "07"
   SX1->X1_PERGUNT:= "Conta Corrente ?"
   SX1->X1_VARIAVL:= "mv_ch7"
   SX1->X1_TIPO   := "C"
   SX1->X1_TAMANHO:= 10
   SX1->X1_VAR01  := "mv_par07"
   SX1->X1_GSC    := "G" 
   SX1->X1_VALID:= "naovazio()"
   SX1->X1_F3     := ""
   MsUnlock()
EndIf      

If !DbSeek(cPerg + "08" )
   RecLock("SX1",.T.)
   SX1->X1_GRUPO  := cPerg
   SX1->X1_ORDEM  := "08"
   SX1->X1_PERGUNT:= "Convênio ?"
   SX1->X1_VARIAVL:= "mv_ch8"
   SX1->X1_TIPO   := "C"
   SX1->X1_TAMANHO:= 6
   SX1->X1_VAR01  := "mv_par08"
   SX1->X1_GSC    := "G"
   SX1->X1_VALID  := ""
   SX1->X1_F3     := ""
   MsUnlock()
EndIf

Return

//-----------------------------------------------------//
// Leitura da SRC                                      //
// Folha, adiantamento, 1a e 2a parc.decimo, autonomo  //
//-----------------------------------------------------//
Static Function LeSRC()
ccVerba := ""
If nTipo = 1
   ccVerba = "799" // 'Folha Mensal'
Endif
If nTipo = 2
   ccVerba = "063" // 'Adiant.Quinzenal'
Endif
If nTipo = 3 // '1a Parc.Decimo'
   ccVerba = "062"
Endif  
If nTipo = 4 // '2a Parc.Decimo'
   ccVerba = "798"
Endif 
If nTipo = 5 // 'Autonomo'
   ccVerba = "870"
Endif   
If nTipo = 6 // 'VEX'
   ccVerba = "984"
Endif   

DbSelectArea("SRC")
Dbsetorder(1)
nTot := RecCount()
DbSeek( cFilAnt + cMatIni,.T. )     
Do while .not. eof()
	If SRC->RC_FILIAL <> cFilAnt .or. SRC->RC_MAT > cMatFim
		Dbskip()
		Loop
	Endif      
   nRecSRC := RecNo()             
	If SRC->RC_PD = ccVerba .AND. Dtos(SRC->RC_DATA) = Dtos(dDatFol)
	
		DbSelectArea("SRA")
		DbSeek( xFilial("SRA") + SRC->RC_MAT )
		If Found() .and. left(SRA->RA_BCDEPSA,3) == cBanco  

		   DbSelectArea("ZA6")
         DbSetOrder(1)  // FILIAL + RA_BCDEPSA
		   If !DbSeek(xFilial("ZA6") + SRA->RA_BCDEPSA + SRA->RA_CTADEPF)
            Msgstop("Dados Bancários do funcionário "+SRA->RA_MAT+" - "+SRA->RA_NOME+" não encontrado ou incorretos.")
            
            DbSelectArea("SRC")
            DbGoTo(nRecSRC)
            Dbskip()
		      Loop
         EndIf
         nSeqLote  := nSeqLote + 1
         cCodAgFun := ZA6->ZA6_AGENCI //Substr(AllTrim(SRA->RA_BCDEPSA),4)
         If len(alltrim(cCodAgFun))==4
            cCodAgFun := "0"+alltrim(cCodAgFun)
         ElseIf len(alltrim(cCodAgFun))==3
            cCodAgFun := "00"+alltrim(cCodAgFun)
         ElseIf len(alltrim(cCodAgFun))==2  
           cCodAgFun := "000"+alltrim(cCodAgFun) 
         EndIf 
         cDigAgFun := ZA6->ZA6_DVAGE //Right(Substr(AllTrim(SRA->RA_BCDEPSA),4),1)
         cCtaCorFun:= StrZero(Val(AllTrim(ZA6->ZA6_NUMCON)),12)
         cDgtCtaFun:= Iif(cBanco == "001",ZA6->ZA6_DVCTA," "+ZA6->ZA6_DVCTA) //SubStr(cCtaCorFun,Len(cCtaCorFun),1)
         If cBanco == "001"
            // Registro Detalhe - Segmento A
            //          03     07  08                     13   14  15  17    20                     23          28
            cReg := cBanco+"0001"+"3"+STRZERO( nSeqLote , 5 )+"A"+"0"+"00"+"000"+SubStr(SRA->RA_BCDEPSA,1,3)+cCodAgFun
            //               29       41          42         43                  73             
            cReg := cReg+cDigAgFun+cCtaCorFun+cDgtCtaFun+Space(1)+SubStr(SRA->RA_NOME,1,30)+SRA->RA_CIC+SPACE(9)+cDataCrd+"BRL" 
            cReg := cReg+Replicate("0",15)+STRZERO( SRC->RC_VALOR * 100 , 15 )+Space(20)+Replicate("0",8)+Replicate("0",15)+Space(40)+"01"
            cReg := cReg+Space(5)+Space(2)+Space(3)+"0"+Space(10)+CHR(13)+CHR(10)
            FWrite(nArq , cReg)
            nSequen := nSequen + 1

            // Registro Detalhe - Segmento B
            nSeqLote  := nSeqLote + 1
            cReg := cBanco+"0001"+"3"+STRZERO( nSeqLote , 5 )+"B"+SPACE(3)+"1"+"000"+SRA->RA_CIC+SPACE(30)+"00000"+SPACE(15)+SPACE(15)
            cReg := cReg+SPACE(20)+"00000"+SPACE(3)+Space(2)+"00000000"+Replicate("0",15)+Replicate("0",15)+Replicate("0",15)+Replicate("0",15)
            cReg := cReg+Replicate("0",15)+SPACE(15)+"0"+"000000"+Space(8)+CHR(13)+CHR(10)
            FWrite(nArq , cReg)
            nSequen := nSequen + 1
         ElseIf cBanco == "341" 
            // Registro Detalhe - Segmento A
            cReg := cBanco+"0001"+"3"+STRZERO( nSeqLote , 5 )+"A"+"000"+"000"+SubStr(SRA->RA_BCDEPSA,1,3)+cCodAgFun+cDigAgFun
            cReg := cReg+cCtaCorFun+cDgtCtaFun+SubStr(SRA->RA_NOME,1,30)+SRA->RA_CIC+SPACE(9)+cDataCrd+"REA" 
            cReg := cReg+Replicate("0",15)+STRZERO( SRC->RC_VALOR * 100 , 15 )+Space(15)+Space(5)+Replicate("0",8)+Replicate("0",15)
            cReg := cReg+Replicate("0",14)+Space(6)+Replicate("0",6)+Replicate("0",14)+"0"+Space(11)+"0"+Space(10)+CHR(13)+CHR(10)  
            FWrite(nArq , cReg)
            nSequen  := nSequen + 1
         EndIf

			//FWrite(nArq , cReg)
			//nSequen  := nSequen + 1
			nTotal   := nTotal + SRC->RC_VALOR  
		Endif
		
		DbSelectArea("SRC")
      DbGoTo(nRecSRC)
	Endif 
		
	DbSkip() 
	IncProc()
Enddo 

Return

//---------------------------------------//
// Leitura da SRR                        //
// Ferias ou rescisao                    //
//---------------------------------------//
Static Function LeSRR()
ccVerba := ""
If nTipo = 7   // 'Ferias'
   ccVerba = "495"
Endif
If nTipo = 8 // 'Rescisao'
   ccVerba = "496"
Endif                               

DbSelectArea("SRR")
Dbsetorder(1)
nTot := RecCount()
DbSeek( cFilAnt + cMatIni,.T. )     
Do while .not. eof()
	If SRR->RR_FILIAL <> cFilAnt .or. SRR->RR_MAT > cMatFim
		Dbskip()
		Loop
	Endif 
   nRecSRR := RecNo()                   
	If SRR->RR_PD = ccVerba .AND. Dtos(SRR->RR_DATAPAG) = Dtos(dDatFol)
        
      DbSelectArea("SRA")
		DbSeek( xFilial("SRA") + SRR->RR_MAT )
		If Found() .and. left(SRA->RA_BCDEPSA,3) == cBanco 
		
         DbSelectArea("ZA6")
         DbSetOrder(1)  // FILIAL + RA_BCDEPSA
		   If !DbSeek(xFilial("ZA6") + SRA->RA_BCDEPSA + SRA->RA_CTADEPF)
            Msgstop("Dados Bancários do funcionário "+SRA->RA_MAT+" - "+SRA->RA_NOME+" não encontrado ou incorretos.")
            
            DbSelectArea("SRR")
            DbGoTo(nRecSRR)
            Dbskip()
		      Loop
         EndIf
      	nSeqLote  := nSeqLote + 1
         cCodAgFun := ZA6->ZA6_AGENCI //Substr(AllTrim(SRA->RA_BCDEPSA),4)
         If len(alltrim(cCodAgFun))==4
            cCodAgFun := "0"+alltrim(cCodAgFun)
         ElseIf len(alltrim(cCodAgFun))==3
            cCodAgFun := "00"+alltrim(cCodAgFun)
         ElseIf len(alltrim(cCodAgFun))==2  
           cCodAgFun := "000"+alltrim(cCodAgFun) 
         EndIf 
         cDigAgFun := ZA6->ZA6_DVAGE //Right(Substr(AllTrim(SRA->RA_BCDEPSA),4),1)
         cCtaCorFun:= StrZero(Val(AllTrim(ZA6->ZA6_NUMCON)),12)
         cDgtCtaFun:= Iif(cBanco == "001",ZA6->ZA6_DVCTA," "+ZA6->ZA6_DVCTA)
         If cBanco == "001"
            // Registro Detalhe - Segmento A 
               cReg := cBanco+"0001"+"3"+STRZERO( nSeqLote , 5 )+"A"+"0"+"00"+"000"+SubStr(SRA->RA_BCDEPSA,1,3)+cCodAgFun
               cReg := cReg+cDigAgFun+cCtaCorFun+cDgtCtaFun+Space(1)+SubStr(SRA->RA_NOME,1,30)+SRA->RA_CIC+SPACE(9)+cDataCrd+"BRL" 
               cReg := cReg+Replicate("0",15)+STRZERO( SRR->RR_VALOR * 100 , 15 )+Space(20)+Replicate("0",8)+Replicate("0",15)+Space(40)+"01"
               cReg := cReg+Space(5)+Space(2)+Space(3)+"0"+Space(10)+CHR(13)+CHR(10)
               FWrite(nArq , cReg)
               nSequen := nSequen + 1

               // Registro Detalhe - Segmento B
               nSeqLote  := nSeqLote + 1
               cReg := cBanco+"0001"+"3"+STRZERO( nSeqLote , 5 )+"B"+SPACE(3)+"1"+"000"+SRA->RA_CIC+SPACE(30)+"00000"+SPACE(15)+SPACE(15)
               cReg := cReg+SPACE(20)+"00000"+SPACE(3)+Space(2)+"00000000"+Replicate("0",15)+Replicate("0",15)+Replicate("0",15)+Replicate("0",15)
               cReg := cReg+Replicate("0",15)+SPACE(15)+"0"+"000000"+Space(8)+CHR(13)+CHR(10)
               FWrite(nArq , cReg)
               nSequen := nSequen + 1
               
         ElseIf cBanco == "341" 

               // Registro Detalhe - Segmento A
               cReg := cBanco+"0001"+"3"+STRZERO( nSeqLote , 5 )+"A"+"000"+"000"+SubStr(SRA->RA_BCDEPSA,1,3)+cCodAgFun+cDigAgFun
               cReg := cReg+cCtaCorFun+cDgtCtaFun+SubStr(SRA->RA_NOME,1,30)+SRA->RA_CIC+SPACE(9)+cDataCrd+"REA" 
               cReg := cReg+Replicate("0",15)+STRZERO( SRR->RR_VALOR  * 100 , 15 )+Space(15)+Space(5)+Replicate("0",8)+Replicate("0",15)
               cReg := cReg+Replicate("0",14)+Space(6)+Replicate("0",6)+Replicate("0",14)+"0"+Space(11)+"0"+Space(10)+CHR(13)+CHR(10)  
               FWrite(nArq , cReg)
               nSequen  := nSequen + 1  
         EndIf

         //FWrite(nArq , cReg)
         //nSequen := nSequen + 1
			nTotal  := nTotal + SRR->RR_VALOR
		Endif
		
		DbSelectArea("SRR")
      DbGoTo(nRecSRR)
	Endif 
	
	DbSkip()
	IncProc()
Enddo

Return
