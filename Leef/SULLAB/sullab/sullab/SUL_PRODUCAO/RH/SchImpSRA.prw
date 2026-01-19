#include "rwmake.ch"
#include "totvs.ch"        
#include "protheus.ch"      
/*/


?
Programa   SchImpSRA  Autor  Reiner Trennepohl     Data  14/08/20 
?
Descrio  Importa arquivo em formato texto referente ao Cadastro de  
           funcionrio em TXT --> SRA                                 
            ERP - Microsiga                                           
?
Uso        Especifico para Clientes Microsiga                                                                                               
?


/*/
User Function SchImpSRA()
//?
// Define Variaveis                                     
//                                    
Private aRDados    := {}
PRIVATE lOnUpdate  := .T.	
PRIVATE aAutoCab   := {}
PRIVATE aAutoItens := {}
PRIVATE aRotina := { { OemToAnsi("Pesquisar"),"AxPesqui",0,1},;
	{ OemToAnsi("Visual"),"A001Visual",0,2},;		
	{ OemToAnsi("Importa arq TXT - Cad. de Funcionarios."),"U_CMKImpSRA",0,3} }     

PRIVATE cCadastro := OemToAnsi("Importar dados Funciona rios") 

			
//?
// Endereca a funcao de BROWSE                          
//
mBrowse( 6, 1,22,75,"SRA",,,,,,)

dbSelectArea("SRA")
dbSetOrder(1)
dbClearFilter()
Return(.T.)

/*/

?
Funo     CMKImpSRA Autor  Reiner Trennepohl  Data 04.07.2021 
?
          Importa arquivo TXT com os dados dos Funcionrios.         
                                                                                                                      
?
/*/
User Function CMKImpSRA()

//Local xPathImporta := "\imp_tab_RH\"
Local xPathImporta := "E:\TOTVS\protheus12_homologacao_2\protheus_data\system\Importa_tabelas\"                                  
Local vMascara     := xPathImporta+"*.TXT"
Local vTam         := ADIR(vMascara)
Local i            := 0

if empty(vTam) // No foram encontrados arquivos no diretorio de inventario
	Aviso("Nao ha Arquivos para Selecionar","Caminho:"+xPathImporta,{"ok"})
	return "
endif     

Private nHdl   
Private cEOL   := CHR(13)+CHR(10)
Private VetNomeArq[vTam],VetSizeArq[vTam],VetDataArq[vTam],VetHoraArq[vTam],VetOpcoes[vTam] // declara e define o tamanho do vetor

ADIR(vMascara,VetNomeArq,VetSizeArq,VetDataArq,VetHoraArq)

for i:=1 to vTam // Carrega o arquivo de opes para o ListBox
	VetOpcoes[i]:="  "+VetNomeArq[i]+"   -   "+dtoc(VetDataArq[i])+"   -   "+VetHoraArq[i]
next

retorno := u_MsgSelSRA(VetOpcoes,{"Nome Arquivo","Data","Hora"},"Qualquer","Selecione")

If Retorno == " "    
   Return
EndIf

cArqTxt := xPathImporta+alltrim(subs(retorno,1,42))

If !Empty( cArqTxt )  
    nPosArq := AT(".",cArqTxt)  
    cArqTxt := ALLTRIM(SubStr(cArqTXT,1,nPosArq+3))
	nHdl    := fOpen(cArqTxt)
	If nHdl == -1
   	   MsgAlert("O arquivo de nome "+cArqTxt+" nao pode ser aberto!","Atencao!")
	   Return
	EndIf
Else	
   Return
EndIf  
	
Processa({|| RunCntSRA() },"Processando...")

Return

/*

 
Funo     RunCntSRA   Autor  Reiner Trennepohl  Data  04/07/2021
?
Descricao  Funcao auxiliar chamada pela PROCESSA.  A funcao PROCESSA 
                 monta a janela com a regua de processamento.        
?
Uso        Programa principal                                        
?

*/
Static Function RunCntSRA()

Local nTamFile  := 0
//Local nTamLin   := 650  // define o tamanho da linha de detalhe 
Local nTamLin   := 25  // define o tamanho da linha de detalhe
Local nReg      := 0
Local nField    := 0
Local nImporta  := 0
Local aImpSRA   := {}
Local cCIC      := ""
Local cPIS      := ""
Local cCTPS     := ""

Private dData_Imp := dDataBase
Private sData_Imp := DToS(dData_Imp)
Private cBuffer   := Space(nTamLin)         

// retorna o tamanho do arquivo texto
nTamFile := fSeek(nHdl,0,2)  
              
// posiciona no inicio do arquivo
nFilePos := fSeek(nHdl,0,0)  // POSICIONA PONTEIRO DO ARQUIVO NO PRIMEIRO CARACTER
// Faz a leitura dos primeiros 650 caracteres                          
lRead  := fRead(nHdl,@cBuffer,nTamLin)  // LE OS PRIMEIROS 650 CARACTERES DO ARQUIVO
// inicializa a regua
ProcRegua(nTamFile)
FimPos := AT(cEOL, cBuffer)                   // PROCURA O PRIMEIRO FINAL DE LINHA
// loop de processamento do arquivo texto 
Do While  !(lRead == 0)
   
    xBuffer := Subs(cBuffer,1,FimPos-1) 
    nPos    := At(';', xBuffer)	     
    
    If nPos == 5
       nReg ++  
       nField := 1 
      /*   funcionarios somente demissionados
        RA_FILIA-C;RA_MAT-C; RA_DEMISSA 
              0403;       1; 13/09/2006
               0403;      2; 13/09/2006
               0403;      3; 13/09/2006
               0403;      4; 30/06/2021
               0403;      5; 05/05/2011
               0403;      6; 29/12/2011
               0403;      7; 31/05/2017
               0403;      8; 25/07/2013
               0403;      9; 02/11/2011
       */
       /*   Cadastro de funcionarios - IMPORTACAO                                                                   RA_LOGRDSC-C;
        RA_FILIA-C;RA_MAT-C;                          RA_NOME-C; RA_CEP-C; RA_LOGRTP-C;                RA_ENDEREC-C; RA_NUMENDE-C; RA_COMPLEM-C RA_BAIRRO-C RA_CODMUN-C RA_MUNICIP-C RA_ESTADO-C RA_DDDFONE-C RA_TELEFON-C RA_DDDCELU-C RA_NUMCELU-C A_EMAIL-C RA_CPAISOR-C RA_DATCHEG;D RA_NASC;D RA_CODMUNN-C RA_MUNNASC-C RA_NATURAL-C RA_ADMISSA;D RA_GRINRAI-C RA_CIC-C RA_RG-C RA_RGEXP -C RA_ORGEMRG-C RA_RGUF-C RA_DTRGEXP;D RA_PIS-C RA_CTPS-C RA_SERCP-C RA_DTCPEXP;D RA_UFCP-C RA_TITULOE-C RA_ZONASEC-C RA_UFCP-C RA_HABILIT-C RA_CATCNH-C RA_DTVCCNH;D RA_RESERVI-C RA_SEXO-C RA_RACACOR-C RA_ESTCIVI-C RA_MAE-C RA_PAI-C RA_SINDICA-C RA_VCTOEXP;D RA_TIPOADM-C RA_REGISTR-C RA_TNOTRAB-C RA_CODFUNC-C RA_ANTEAUM;N RA_BCDEPSA-C RA_CTDEPSA-C RA_OPCAO;D RA_TIPOPGT-C RA_CATFUNC-C RA_HRSMES;N RA_HRSEMAN;N RA_HRSDIA;N RA_PERCADT;N RA_DEPSF-C RA_DEPIR-C RA_SALÁRIO;N 
        0403;             1; ELPIDIA TEREZINHA SILVA SOUTO     ; 91160300; Rua        ; BERNARDINO DE OLIVEIRA PAIM;           75;             ; RUBEM BERTA;4237;Porto Alegre;RS;51;3367-0243; ; ; ;30; ;26/01/1968;4297;São Gabriel;RS;24/01/2005;07 - Ensino Médio completo (antigo 2º grau, secundário ou colegial);614.749.080-04;7037941981;SSP;RS;30/12/1998;123.48475.82.2;00237170;00021;22/11/1994;RS;0597466041/69; ; ; ; ; ;Feminino;Pardo;Casado;ALDA DOS SANTOS;ADROALDO DA SILVA;2;22/02/2005;1 - Admissão - primeiro emprego;1;1;1;512,00;237; ;510399;1;5;101;24/01/2005;Mensal;Mensalista;220,00;44,00;7,33;40,00;0;0;512,00
        0403;             2; RAFAEL VIEIRA DO AMARAL           ; 93290430; Rua        ; GILDA DE ABREU             ;           10; ;PARQUE SANTO INACIO;4068;Esteio;RS;51;3460-1101;; ;;30;;06/03/1984;4068;Esteio;RS;13/10/2004;07 - Ensino Médio completo (antigo 2º grau, secundário ou colegial);010.613.460-48;7089063866;SSP;RS;23/06/2000;128.99336.70.5;4627867;00010;11/02/2003;RS;0867112804/85;;;;;;08-025-211034-3;Masculino;Branco;Solteiro;VERA MARLI MARTINS;LUIZ INACIO VIEIRA DO AMARAL;2;11/11/2004;1 - Admissão - primeiro emprego;2;1;2;784,00;237;;98927;4;5;101;13/10/2004;Mensal;Mensalista;220,00;44,00;7,33;40,00;0;0;784,00
        0403;             3; SILVANA DE JESUS DA SILVA         ;         ; Rua        ;                            ;            0; ;;;;;; ;; ;;30;;13/07/1976;4068;Esteio;RS;02/06/2003;08 - Educação Superior incompleta;698.968.870-04;1059744092;SSP;RS;25/02/1991;125.16652.76.5;0047130;00041;;RS;0646903304/42;;;01388672126;B;08/08/2000;;Feminino;Branco;Casado;CELIA DE JESUS DA SILVA;NELSO ARAUJO DA SILVA;2;01/07/2003;1 - Admissão - primeiro emprego;3;1;3;1273,00;237;;98240;7;5;101;02/06/2003;Mensal;Mensalista;220,00;44,00;7,33;40,00;0;0;1273,00
        0403;             4; REGINA BERNARDES MOREIRA DA SILVA ; 02020001; Rua        ; MAL HERMES DA FONSECA      ;          722; 161;SANTANA ED S DAS LARANJEIRAS;5341;São Paulo;SP;11;29502-745;; ;;30;;18/03/1967;5341;São Paulo;SP;01/09/2010;09 - Educação Superior completa;092.193.938-83;16224482;SSP;SP;09/04/1985;122.89521.14.2;0023748;00075;09/04/1985;SP;1386537701/16;;;;;;;Feminino;Branco;Divorciado;OLINDA DA ROCHA MOREIRA DA SILVA;AURELIO BERNARDES MOREIRA DA SILVA;2;30/09/2010;2 - Admissão - reemprego;4;1;4;2500,00;1;1554;27428;3;1;101;01/09/2010;Mensal;Mensalista;220,00;44,00;7,33;40,00;;;5190,69
        */
        /*
        Aadd(aImpSRA,{ SubStr(xBuffer,1,nPos-1),"","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","", 0,"","","","","","","","","", 0, 0, 0, 0,"","", 0 }) 
           //                      1             2  3  4  5  6  7  8  9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46  47 48 49 50 51 52 53 54 55 56 57 58 59 60 61 62 63 64 65 66 67 68 69 70
        */
        Aadd(aImpSRA,{ SubStr(xBuffer,1,nPos-1),"","" } )
    EndIf 

    /*  ROTINA PARA A IMPORTACAO DO SRA
    Do While nPos > 0 
        nField ++ 
        xBuffer := substr(xBuffer,nPos+1)
        nPos    := At(';', xBuffer)
        If nPos == 0  // ultima coluna 70 e tb eh a coluna do salario 
            aImpSRA[nReg,nField] := Val(SubStr(xBuffer,nPos+1)) 
        ElseIf nField == 54 .Or. (nField > 63 .And. nField < 68)
            aImpSRA[nReg,nField] := Val(SubStr(xBuffer,1,nPos-1)) 
        ElseIf nField == 26 // CIC
            cCIC := SubStr(xBuffer,1,nPos-1) 
            cCIC := StrTran(cCIC,".","")
            cCIC := StrTran(cCIC,"-","") 
            aImpSRA[nReg,nField] := cCIC
        ElseIf nField == 31
            cPIS := SubStr(xBuffer,1,nPos-1)
            cPIS := STRTRAN(cPIS,".","")
            aImpSRA[nReg,nField] := cPIS
        ElseIf nField == 36
            cCTPS := SubStr(xBuffer,1,nPos-1)
            cCTPS := STRTRAN(cCTPS,"/","")
            aImpSRA[nReg,nField] := cCTPS   
        Else 
            aImpSRA[nReg,nField] := SubStr(xBuffer,1,nPos-1)        
        EndIf 
    EndDo 
   
    // SE NAO FOR FIM DE ARQUIVO LEITURA DA PROXIMA LINHA
	 If FimPos > 0
	    cBuffer  := Space(nTamLin)                    // ALOCA BUFFER
	    nFilePos += FimPos + 1                         // POSICIONA ARQUIVO APÓS O ULTIMO EOL ENCONTRADO
	    nFilePos := FSEEK(nHdl, nFilePos, 0)           // POSICIONA PONTEIRO DO ARQUIVO
	    lRead    := fRead(nHdl,@cBuffer,nTamLin)       // LE OS CARACTERES DO ARQUIVO
	    FimPos   := AT(cEOL, cBuffer)                  // PROCURA O PRIMEIRO FINAL DE LINHA 
	 Else
	   xBuffer := Subs(cBuffer,1) 
	   nPos    := At(';', xBuffer)
      If nPos == 5
	      nReg ++  
	      nField := 1	
	      Aadd(aImpSRA,{ SubStr(xBuffer,1,nPos-1),"","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","","", 0,"","","","","","","","","", 0, 0, 0, 0,"","", 0 }) 
           //                      1             2  3  4  5  6  7  8  9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46  47 48 49 50 51 52 53 54 55 56 57 58 59 60 61 62 63 64 65 66 67 68 69 70  
	   EndIf 
	   
	   Do While nPos > 0 
         nField ++ 
         xBuffer := substr(xBuffer,nPos+1)
	      nPos    := At(';', xBuffer)
         If nPos == 0  // ultima coluna 70 e tb eh a coluna do salario 
	         aImpSRA[nReg,nField] := Val(SubStr(xBuffer,nPos+1)) 
         ElseIf nField == 54 .Or. (nField > 63 .And. nField < 68)
            aImpSRA[nReg,nField] := Val(SubStr(xBuffer,1,nPos-1)) 
         ElseIf nField == 26 // CIC
            cCIC := SubStr(xBuffer,1,nPos-1) 
            cCIC := StrTran(cCIC,".","")
            cCIC := StrTran(cCIC,"-","") 
            aImpSRA[nReg,nField] := cCIC
        ElseIf nField == 31
            cPIS := SubStr(xBuffer,1,nPos-1)
            cPIS := STRTRAN(cPIS,".","")
            aImpSRA[nReg,nField] := cPIS
        ElseIf nField == 36
            cCTPS := SubStr(xBuffer,1,nPos-1)
            cCTPS := STRTRAN(cCTPS,"/","")
            aImpSRA[nReg,nField] := cCTPS   
        Else 
            aImpSRA[nReg,nField] := SubStr(xBuffer,1,nPos-1)        
        EndIf 
      EndDo 
	   Exit
	 EndIf  
   */
    // Rotina apenas para atualizar as demissões
    Do While nPos > 0 
        nField ++ 
        xBuffer := substr(xBuffer,nPos+1)
        nPos    := At(';', xBuffer)
        If nPos == 0  
            aImpSRA[nReg,nField] := CToD(SubStr(xBuffer,nPos+1))
        ElseiF nField == 2 
            aImpSRA[nReg,nField] := StrZero(Val(SubStr(xBuffer,1,nPos-1)),6,0) 
        Else 
            aImpSRA[nReg,nField] := SubStr(xBuffer,1,nPos-1)        
        EndIf 
    EndDo

    // SE NAO FOR FIM DE ARQUIVO LEITURA DA PROXIMA LINHA
	 If FimPos > 0
	    cBuffer  := Space(nTamLin)                    // ALOCA BUFFER
	    nFilePos += FimPos + 1                         // POSICIONA ARQUIVO APÓS O ULTIMO EOL ENCONTRADO
	    nFilePos := FSEEK(nHdl, nFilePos, 0)           // POSICIONA PONTEIRO DO ARQUIVO
	    lRead    := fRead(nHdl,@cBuffer,nTamLin)       // LE OS CARACTERES DO ARQUIVO
	    FimPos   := AT(cEOL, cBuffer)                  // PROCURA O PRIMEIRO FINAL DE LINHA 
	 Else
	   xBuffer := Subs(cBuffer,1) 
	   nPos    := At(';', xBuffer)
      If nPos == 5
	      nReg ++  
	      nField := 1	
	      Aadd(aImpSRA,{ SubStr(xBuffer,1,nPos-1),"","" } )
           //                      1             2  3  
	   EndIf 
	   
	   Do While nPos > 0 
         nField ++ 
         xBuffer := substr(xBuffer,nPos+1)
	      nPos    := At(';', xBuffer)
         If nPos == 0 
	         aImpSRA[nReg,nField] := CToD(SubStr(xBuffer,nPos+1)) 
         ElseiF nField == 2 
            aImpSRA[nReg,nField] := StrZero(Val(SubStr(xBuffer,1,nPos-1)),6,0)
         Else   
            aImpSRA[nReg,nField] := SubStr(xBuffer,1,nPos-1)     
         EndIf 
      EndDo 
	   Exit
	 EndIf

    // incrementa a regua de processamento
    IncProc( "Gerando Importacao ......................" )       
    /*
    If nReg >= 100
       Aviso(Substr( cUsuario ,7,13), "Foram copiados "+StrZero(nReg,6)+" pro vetor aImpSRA.",{"ok"})
    EndIf
    */
EndDo

If nReg > 1         
   nImporta := IncInvSRA(aImpSRA)
EndIf
           
if nImporta > 0  // registros foram importados
	Aviso(Substr( cUsuario ,7,13), "Foram Importados "+StrZero(nImporta,6)+" de registros para o Cadastro de Funcionarios - SRA.",{"ok"})
Else      
    Aviso(Substr( cUsuario ,7,13), "ATENcaO: Registros de dados dos Funcionarios NaO Foram Importados para a tabela SRA.",{"ok"})
endif    

Return

/*

?
Funo    IncInvSRA  Autor  Reiner Trennepohl Data       04/07/21 
?
Descrio  Inicializa variaveis e matriz para validao na funo     
           RunCntSRA()       									      
?
Uso        Programa principal                                         
?

*/

Static Function IncInvSRA(aImpSRA)
  
  nEnqto := 1
  cTipo  := Space(2)
    
  dbSelectArea("SRA")
  dbSetOrder(1)      // FILIAL + MATRICULA + NOME
  Do While nEnqto < len(aImpSRA) 

      /* SOMENTE PARA IMPORTACAO SRA
      RecLock("SRA",.T.) 
         SRA->RA_FILIAL  := aImpSRA[nEnqto, 01]
         SRA->RA_MAT	  := StrZero(Val(aImpSRA[nEnqto, 02]),6,0)
         SRA->RA_NOME    := aImpSRA[nEnqto, 03]
         SRA->RA_NOMECMP := aImpSRA[nEnqto, 03]
         SRA->RA_CEP	  := aImpSRA[nEnqto, 04]
         SRA->RA_LOGRTP  := aImpSRA[nEnqto, 05]
         SRA->RA_ENDEREC := aImpSRA[nEnqto, 05]+" "+aImpSRA[nEnqto, 06]+","+aImpSRA[nEnqto, 07]
         SRA->RA_LOGRDSC := aImpSRA[nEnqto, 06]	
         SRA->RA_NUMENDE := aImpSRA[nEnqto, 07]	
         SRA->RA_COMPLEM := aImpSRA[nEnqto, 08]
         SRA->RA_BAIRRO  := aImpSRA[nEnqto, 09]	
         SRA->RA_CODMUN  := aImpSRA[nEnqto, 10]
         SRA->RA_MUNICIP := aImpSRA[nEnqto, 11]
         SRA->RA_ESTADO  := aImpSRA[nEnqto, 12]	
         SRA->RA_DDDFONE := aImpSRA[nEnqto, 13]
         SRA->RA_TELEFON := aImpSRA[nEnqto, 14]	
         SRA->RA_DDDCELU := aImpSRA[nEnqto, 15]	
         SRA->RA_NUMCELU := aImpSRA[nEnqto, 16]	
         SRA->RA_EMAIL   := aImpSRA[nEnqto, 17]	
         SRA->RA_CPAISOR := Iif(aImpSRA[nEnqto, 18]<>"30","10","30")	
         SRA->RA_DATCHEG := CToD(aImpSRA[nEnqto, 19])
         SRA->RA_NASC    := CToD(aImpSRA[nEnqto, 20])	
         SRA->RA_CODMUNN := aImpSRA[nEnqto, 21]	
         SRA->RA_MUNNASC := aImpSRA[nEnqto, 22]	
         SRA->RA_NATURAL := aImpSRA[nEnqto, 23]	
         SRA->RA_ADMISSA := CToD(aImpSRA[nEnqto, 24])  
         SRA->RA_GRINRAI := SubStr(aImpSRA[nEnqto, 25],1,2)	
         SRA->RA_CIC	    := aImpSRA[nEnqto, 26]
         SRA->RA_RG	    := aImpSRA[nEnqto, 27]  
         SRA->RA_RGEXP   := aImpSRA[nEnqto, 28]
         SRA->RA_ORGEMRG := aImpSRA[nEnqto, 28]
         SRA->RA_RGUF    := aImpSRA[nEnqto, 29]  
         SRA->RA_DTRGEXP := CToD(aImpSRA[nEnqto, 30]) 
         SRA->RA_PIS	  := aImpSRA[nEnqto, 31]
         SRA->RA_NUMCP   := aImpSRA[nEnqto, 32] 
         SRA->RA_SERCP   := aImpSRA[nEnqto, 33]
         SRA->RA_DTCPEXP := CToD(aImpSRA[nEnqto, 34])	
         SRA->RA_UFCP    := aImpSRA[nEnqto, 35]  
         SRA->RA_TITULOE := aImpSRA[nEnqto, 36]  	 
         SRA->RA_ZONASEC := aImpSRA[nEnqto, 37]+" "+aImpSRA[nEnqto, 38]		
         SRA->RA_HABILIT := Substr(aImpSRA[nEnqto, 39],2,10) 
         SRA->RA_CATCNH  := aImpSRA[nEnqto, 40] 
         SRA->RA_DTVCCNH := CToD(aImpSRA[nEnqto, 41]) 
         SRA->RA_RESERVI := aImpSRA[nEnqto, 42]	
         SRA->RA_SEXO    := SubStr(aImpSRA[nEnqto, 43],1,1)
         Do Case
            Case aImpSRA[nEnqto, 44] == "Branco"	
               SRA->RA_RACACOR := "2"
            Case aImpSRA[nEnqto, 44] == "Pardo"  
               SRA->RA_RACACOR := "8"
            Case aImpSRA[nEnqto, 44] == "Negro"  
               SRA->RA_RACACOR := "4"
            Case aImpSRA[nEnqto, 44] == "Amarela" .Or. aImpSRA[nEnqto, 44] == "Amarelo"
               SRA->RA_RACACOR := "6" 
            Case Empty(aImpSRA[nEnqto, 44])
               SRA->RA_RACACOR := "9"
         EndCase                        	
         SRA->RA_ESTCIVI := SubStr(aImpSRA[nEnqto, 45],1,1)	 
         SRA->RA_MAE     := aImpSRA[nEnqto, 46] 
         SRA->RA_PAI	    := aImpSRA[nEnqto, 47]
         SRA->RA_SINDICA := aImpSRA[nEnqto, 48]	
         SRA->RA_VCTOEXP := CToD(aImpSRA[nEnqto, 49]) 
         SRA->RA_TIPOADM := Iif(SubStr(aImpSRA[nEnqto, 50],1,1) == "1", "9B","9A") 
         SRA->RA_REGISTR := aImpSRA[nEnqto, 51]	
         SRA->RA_TNOTRAB := aImpSRA[nEnqto, 52]	
         SRA->RA_CODFUNC := aImpSRA[nEnqto, 53]	
         SRA->RA_ANTEAUM := aImpSRA[nEnqto, 54]  // CAMPO NUMERICO
         SRA->RA_BCDEPSA := aImpSRA[nEnqto, 55]+aImpSRA[nEnqto, 56]		
         SRA->RA_CTDEPSA := aImpSRA[nEnqto, 57]+aImpSRA[nEnqto, 58]
         SRA->RA_VIEMRAI := aImpSRA[nEnqto, 59] 
         SRA->RA_CATEFD  := aImpSRA[nEnqto, 60]
         SRA->RA_OPCAO   := CToD(aImpSRA[nEnqto, 61])
         SRA->RA_TIPOPGT := SubStr(aImpSRA[nEnqto, 62],1,1)	
         SRA->RA_CATFUNC := SubStr(aImpSRA[nEnqto, 63],1,1)	
         SRA->RA_HRSMES  := aImpSRA[nEnqto, 64]	// NUMERICO
         SRA->RA_HRSEMAN := aImpSRA[nEnqto, 65]	// NUMERICO
         SRA->RA_HRSDIA  := aImpSRA[nEnqto, 66]	// NUMERICO	
         SRA->RA_PERCADT := aImpSRA[nEnqto, 67]	// NUMERICO   
         SRA->RA_DEPSF   := aImpSRA[nEnqto, 68]	
         SRA->RA_DEPIR   := aImpSRA[nEnqto, 69]
         SRA->RA_SALARIO := aImpSRA[nEnqto, 70]  // NUMERICO 
      MsUnLock()
      */  
      //  SOMENTE PARA ATUALIZACAO SRA (DT.DE3MISSÃO)
      cChaveSRA := aImpSRA[nEnqto, 01]+aImpSRA[nEnqto, 02]
      If dbSeek(cChaveSRA) 
         RecLock("SRA",.F.) 
            SRA->RA_DEMISSA :=  aImpSRA[nEnqto, 03]     
         MsUnLock()   
      EndIf         
      nEnqto ++     
  EndDo
       
Return(nEnqto-1)

/*/

?
Funo     MsgSelect Autor   Reiner Trennepohl      Data  02.01.2018 
?
          Selecioina arquivo a partir de um diretorio informado                     
                                                                                                          
?
ParametrosaItems = Vetor com os itens a mostrar                                 
                                                                                                          
?
Retorno   cValue = Valor a ser retornado (passa-se o default)                  
                                                                                                          
?


/*/
User function MsgSelSRA( aItems, aHeaders, cValue, cTitle )

local oDlg
do case
	case Valtype(cValue)="C"
		Nulo:=" "
	case Valtype(cValue)="D"
		Nulo:=dtoc(' /  /  ')
	case Valtype(vValue)="N"
		Nulo:=0
endcase


DEFAULT cTitle := "Selecione:"

//DEFINE DIALOG oDlg FROM 5,10 TO 24, 55 TITLE cTitle
DEFINE DIALOG oDlg FROM 5,10 TO 28, 75 TITLE cTitle

//@  1, 2 LISTBOX cValue ITEMS aItems SIZE 145, 95 OF oDlg ;
@  1, 2 LISTBOX cValue ITEMS aItems SIZE 200, 115 OF oDlg ;
ON dblClick (oDlg:End())

@ 14, 6 BUTTON "&OK" OF oDlg SIZE 40, 12 ;
ACTION oDlg:End() DEFAULT

@ 14, 14 BUTTON "&Cancela" OF oDlg SIZE 40, 12 ;
ACTION ( cValue := nulo, oDlg:End() )

ACTIVATE DIALOG oDlg CENTERED

return cValue
