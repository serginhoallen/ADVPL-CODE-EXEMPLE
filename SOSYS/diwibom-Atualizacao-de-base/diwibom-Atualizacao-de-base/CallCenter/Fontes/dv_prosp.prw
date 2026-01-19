#INCLUDE "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDV_PROSP  บAutor  ณMicrosiga           บ Data ณ  07/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function dv_prosp()

//Processamento. RPTSTATUS monta janela com a regua de processamento

cPerg   :=Padr("DVPROS",Len(SX1->X1_GRUPO))
_ValidPerg()
pergunte(cPerg,.F.)

mv_par01 := SUS->US_COD
mv_par02 := SUS->US_COD

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis utilizadas para parametros        ณ
//ณ mv_par01      // Prospect de                ณ
//ณ mv_par02      // Prospect ate               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

//Define Variaveis
cString := "SUS"
titulo  := "Dados Cadastrais Prospect"
cDesc1  := ""
cDesc2  := ""
cDesc3  := ""
tamanho := "P"
aReturn := {"Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
cNomePrg:= "DV_PROSP" 
wnrel   := "DV_PROSP"
nomeprog:= wnrel
cTitulo := "Dados Cadastrais Prospect"
nTipo   := 0
_nSalto := 0

//Envia controle para a funcao SETPRINT
wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey==27
   Return
Endif

SetDefault(aReturn,cString)

If nLastKey==27
   Return
Endif

RptStatus( { ||RptDetail() } )

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDV_PROSP  บAutor  ณMicrosiga           บ Data ณ  07/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RptDetail()

//Inicializa  regua de impressao
SetRegua(LastRec())

//Inicializa os codigos de caracter Comprimido/Normal da impressora
nTipo := IIF(aReturn[4]==1,15,18)
li    := 80
m_pag := 1
nX    := 0
_sTemp:= ""
nCol  := 0
_cAt  := ";"

//Cria o cabecalho
cabec1 := "                   DADOS CADASTRAIS DO PROSPECT " + "N." + SUS->US_COD
cabec2 := ""  
*****                1         2         3         4         5         6         7         8         9         0         1         2         3  
*****      0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012

SetRegua(RecCount())

dbselectarea("SUS")
dbsetorder(1)
dbseek(xFilial("SUS")+mv_par01,.t.)     	
do while ! eof() .and. SUS->US_FILIAL+SUS->US_COD <= xFilial("SUS")+mv_par02 

   IncRegua()
	
   //Verifica o cancelamento pelo usuario
   If lAbortPrint
      @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif
	
   //Impressao do cabecalho do relatorio
   If li >= 58   
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
   Endif
	                                       
   @ li, 000 PSAY "----------------------------- [ DADOS CADASTRAIS ]-------------------------------"          
   li:=li+2
   @ li, 000 PSAY "NOME    : " + sus -> us_nome 
   @ li, 060 PSAY "COD.: " + sus -> us_cod
   li:=li+1
   
   @ li, 000 PSAY "FANTASIA: " + sus -> us_nreduz
   li:=li+1
   
   @ li, 000 PSAY "DISTRIB.: " + sus-> us_canal + " - "+posicione("SX5",1,xFilial("SUS")+"Z5"+sus->us_canal,"X5_DESCRI")
   li:=li+1

   @ li, 000 PSAY "ENDERECO: " + sus -> us_end
   @ li, 060 PSAY "CEP.: " + sus -> us_cep
   li:=li+1

   @ li, 000 PSAY "BAIRRO..: " + left(sus->us_bairro,25)
   @ li, 035 PSAY "CIDADE: " + alltrim(sus->us_mun) + space(01) + sus->us_est
   li:=li+1
   
   _aMemo := U__QuebraTXT(alltrim(msmm(sus->us_kcdptrf,,,,3)),58)
   
   If len(_aMemo) > 0
     For _nI:=1 To Len(_aMemo)
      If _nI == 1
         @ li, 000 PSAY "PONTO DE REFERENCIA: "+ALLTRIM(_aMemo[_nI])
      Else
         @ li, 000 PSAY ALLTRIM(_aMemo[_nI])
      EndIf
      li:=li+1
     Next _nI
   EndIf
   li:=li+1
   
   @ li, 000 PSAY "CNPJ  : " + sus->us_cgc
   @ li, 035 PSAY "INSCR.: " + alltrim(sus->us_inscr)
   @ li, 060 PSAY "ROTA  : " + sus->us_vend
   li:=li+1

   @ li, 000 PSAY "CONTATO : " +alltrim(sus->us_contato)
   @ li, 035 PSAY "TEL.: " + sus->us_tel 
   @ li, 060 PSAY "CEl.: " + sus->us_celular
   li:=li+1

   @ li, 000 PSAY "COND: " +fBuscaCpo("SE4",1,xFilial("SE4")+SUS->US_COND,"E4_DESCRI")
   li:=li+1

   @ li, 000 PSAY "----------------------------- [ DADOS DOS SOCIOS ]-------------------------------"          
   li:=li+1
   @ li, 000 PSAY "SOCIO ..: " + sus->us_socio1
   @ li, 060 PSAY "CPF.: " + sus->us_cpf1
   li:=li+1
   @ li, 000 PSAY "SOCIO ..: " + sus->us_socio2
   @ li, 060 PSAY "CPF.: " + sus->us_cpf2
   li:=li+2

   @ li, 000 PSAY "-------------------------- [ OUTROS FORNECEDORES ] ------------------------------"          
   If !Empty(SUS->US_OUTRFOR)
      
      li:=li+1
      _sTemp := ALLTRIM(SUS->US_OUTRFOR)
      nCol := 0
      
      If AT(_cAt, _sTemp) == 0
         _cAt := ','
      EndIf
      
      If SUBSTR(ALLTRIM(_sTemp), len(ALLTRIM(_sTemp))+1) == ""
        _sTemp := ALLTRIM(_sTemp) + _cAt
      EndIf
      
      Do While Len(_sTemp) > 1
      	@ li, nCol PSAY SUBSTR(_sTemp, 1, AT(_cAt, _sTemp) - 1) + " ( X ) "
      	nCol := nCol + ( LEN(SUBSTR(_sTemp, 1, AT(_cAt, _sTemp) - 1) + " ( X ) ") + 2 )
      	_sTemp := SUBSTR(_sTemp, LEN(SUBSTR(_sTemp, 1, AT(_cAt, _sTemp)+1 ) ) )
      	
      	If nCol >= 67
      		li:=li+1
      		nCol := 0
      	EndIf
      EndDo

   EndIf
   li:=li+2
   
   @ li, 000 PSAY "------------------------- [ FREQUENCIA ATENDIMENTO ] ----------------------------"
   li:=li+1
   If sus->us_frequen == '1'
      @ li, 000 PSAY "                           (  X  ) SEMANAL     "
   ElseIf sus->us_frequen == '2'
      @ li, 000 PSAY "                           (  X  ) BI-SEMANAL  "
   ElseIf sus->us_frequen == '3'                                     
      @ li, 000 PSAY "                           (  X  ) QUINZENAL 0 "
   Else
      @ li, 000 PSAY "                           (  X  ) QUINZENAL 1 "
   EndIf
   li:=li+2
   
   /*
   @ li, 000 PSAY "------------------------------[ TIPO CLIENTE ]-----------------------------------"          
   li:=li+1
   @ li, 000 PSAY "(   ) ABERTURA DE PONTO VIRGEM  "
   li:=li+1
   @ li, 000 PSAY "(   ) CONQUISTA CLIENTE EXCLUSIVO DA CONCORREN       (   ) NESTLE    (   ) OUTROS"
   li:=li+1
   @ li, 000 PSAY "(   ) CONQUISTA CLIENTE COM DIVISAO                  (   ) NESTLE    (   ) OUTROS"
   li:=li+1
   @ li, 000 PSAY "(   ) OBTENCAO DE EXCLUSIVIDADE                      (   ) NESTLE    (   ) OUTROS"
   li:=li+1
   @ li, 000 PSAY "(   ) OUTROS____________________________________     (   ) NESTLE    (   ) OUTROS"
   li:=li+2
   
   @ li, 000 PSAY "-----------------------[ DOCUMENTOS ENTREGUES COPIA ]----------------------------"          
   li:=li+1
   @ li, 000 PSAY "(   ) CNPJ             (   ) CONTRATO SOCIAL         (   ) DECLAR DE FIRMA INDIV."
   li:=li+1
   @ li, 000 PSAY "(   ) CPF SOCIOS       (   ) RG SOCIOS               (   ) COMPROV RESID SOCIOS  "
   li:=li+1                                                                        
   @ li, 000 PSAY "(   ) ESTATUTO/ATA     (   ) OUTROS _________________                                        
   li:=li+2
   */
   
   @ li, 000 Psay "Observa็๕es: "
   
   If !Empty(SUS->US_OBSERV)
      @ li, 014 Psay ALLTRIM(SUS->US_OBSERV)
      li:=li+2
   Else
      @ li, 014 Psay "____________________________________________________________________" 
      li:=li+2
   EndIf
   
   @ li, 000 Psay "_________________________________________________________________________________"
   li:=li+3
   
   @ li, 000 Psay "Condi็๕es de Pagamento: _________________________________________________________"
   li:= li+2

   @ li, 000 Psay " __________________ "
   li:=li+2
   @ li, 000 Psay "  CRED. E COBRANCA  "
   li:=li+2
   
   @ li, 000 Psay "PREZADO VENDEDOR - FAVOR ASSINALAR A(S) OPวรO(ีES) CORRESPONDENTE(S) AO CLIENTE:"
   li:=li+1
   @ li, 000 Psay IIF(SUS->US_LOGNCOM=='1'," ( X )", " (  )")+" LOGอSTICA NรO COMPATอVEL"
   @ li, 033 Psay IIF(SUS->US_SEGINAD=='1'," ( X )", " (  )")+" SEGMENTO INADEQUADO"
   li :=li+1
   @ li, 000 Psay IIF(SUS->US_NACEPDM=='1'," ( X )", " (  )")+" NรO ACEITOU PEDIDO MอNIMO"
   @ li, 033 Psay IIF(SUS->US_PRICOM =='1'," ( X )", " (  )")+" NรO ACEITOU VALOR DA 1ช COMPRA MUITO ALTO"
   li :=li+1
   @ li, 000 Psay IIF(SUS->US_DOCUMEN=='1'," ( X )", " (  )")+" AGUARDANDO DOCUMENTAวรO"
   @ li, 033 Psay IIF(SUS->US_EFETIVE=='1'," ( X )", " (  )")+" EFETIVAR COMO CLIENTE"
   li :=li+1
   @ li, 000 Psay IIF(SUS->US_DOCUMEN=='1'," ( X )", " (  )")+" BAIXO POTENCIAL"
   @ li, 033 Psay IIF(SUS->US_EFETIVE=='1'," ( X )", " (  )")+" RESTRICAO CADSTRAL"
   li :=li+1
   @ li, 000 Psay IIF(SUS->US_CONDPGT=='1'," ( X )", " (  )")+" NรO CONCORDOU COM AS CONDIวีES DE PAGAMENTO PROPOSTAS"
   li :=li+3
   
   @ li, 000 Psay " ________________      _______________     _________________ "
   li:=li+2
   @ li, 000 Psay "   COORDENADOR            GERENCIA              VENDEDOR     "
   li:=li+4
   
   @ li, 000 PSAY "------------------------------[ OBRIGATORIO ]------------------------------------"          
   li:=li+2
   
   @ li, 000 Psay "DATA DA VISITA ______/______/______ "
   @ li, 039 Psay "DATA LIMITE PARA VISITA: "+DTOC(DATAVALIDA(SUS->US_DTLIMPR))
   li:=li+2
   @ li, 000 Psay "NOME DO CONTATO: ___________________________________ "
   @ li, 054 Psay "ASSINATURA ________________________ "
   li:=li+2
   
   li:=80

   DbSelectArea("SUS")
   DbSkip()

EndDo

Set Device to Screen
If aReturn[5] == 1
   Set Printer To 
   DbCommitAll()
   ourspool(wnrel)
Endif
MS_FLUSH()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDV_PROSP  บAutor  ณMicrosiga           บ Data ณ  07/04/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _ValidPerg()

cAlias := Alias()
aRegs  := {}
// Grupo/Ordem/Pergunta/Pergunta Espanhol/Pergunta Ingles/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Prospect de        ?","Prospect de        ?","Prospect de        ?","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SUS",""})
AADD(aRegs,{cPerg,"02","Prospect ate       ?","Prospect ate       ?","Prospect ate       ?","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SUS",""})

DbSelectArea("SX1")
DbSetOrder(1)
For i:=1 to Len(aRegs)
   If !DbSeek(cPerg+aRegs[i,2])
      RecLock("SX1",.T.)
      For j:=1 to FCount()
      	 If j<=Len(aRegs[i])
	         FieldPut(j,aRegs[i,j])
    	 Endif
      Next
      MsUnlock()
   Endif
Next
DbSelectArea(cAlias)

Return                    