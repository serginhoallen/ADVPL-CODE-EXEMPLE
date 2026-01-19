#Include "Rwmake.ch"
#Include "Ap5mail.ch"
#Include "Tbicode.ch"
#Include "Tbiconn.ch"
#Include "Topconn.ch"

User Function VisuCNAB()

Local cArquivo
Local nOpca 	:= 0
Local aRegs	:={}
Local aSays	:={ }, aButtons:= { } //<== arrays locais de preferencia
Private 	lAbortPrint := .F.
Private  	_nTotal 	:= 0   
Private 	_aOdlCNAB   := {} 

cCadastro := OemToAnsi("Conferencia de CNAB") 
cPerg     := Substr("WQWCNAB"+Space(10),1,10)

Aadd(aRegs,{cPerg,"01","Caminho do Arquivo:","","","mv_ch1","C",060,0,0,"G","","mv_par01",""            ,"","","","",""               ,"","","","",""     ,"","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"02","Status            ?","","","mv_ch2","N",001,0,0,"C","","mv_par02","Processados" ,"","","","","Nao Processados","","","","","Ambos","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"03","Banco             ?","","","mv_ch3","N",001,0,0,"C","","mv_par03","1 - Bradesco","","","","","2 - Santander"  ,"","","","",""     ,"","","","","","","","","","","","","","",""})

AjustaSx1(aRegs) 
Pergunte(cPerg,.F.)

AADD(aSays,OemToAnsi("C O N F E R E N C I A    R E T O R N O   A R Q U I V O   C N A B"))    

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

IF nOpca == 1
		Processa({|lEnd| ImpCnab(),"Importando CNAB ..."})
Endif

Return

Static Function ImpCnab()
  
Private cArqAtu 	:= MV_PAR01
Private nStatus_ 	:= MV_PAR02
Private cBco__	 	:= AllTrim(Str(MV_PAR03)) //1 - Bradesco   2 - Santander
Private cCodSt_  	:= ""
_nTotal 			:= 0   
_aOdlCNAB   		:= {}       

If cBco__ == "1"
	fCarBrad()   
ElseIf cBco__ == "2"
	fCarSant() 
EndIf
	
If Len (_aOdlCNAB) > 0 
	ScrenCnab()
EndIf

Return

Static Function ScrenCnab()

@ 065,000 To 500,1010 Dialog Odlg Title OemToAnsi("CONTEUDO DO ARQUIVO CNAB")
@ 010,010 LISTBOX oListCNAB FIELDS HEADER "Nome                                              ",;
"Filial - Matricula  ",;                                        
"Banco",;
"Agencia",;
"Conta      ",;
"Data Pagto",;
"Valor",;
"Status";
SIZE 500,150 PIXEL of oDlg 
oListCNAB:SetArray(_aOdlCNAB) 
oListCNAB:bLine:={|| {_aOdlCNAB[oListCNAB:nAt,1] ,;
_aOdlCNAB[oListCNAB:nAt,2],;
_aOdlCNAB[oListCNAB:nAt,3],;
_aOdlCNAB[oListCNAB:nAt,4],;
_aOdlCNAB[oListCNAB:nAt,5],; 
Transform(_aOdlCNAB[oListCNAB:nAt,6],"@R 99/99/9999"),;
_aOdlCNAB[oListCNAB:nAt,7],;
_aOdlCNAB[oListCNAB:nAt,8]}}
@ 180,160  Say OemToAnsi("Valor Total")  Size 30, 8
@ 180,190  Say OemToAnsi(AllTrim(Transform(_nTotal,"@E 999,999,999,999.99"))) Size 35,8 
@ 180,250  Say OemToAnsi("Nr.Func.:")  Size 30, 8         
@ 180,280  Say Transform(len(_aOdlCnab),"@E 9,999,999") + " Registros"  Size 30,8  
@ 180,025  Button OemToAnsi("OK") Size 36,16 Action Close(Odlg) //// Of Odlg
@ 180,075  Button OemToAnsi("Comprovante") Size 36,16 Action fImp_() //// Of Odlg
Activate Dialog Odlg CENTERED                                                    

Return


Static Function fCarBrad()  

Local 	cNome_		:= cCpf_:= cBanco_:= cAgencia_ :=  cConta_	:= cDta_ := cMat__:= cValor_	:= " "
Local cDta_Aux 		:= CtoD("//")
Private aCodSt 		:= {}     
Private cDescSts 	:= ""
Private lImp_ 		:= ""
_aOdlCNAB 			:= {}  
_nTotal 			:= 0    
nPos := 0 

If !File(cArqAtu)
	MsgAlert("Nao existe arquivo para aprovação!")
	Return
Endif

fCodSt() // Carrega a Tabela de Codigos de Processamento

FT_FUSE(cArqAtu) 
ProcRegua(FT_FLASTREC()) 
FT_FGOTOP() 

While !FT_FEOF()

	cNome_	:= cCpf_:= cBanco_:= cAgencia_ :=  cConta_ := cMat__:= cValor_	:= cDescSts := ""
	lGer_ := .F.
	nPos := 0 
	lImp_:= ""
	
	IncProc()
		
	If Empty(AllTrim(FT_FREADLN()))
		FT_FSKIP()
		Loop
	EndIf
			
	__cEDILinTxt := FT_FREADLN()

	If Substr(__cEDILinTxt,14,1) == "A"
		
		If nStatus_ == 1  //Processados
			
			cCodSt_ := Substr(__cEDILinTxt,231,2)
			
			If (nPos := aScan( aCodSt, { |x| x[1] == cCodSt_ } )) > 0 
			
				If aCodSt[nPos,3] == nStatus_
					lGer_ := .T.
				EndIf
				
			EndIf
			
			lImp_ := "S" //IMPRIMI COMPROVANTE
			 
		ElseIf nStatus_ == 2  //Nao Processados
			
			cCodSt_ := Substr(__cEDILinTxt,231,2)
			
			If (nPos := aScan( aCodSt, { |x| x[1] == cCodSt_ } )) > 0 
			    			
				If aCodSt[nPos,3] == nStatus_
					lGer_ := .T.
					cDescSts := aCodSt[nPos,1] + " - " + aCodSt[nPos,2]
				EndIf
				
			EndIf 	
			
			lImp_ := "N" //NAO IMPRIMI COMPROVANTE		
			
		Else //Ambos 
		
			cCodSt_ := Substr(__cEDILinTxt,231,2)
			lGer_ := .T.
			
			If (nPos := aScan( aCodSt, { |x| x[1] == cCodSt_ } )) > 0 
				cDescSts := aCodSt[nPos,1] + " - " + aCodSt[nPos,2]
				
				If aCodSt[nPos,3] == 1
					lImp_ := "S" //IMPRIMI COMPROVANTE
				Else
					lImp_ := "N" //NAO IMPRIMI COMPROVANTE
				EndIF
				
			EndIf			
			
		EndIf 
		
		If lGer_
                     
	    	cNome_		:= AllTrim(Substr(__cEDILinTxt,44,30))  
	    	cDta_		:= Substr(__cEDILinTxt,155,8)  	    	
	    	cMat__		:=  StrZero(Val(Substr(__cEDILinTxt,74,14)),8) 
	        cBanco_		:= "237"
	 		cAgencia_	:= AllTrim(Substr(__cEDILinTxt,24,5))
	        cConta_		:= AllTrim(Substr(__cEDILinTxt,30,12) + "-" + Substr(__cEDILinTxt,42,1))
	        cValor_   	:= AllTrim(Transform( ( Val(Substr(__cEDILinTxt,120,15))/100) , "@E 999,999,999,999.99"))
	                     
	     	_nTotal 	+= Val(strTran(StrTran(cValor_,".",""),",","."))
	                                        
			aAdd(_aOdlCNAB,{cNome_,Substr(cMat__,1,2) + "-" + Substr(cMat__,3,6),cBanco_,cAgencia_,cConta_,cDta_,cValor_,cDescSts,lImp_}) 
	                     
			aSort(_aOdlCNAB,,,{ |x,y| x[1] < y[1] })
		
		EndIf
                               
	EndIF
                  
FT_FSKIP()  
EndDo   

FT_FUSE()  

Return    

Static Function fCarSant()  

Local 	cNome_		:= cCpf_:= cBanco_:= cAgencia_ :=  cConta_	:= cDta_ := cMat__:= cValor_	:= " "
Local cDta_Aux 		:= CtoD("//")
Private aCodSt 		:= {}     
Private cDescSts 	:= ""
Private lImp_ 		:= ""
Private lGer_ 		:= .F.
_aOdlCNAB 			:= {}  
_nTotal 			:= 0    
nPos := 0 

If !File(cArqAtu)
	MsgAlert("Nao existe arquivo para aprovação!")
	Return
Endif

FT_FUSE(cArqAtu) 
ProcRegua(FT_FLASTREC()) 
FT_FGOTOP() 

While !FT_FEOF()

	IncProc()
		
	If Empty(AllTrim(FT_FREADLN()))
		FT_FSKIP()
		Loop
	EndIf
			
	__cEDILinTxt := FT_FREADLN()

	If AllTrim(Substr(__cEDILinTxt,1,6)) == "0033" .And. AllTrim(Substr(__cEDILinTxt,66,7)) <> "KONECTA" .And. AllTrim(Substr(__cEDILinTxt,128,1)) == "P"
		lGer_ := .T.
		nVz	  := 1
	EndIf
		
	If lGer_

		
		If nVz == 2

			nVz			:= 0
			cDescSts    := ""
			lImp_ 		:= "S"
			cDescSts	:= AllTrim(Substr(__cEDILinTxt,66,30))

			If cDescSts <> "REGISTRO ACEITO"
				lImp_ 		:= "N"
			EndIf

			cDta_		:= StrTran(Substr(__cEDILinTxt,37,10),"/","")
			cValor_   	:= AllTrim(Transform( Val(StrTran(STrTran(Substr(__cEDILinTxt,14,9),".",""),",",".")) , "@E 999,999,999,999.99")) //AllTrim(Transform( ( Val(Substr(__cEDILinTxt,14,9))/100) , "@E 999,999,999,999.99"))						
			_nTotal 	+= Val(strTran(StrTran(cValor_,".",""),",","."))

			If nStatus_ == 1  .And.  lImp_ == "S" //Processados
				aAdd(_aOdlCNAB,{cNome_,Substr(cMat__,1,2) + "-" + Substr(cMat__,3,6),cBanco_,cAgencia_,cConta_,cDta_,cValor_,cDescSts,lImp_}) 
			ElseIf nStatus_ == 2  .And.  lImp_ == "N"  //Nao Processados 
				aAdd(_aOdlCNAB,{cNome_,Substr(cMat__,1,2) + "-" + Substr(cMat__,3,6),cBanco_,cAgencia_,cConta_,cDta_,cValor_,cDescSts,lImp_}) 
			ElseIf nStatus_ == 3 
				aAdd(_aOdlCNAB,{cNome_,Substr(cMat__,1,2) + "-" + Substr(cMat__,3,6),cBanco_,cAgencia_,cConta_,cDta_,cValor_,cDescSts,lImp_}) 
			EndIf
			cNome_	:= cCpf_:= cBanco_:= cAgencia_ :=  cConta_ := cMat__:= cValor_	:= cDescSts := ""
			lGer_:= .F.
	
		ElseIf nVz == 1			
			
			cNome_		:= AllTrim(Substr(__cEDILinTxt,66,30))  
			cMat__		:= "" //StrZero(Val(Substr(__cEDILinTxt,74,14)),8) 		
			cBanco_		:= "033"
			cAgencia_	:= AllTrim(Substr(__cEDILinTxt,14,4))
			cConta_		:= AllTrim(Substr(__cEDILinTxt,26,09) + "-" + Substr(__cEDILinTxt,35,1))
			nVz 		:= 2

		Endif				
		
	
	EndIf                               
                  
FT_FSKIP()  
EndDo   
FT_FUSE()  
aSort(_aOdlCNAB,,,{ |x,y| x[1] < y[1] })

Return   

Static Function fCodSt()

aCodSt := {} //Posicao 3 e onde identifico se e Processado-Nao Processado

aaDD(aCodSt,{'00','Crédito ou Débito Efetivado',1})  
aaDD(aCodSt,{'01','Insuficiência de Fundos - Débito Não Efetuado',2})
aaDD(aCodSt,{'02','Crédito ou Débito Cancelado pelo Pagador/Credor',2}) 
aaDD(aCodSt,{'03','Débito Autorizado pela Agência - Efetuado',1})
aaDD(aCodSt,{'AA','Controle Inválido',2})
aaDD(aCodSt,{'AB','Tipo de Operação Inválido',2})
aaDD(aCodSt,{'AC','Tipo de Serviço Inválido',2})
aaDD(aCodSt,{'AD','Forma de Lançamento Inválida',2})
aaDD(aCodSt,{'AE','Tipo/Número de Inscrição Inválido',2})
aaDD(aCodSt,{'AF','Código de Convênio Inválido',2})
aaDD(aCodSt,{'AG','Agência/Conta Corrente/DV Inválido',2})
aaDD(aCodSt,{'AH','NO Seqüencial do Registro no Lote Inválido',2})
aaDD(aCodSt,{'AI','Código de Segmento de Detalhe Inválido',2})
aaDD(aCodSt,{'AJ','Tipo de Movimento Inválido',2})
aaDD(aCodSt,{'AK','Código da Câmara de Compensação do Banco Favorecido/Depositário Inválido',2})
aaDD(aCodSt,{'AL','Código do Banco Favorecido ou Depositário Inválido',2})
aaDD(aCodSt,{'AM','Agência Mantenedora da Conta Corrente do Favorecido Inválida',2})
aaDD(aCodSt,{'AN','Conta Corrente/DV do Favorecido Inválido',2})
aaDD(aCodSt,{'AO','Nome do Favorecido Não Informado',2})
aaDD(aCodSt,{'AP','Data Lançamento Inválido',2})
aaDD(aCodSt,{'AQ','Tipo/Quantidade da Moeda Inválido',2})
aaDD(aCodSt,{'AR','Valor do Lançamento Inválido',2})
aaDD(aCodSt,{'AS','Aviso ao Favorecido - Identificação Inválida',2})
aaDD(aCodSt,{'AT','Tipo/Número de Inscrição do Favorecido Inválido',2})
aaDD(aCodSt,{'AU','Logradouro do Favorecido Não Informado',2})
aaDD(aCodSt,{'AV','NO do Local do Favorecido Não Informado',2})
aaDD(aCodSt,{'AW','Cidade do Favorecido Não Informada',2})
aaDD(aCodSt,{'AX','CEP/Complemento do Favorecido Inválido',2})
aaDD(aCodSt,{'AY','Sigla do Estado do Favorecido Inválida',2})
aaDD(aCodSt,{'AZ','Código/Nome do Banco Depositário Inválido',2})
aaDD(aCodSt,{'BA','Código/Nome da Agência Depositária Não Informado',2})
aaDD(aCodSt,{'BB','Seu Número Inválido',2})
aaDD(aCodSt,{'BC','Nosso Número Inválido',2})
aaDD(aCodSt,{'BD','Inclusão Efetuada com Sucesso',1})
aaDD(aCodSt,{'BE','Alteração Efetuada com Sucesso',1})
aaDD(aCodSt,{'BF','Exclusão Efetuada com Sucesso',1})
aaDD(aCodSt,{'BG','Agência/Conta Impedida Legalmente',2})
aaDD(aCodSt,{'BH','Empresa não pagou salário',2})
aaDD(aCodSt,{'BI','Falecimento do mutuário',2})
aaDD(aCodSt,{'BJ','Empresa não enviou remessa do mutuário',2})
aaDD(aCodSt,{'BK','Empresa não enviou remessa no vencimento',2})
aaDD(aCodSt,{'BL','Valor da parcela inválida',2})
aaDD(aCodSt,{'BM','Identificação do contrato inválida',2})
aaDD(aCodSt,{'BN','Operação de Consignação Incluída com Sucesso',1})
aaDD(aCodSt,{'BO','Operação de Consignação Alterada com Sucesso',1})
aaDD(aCodSt,{'BP','Operação de Consignação Excluída com Sucesso',1})
aaDD(aCodSt,{'BQ','Operação de Consignação Liquidada com Sucesso',1})
aaDD(aCodSt,{'CA','Código de Barras - Código do Banco Inválido',2})
aaDD(aCodSt,{'CB','Código de Barras - Código da Moeda Inválido',2})
aaDD(aCodSt,{'CC','Código de Barras - Dígito Verificador Geral Inválido',2})
aaDD(aCodSt,{'CD','Código de Barras - Valor do Título Inválido',2})
aaDD(aCodSt,{'CE','Código de Barras -  Campo Livre Inválido',2})
aaDD(aCodSt,{'CF','Valor do Documento Inválido',2})
aaDD(aCodSt,{'CG','Valor do Abatimento Inválido',2})
aaDD(aCodSt,{'CH','Valor do Desconto Inválido',2})
aaDD(aCodSt,{'CI','Valor de Mora Inválido',2})
aaDD(aCodSt,{'CJ','Valor da Multa Inválido',2})
aaDD(aCodSt,{'CK','Valor do IR Inválido',2})
aaDD(aCodSt,{'CL','Valor do ISS Inválido',2})
aaDD(aCodSt,{'CM','Valor do IOF Inválido',2})
aaDD(aCodSt,{'CN','Valor de Outras Deduções Inválido',2})
aaDD(aCodSt,{'CO','Valor de Outros Acréscimos Inválido',2})
aaDD(aCodSt,{'CP','Valor do INSS Inválido',2})
aaDD(aCodSt,{'HA','Lote Não Aceito',2})
aaDD(aCodSt,{'HB','Inscrição da Empresa Inválida para o Contrato',2})
aaDD(aCodSt,{'HC','Convênio com a Empresa Inexistente/Inválido para o Contrato',2})
aaDD(aCodSt,{'HD','Agência/Conta Corrente da Empresa Inexistente/Inválido para o Contrato',2})
aaDD(aCodSt,{'HE','Tipo de Serviço Inválido para o Contrato',2})
aaDD(aCodSt,{'HF','Conta Corrente da Empresa com Saldo Insuficiente',2})
aaDD(aCodSt,{'HG','Lote de Serviço Fora de Seqüência',2})
aaDD(aCodSt,{'HH','Lote de Serviço Inválido',2})
aaDD(aCodSt,{'HI','Arquivo não aceito',2})
aaDD(aCodSt,{'HJ','Tipo de Registro Inválido',2})
aaDD(aCodSt,{'HK','Código Remessa / Retorno Inválido',2})
aaDD(aCodSt,{'HL','Versão de layout inválida',2})
aaDD(aCodSt,{'HM','Mutuário não identificado',2})
aaDD(aCodSt,{'HN','Tipo do beneficio não permite empréstimo',2})
aaDD(aCodSt,{'HO','Beneficio cessado/suspenso',2})
aaDD(aCodSt,{'HP','Beneficio possui representante legal',2})
aaDD(aCodSt,{'HQ','Beneficio é do tipo PA (Pensão alimentícia)',2})
aaDD(aCodSt,{'HR','Quantidade de contratos permitida excedida',2})
aaDD(aCodSt,{'HS','Beneficio não pertence ao Banco informado',2})
aaDD(aCodSt,{'HT','Início do desconto informado já ultrapassado',2}) 
aaDD(aCodSt,{'HU','Número da parcela inválida',2})
aaDD(aCodSt,{'HV','Quantidade de parcela inválida',2})
aaDD(aCodSt,{'HW','Margem consignável excedida para o mutuário dentro do prazo do contrato',2})
aaDD(aCodSt,{'HX','Empréstimo já cadastrado',2})
aaDD(aCodSt,{'HY','Empréstimo inexistente',2})
aaDD(aCodSt,{'HZ','Empréstimo já encerrado',2})
aaDD(aCodSt,{'H1','Arquivo sem trailer',2})
aaDD(aCodSt,{'H2','Mutuário sem crédito na competência',2})
aaDD(aCodSt,{'H3','Não descontado – outros motivos',2}) 
aaDD(aCodSt,{'H4','Retorno de Crédito não pago',2})
aaDD(aCodSt,{'H5','Cancelamento de empréstimo retroativo',2}) 
aaDD(aCodSt,{'H6','Outros Motivos de Glosa',2}) 
aaDD(aCodSt,{'H7','Margem consignável excedida para o mutuário acima do prazo do contrato',2})
aaDD(aCodSt,{'H8','Mutuário desligado do empregador',2})
aaDD(aCodSt,{'H9','Mutuário afastado por licença',2})
aaDD(aCodSt,{'TA','Lote Não Aceito - Totais do Lote com Diferença',2})
aaDD(aCodSt,{'YA','Título Não Encontrado',2})
aaDD(aCodSt,{'YB','Identificador Registro Opcional Inválido',2})
aaDD(aCodSt,{'YC','Código Padrão Inválido',2})
aaDD(aCodSt,{'YD','Código de Ocorrência Inválido',2})
aaDD(aCodSt,{'YE','Complemento de Ocorrência Inválido',2})
aaDD(aCodSt,{'YF','Alegação já Informada',2})

Return

Static Function fImp_()

	MsgAlert("Comprovante somente sera impresso para registros PROCESSADOS !")
	fGerIMp_()	

Return

Static Function fGerIMp_()

Private cDesc1  	:= "Emissao de Comprovante de CNAB"
Private cDesc2  	:= "Sera impresso de acordo com os parametros solicitados pelo"
Private cDesc3  	:= "usuario."
Private cString 	:= "SRA"      
Private aOrd    	:= {"Nome"} 
Private aRegs   	:= {}         
Private cTit		:= ""       
Private nxx		:= 0 
Private nSalTot	:= 0
Private aReturn   := {"Zebrado", 1,"Administra‡„o", 2, 2, 1, "",1 }	
Private NomeProg  := "IRLREL01"
Private aLinha    := { },nLastKey := 0
Private Titulo
Private AT_PRG    := "IRLREL01"
Private wCabec0   := 1
Private Contfl    := 1
Private Li         := 0
Private nTamanho  := "M"   
nOrdem     		    := aReturn[8]    
nLastKey 		    := 0
cLinha			    := ""


cTit   := " Emissao de Comprovante de CNAB "
wnrel:="IRLREL01"            
wnrel:=SetPrint(cString,wnrel,cPerg,cTit,cDesc1,cDesc2,cDesc3,.F.,aOrd,,nTamanho)	
	
wCabec1  := "NOME                                                    AGENCIA        CONTA              DATA DO CREDITO             VALOR "
Titulo   := " Emissao de Comprovante de CNAB "

If nLastKey == 27
	Return
Endif   
	
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif
	
RptStatus({|lEnd| fRelNew_(@lEnd,wnRel,cString)},titulo) 

Return


Static Function fRelNew_()

Local xx := 0
Local cNome_ := ""
Local cAg_   := ""
Local cCt_   := ""
Local cDta__ := ""
Local nVlr_x := ""
Local lImp   := "" 
Local cMatX_ := ""

For xx := 1 To Len(_aOdlCNAB)
	 
	 lImp   := ""
	 lImp	:= _aOdlCNAB[xx,9]
	 
	 If lImp == "S"

		 cNome_ 	:= Substr(_aOdlCNAB[xx,1]+SPACE(36),1,36) + SPACE(01) + _aOdlCNAB[xx,2]
		 cAg_ 		:= _aOdlCNAB[xx,4]
		 cCt_		:= _aOdlCNAB[xx,5]
		 cDta__		:= Substr(_aOdlCNAB[xx,6],1,2) + "/" +Substr(_aOdlCNAB[xx,6],3,2)+"/"+Substr(_aOdlCNAB[xx,6],5,4) 
		 nVlr_x		:= _aOdlCNAB[xx,7]
				
		Impr( cNome_+ SPACE(14) + cAg_ + SPACE(05) + cCt_ + SPACE(10) +  cDta__ + SPACE(15) + nVlr_x)
		Impr("")
		Impr(Replicate("-",140))
		Impr("","P")
		
	EndIf

Next
		

Set Device To Screen
If aReturn[5] = 1
	Set Printer To
	Commit
	ourspool(wnrel)
Endif

MS_FLUSH()

Return

//* AJUSATNDO GRUPO DE PERGUNTAS *//
Static Function AjustaSx1(_aPerg)

Local _n,_aCampos,_nLimite,_x

DbSelectArea("SX1")
DbSetOrder(1)

_aCampos := DbStruct()
_nLimite := Iif(Len(_aPerg[1])<Len(_aCampos), Len(_aPerg[1]), Len(_aCampos))

FOR _n:=1 TO Len(_aPerg)

	IF !DbSeek(_aPerg[_n, 1] + _aPerg[_n, 2], .f.)
		RecLock("SX1", .T.)
			FOR _x:=1 TO _nLimite
				FieldPut(FieldPos(_aCampos[_x, 1]), _aPerg[_n, _x])
			NEXT
		MsUnlock()
	ENDIF  
	
NEXT

RETURN
