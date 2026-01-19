//{IX} ================================================================================
//{IX} 000014 = User Function CPZ020()
//{IX} ================================================================================
#include 'rwmake.ch'
///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±ºPrograma  ³CPZ020    ºAutor  ³Marcelo Tarasconi   º Data ³  17/05/2013 º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescricao ³Codigo Estruturado de Fornecedores                          º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³ MP10                                                       º±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/
User Function CPZ020(cNoVal)
   Local cAlias := GetArea()
   Local cCgc  := M->A2_CGC
   Local lCGCBase := .f.
   Local cCod  := M->A2_COD
   Local cLoja  := M->A2_LOJA
   Local cTipo := M->A2_TIPO 
//   Local nCont
   // fornecedor ja cadastrado nao pode ter a loja alterada...
   If !Inclui
      Return( cCod )  // Assis em 281220 2247
   EndIf
   // se informado cnpj (pessoa juridica)...
   if cTipo = 'X'
      cCod    := GetSxEnum( 'SA2' , 'A2_COD' )
      SA2->( dbSetOrder( 1 ) )
      While SA2->( dbSeek( xFilial( 'SA2' ) + cCod , .T. ) )
         cCod := Soma1( cCod )
      End
   else
      If Len( AllTrim( cCgc ) ) == 14
         M->A2_TIPO := 'J'
         SA2->( dbSetOrder( 3 ) )
         // verifico se existe cgc base para utilizar mesmo codigo...
         If SA2->( dbSeek( xFilial( 'SA2' ) + SubStr( cCgc, 1, 8 ), .T. ) ) .and.  left(SA2->A2_CGC,8) =  SubStr( cCgc, 1, 8 )
            lCGCBase := .t.
            M->A2_NOME  := SA2->A2_NOME
            M->A2_NREDUZ := SA2->A2_NREDUZ
            M->A2_HPAGE  := SA2->A2_HPAGE
            M->A2_NATUREZ := SA2->A2_NATUREZ
            M->A2_COND  := SA2->A2_COND
            M->A2_CONTA  := SA2->A2_CONTA
            cCod := SA2->A2_COD
         Else
            // caso contrario defino novo codigo, se ainda nao solicitou...
            If !__lSX8 .or. Empty( cCod ) //M->A2_COD )
               cCod    := GetSxEnum( 'SA2' , 'A2_COD' )
            EndIf
            SA2->( dbSetOrder( 1 ) )
            While SA2->( dbSeek( xFilial( 'SA2' ) + cCod, .T. ) )
               cCod := Soma1( cCod )
            End
         EndIf
         cLoja := Substr( cCgc, 9, 4 )
         //For nCont := 1 to Val( Substr( cCgc, 9, 4 ) )
         //   cLoja := Soma1( cLoja )
         //Next nCont
         // verifica se realmente nao existe o codigo + loja...
         SA2->( dbSetOrder( 1 ) )
         While SA2->( dbSeek( xFilial( 'SA2' ) + cCod + cLoja, .T. ) )
            If lCGCBase
               // se existe cgc base, mudo apenas a loja (este fornecedor ficara com a loja incorreta)...
               cLoja := Soma1( cLoja )
            Else
               //    caso contrario, devo definir um codigo que nao exista...
               While SA2->( dbSeek( xFilial( 'SA2' ) + cCod, .T. ) )
                  cCod := Soma1( cCod )
               End
            EndIf
         End
      Elseif Len( AllTrim( cCgc ) ) == 11
         M->A2_TIPO := "F"
         SA2->( dbSetOrder( 3 ) )
         // verifico se existe CPF base para utilizar mesmo codigo...
         If SA2->( dbSeek( xFilial( 'SA2' ) + cCgc, .T. ) )
            cCod    := SA2->A2_COD
         Else
            If Empty( cCod )//M->A2_COD )
               cCod    := GetSxEnum( 'SA2' , 'A2_COD' )
            EndIf
            SA2->( dbSetOrder( 1 ) )
            While SA2->( dbSeek( xFilial( 'SA2' ) + cCod ,.f. ) )
                cCod := Soma1( cCod )
            End
         EndIf
      endif   
   endif
   M->A2_COD     := cCod
   RestArea( cAlias )
Return( cCod  )  // era cCgc - machado 03/01/20 chamado 45959

User Function CPZA20()  // Função Chamado do gatilho do codigo para alimentar corretamente a Loja 
   Local cCgc  := M->A2_CGC
   Local cTipFR := M->A2_TIPO
   Local cCod  := M->A2_COD
   Local cLoja  := iif(!(Empty(M->A2_LOJA)),M->A2_LOJA,'0001')
   Local cAlias := GetArea()
   Local lCGCBase := .f.
   // fornecedor ja cadastrado nao pode ter a loja alterada...
   If !Inclui
      Return( cLoja )
   EndIf
   // se informado cnpj (pessoa juridica)...
   if cTipFR <> 'X'
      if cTipFR = 'J'
         cLoja :='0001'
         SA2->( dbSetOrder( 3 ) )
         If SA2->( dbSeek( xFilial( 'SA2' ) + SubStr( cCgc, 1, 8 ), .F. ) ) .and.  left(SA2->A2_CGC,8) =  SubStr( cCgc, 1, 8 )
            lCGCBase := .t.
            cLoja :=Substr( cCgc, 9, 4 )
         endif   
         /*
         For nCont := 1 to Val( Substr( cCgc, 9, 4 ) )
             cLoja := Soma1( cLoja )
         Next nCont
         */
         SA2->( dbSetOrder( 1 ) )
         if lCGCBase
            While  SA2->( dbSeek( xFilial( 'SA2' ) + cCod + cLoja, .T. ) )
               If lCGCBase
                  cLoja := Soma1( cLoja )
               endif
            end
         endif
      else   
         If Len( AllTrim( cCod ) ) > 0  .and.  Len( AllTrim( cCGC) ) > 0  
            cLoja := '0001'
            SA2->( dbSetOrder( 1 ) )
            While SA2->( dbSeek( xFilial( 'SA2' ) + cCod + cLoja, .f. ) )
               cLoja := Soma1( cLoja )
            End
         endif
      endif
   else   
      cLoja   := '0001'  
   endif   
   M->A2_LOJA    := cLoja
   RestArea( cAlias )
Return( cLoja )  




/*
User Function CPZ020A()

   Local cAlias := GetArea()
   Local cCod  := M->A2_COD
   if inclui
     if M->A2_TIPO = "X"
         If !__lSX8 .or. Empty( cCod ) //M->A2_COD )
            cCod    := GetSxEnum( 'SA2' )
         EndIf
         M->A2_COD     := cCod
      endif
   endif
   RestArea( cAlias )
   
Return(cCod)   

User Function CPZ020B()

   Local cAlias := GetArea()
   Local cLoja  := M->A2_LOJA
   if inclui
     if M->A2_TIPO = "X"
         cLoja   := '0000'  // modulo easy import control exige loja 01...
         M->A2_LOJA    := cLoja
      endif
   endif
   RestArea( cAlias )

Return(cLoja)   
*/
