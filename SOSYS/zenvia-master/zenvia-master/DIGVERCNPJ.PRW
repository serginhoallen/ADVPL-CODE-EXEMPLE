#include 'protheus.ch'  

// ##################################################################################################
// Sosys Business Insight                                                                          ##
// ----------------------------------------------------------------------------------------------- ##
// Fonte: DIGVERCNPJ.PRW                                                                           ##
// Tipo......: ( ) Programa  (X) Gatilho  ( ) Ponto de Entrada  	                                 ##
// ----------------------------------------------------------------------------------------------- ##
// Autor.....: Harald Hans LÃ¶schenkohl                                                            ##
// Data......: 19/02/2021                                                                          ##
// Objetivo..: Gatilho disparado no campo A2_CGC do Cadastro de Fornecedores.                      ##
//             Esse programa tem por finalidade de verificar se a operação do cadastro de Fornece- ##
//             dores é Inclusão de Fornecedor. Sendo inclusão, verifica se o Tipo de  Fornecedor é ##
//             A2_TIPO = X. Se for, pesquisa o último CGC cadastrado para o  fornecedor  extragei- ##
//             ros, acrescenta + 1  e calcula o dí­gito verificador para o CGC criado.              ##
// ##################################################################################################

User Function DIGVERCNPJ(pEstado, pCNPJ)

   Local cSql      := ""
   Local cCNPJ     := ""
   Local cNovoCNPJ := ""
   Local lValido   := .F.
   Local nContador := 0

   If !Inclui
      Return(pCNPJ)
   Endif

   If pEstado <> "EX"
      pCNPJ := ""
      Return(pCNPJ)
   Endif

   // Pesquisa o íultimo CNPJ de fornecedor extrageiro utilizado
   If Select("T_SA2") > 0
      T_SA2->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql := "SELECT TOP(1) A2_EST,"
   cSql += "              A2_CGC "
   cSql += "  FROM " + RetSqlName("SA2")
   cSql += " WHERE SUBSTRING(A2_CGC,01,08) = '00000000'"
   cSql += "   AND D_E_L_E_T_ = ''"
   cSql += " ORDER BY A2_CGC DESC      

   cSql := ChangeQuery( cSql )
   DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SA2", .T., .T. )

   If T_SA2->( EOF() )
      cCnpj := "000000000001"
   Else
      cCnpj := Strzero(INT(VAL(Substr(T_SA2->A2_CGC,01,12))) + 1, 12)
   Endif   

   // Calcula o dí­gito verificador e pesquisa na base se o CNPJ já existe.
   // Se existe, soma 1 ao CNPJ, recalcula dígito verificador e sai do laço até encontrar um CNPJ válido
   // Tenta achar um CNPJ válido até 100 X
   lValido := .F.
   
   WHILE !lValido

      nContador := nContador + 1

      If nContador >= 100
         cNovoCNPJ := ""
         Exit
      Endif   

      // Elabora novo CNPJ
      cNovoCNPJ := cCnpj + DV_CNPJ(cCNPJ)

      // Verifica se CNPJ já foi utilizado na Tabela SA2 - Cadastro de Fornecedores
      If Select("T_SA2") > 0
         T_SA2->( dbCloseArea() )
      EndIf

      cSql := ""
      cSql := "SELECT TOP(1) A2_EST,"
      cSql += "              A2_CGC "
      cSql += "  FROM " + RetSqlName("SA2")
      cSql += " WHERE A2_CGC  = '" + Alltrim(cNovoCNPJ) + "'"
      cSql += "   AND D_E_L_E_T_ = ''"

      cSql := ChangeQuery( cSql )
      DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SA2", .T., .T. )

      If T_SA2->( EOF() )
         lValido := .T.
      Else
         cCNPJ := Strzero(INT(VAL(cCNPJ)) + 1,12)
      Endif

   Enddo      
   
Return cNovoCNPJ

// ---------------------------------------------- //
// Dígito verificador de CNPJ                     //
// Recebe o CNPJ como string de 12 números        //
// Retorna os 2 digitos verificadores como string // 
// ---------------------------------------------- //
STATIC Function DV_CNPJ(cCNPJ)

   Local nI , nVL  
   Local nM1  := 5
   Local nM2  := 6
   Local nDV1 := 0
   Local nDV2 := 0

   // Calculo dos valores dos digitos baseado 
   // no fator multiplicativo de acordo com a posição
   // de cada dígito. 
   For nI := 1 to 12
	   nVL := val( substr(cCNPJ,nI,1) )
	   nDV1 += (  nVL * nM1 )
	   nDV2 += (  nVL * nM2 )
	
       nM1--           
	
       IF nM1 < 2 
  		  nM1 := 9
	   Endif
	
       nM2--           
	
       IF nM2 < 2 
		  nM2 := 9
	   Endif
   Next

   // Cálculo do primeiro dí­gito
   nDV1 := nDV1 % 11
   IF nDV1 < 2 
	  nDV1 := 0 
   Else
	  nDV1 := 11 - nDV1
   Endif

   // Cálculo do segundo dígito
   nDV2 += ( nDV1 * 2 )  
   nDV2 := nDV2 % 11
   IF nDV2 < 2 
	  nDV2 := 0 
   Else
	  nDV2 := 11 - nDV2
   Endif

   // Retorna os dí­gitos verificadores como String

Return chr(48+nDV1)+chr(48+nDV2)
