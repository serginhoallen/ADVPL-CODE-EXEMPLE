
#Include "Protheus.ch"
#INCLUDE "FWCOMMAND.CH"
#Include "TopConn.ch"


User function MT100LOK()   
Local lRet := .T.  
Local wObrigCC,wObrigIT:='2''


LOCAL nPosConta := aScan( aHeader, { |x| Alltrim(x[2]) == "D1_CONTA"   })
LOCAL nPosCC    := aScan( aHeader, { |x| Alltrim(x[2]) == "D1_CC"      })
LOCAL nPosICta  := aScan( aHeader, { |x| Alltrim(x[2]) == "D1_ITEMCTA" })   
LOCAL nPosItem  := aScan( aHeader, { |x| Alltrim(x[2]) == "D1_ITEM"    })  
 
//Verificar se os Centros de Custos e Itens contabeis  foram lançados
  
	 	//Verifica se a conta foi preenchida                                               ?
 		If Empty( aCols[n,nPosConta] )
			lRet := .T. 
            Return lRet
		Endif
 
        wObrigCC:=POSICIONE("CT1",1,XFILIAL("CT1")+aCols[n,nPosConta],"CT1_CCOBRG")
        wObrigIT:=POSICIONE("CT1",1,XFILIAL("CT1")+aCols[n,nPosConta],"CT1_ITOBRG")

        //////////   Valida CC a dÃ©dito    
        IF wObrigCC='1'
            IF  EMPTY(aCols[n,nPosCC ])
                ALERT('Centro de Custo Obrigatório para a Conta  '+aCols[n,nPosConta]  )
                lRet := .F.
                Return lRet
             Endif 
        Endif


        //////////   Valida Item ContÃ¡bil a DÃ©bito  
        IF  wObrigIT='1'
            IF  EMPTY(aCols[n,nPosICta ])
                ALERT('Item Contábil Obrigatório para a Conta  '+aCols[n,nPosConta]  )
                lRet := .F.
                Return lRet
            Endif 
        Endif
 
 
Return lRet
