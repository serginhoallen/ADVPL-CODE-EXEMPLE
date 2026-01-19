//{IX} ================================================================================
//{IX} 000004 = User Function MATA131
//{IX} ================================================================================
user function MATA131
   //Leef - Machado - 19/04/21 - CH 53959
   //Verifica integridade de relacionamento entre SC1 e SC8
   //corrige se necessario
   Local aParam     := PARAMIXB
   Local xRet       := .T.
   Local oObj       := ''
   Local cIdPonto   := ''
   Local cIdModel   := ''
   Local cOper
   If aParam <> NIL
      oObj       := aParam[1]
      cIdPonto   := aParam[2]
      cIdModel   := aParam[3]
      cOper      := oObj:GetOperation()    //Armazena o tipo de operação que está sendo efetuada.    
      If cIdPonto == 'MODELCOMMITTTS'
         //Após a gravação total do modelo e dentro da transação.
         //Retorno: Não espera retorno      
         //if MsgNoYes( 'Verificar Integridade SC1 x SC8 ?', 'MODELCOMMITTTS '+sc8->c8_num )
            sc8xsc1(sc8->c8_num)
         //endif
      EndIf
   EndIf
Return xRet
//**********************************************
static function sc8xsc1(pc8num)
   local c8area:=getarea()
   local filsc1:=xfilial("SC1")
   local filsc8:=xfilial("SC8")
   dbselectarea("SC8")
   dbsetorder(1)  // FILIAL+NUM
   dbseek(filsc8+pc8num)
   do while !eof() .and. sc8->c8_num==pc8num
      if !empty(sc8->c8_numsc)
	     dbselectarea("SC1")
		  dbsetorder(2) // filial+produto+num
		  dbseek(filsc1+sc8->c8_produto+sc8->c8_numsc)
		  if found()
		     if empty(sc1->c1_cotacao)
			     reclock("SC1",.f.)
			     sc1->c1_cotacao:=sc8->c8_num
			     if empty(sc1->c1_ident) .and. !empty(sc8->c8_ident)
			        sc1->c1_ident:=sc8->c8_ident
			     endif
			     msunlock()
			  endif
			  if !empty(sc1->c1_ident) .and. empty(sc8->c8_ident)
			     reclock("SC8",.f.)
	  	        sc8->c8_ident:=sc1->c1_ident
	      	  msunlock()
			  endif
        endif
     endif		
     dbselectarea("SC8")
	  dbskip()
   enddo
   restarea(c8area)   
return
//**********************************************
