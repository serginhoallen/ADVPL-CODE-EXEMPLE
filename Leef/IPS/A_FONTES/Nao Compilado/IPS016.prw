#Include "RwMake.ch"  
#INCLUDE "MSOLE.CH"

//FSWord  -  Duplicatas a receber -Paola - 20/06/03
//Descricao - Impressao duplicatas a receber


user Function DMP121()

Local oDlg		    := NIL
Local oWord			:= NIL
Local nX			:= 0
Local cAcessaSE1    := &( " { || " + ChkRH( "DMP121" , "SE1" , "1" ) + " } " )
Private	cPerg		:= "DMP120"
Private aInfo		:= {}
Private aCampos		:= {}
Private aExtenso    := ""
Private Ainfo01      := ""
Private Ainfo02      := ""
Private Ainfo03      := ""
Private nSaldo       :=0  
Pergunte(cPerg,.F.)

@ 096,042 TO 323,505 DIALOG oDlg TITLE "Titulos a Receber"
@ 008,010 TO 084,222
@ 018,020 SAY ""
@ 030,020 SAY ""
@ 095,042 BMPBUTTON TYPE 5 					   ACTION Pergunte(cPerg,.T.)
@ 095,072 BUTTON "Imprime"          SIZE 55,13 ACTION fword_imp(1)
@ 095,130 BUTTON "Variaveis"        SIZE 55,13 ACTION fword_imp(2)
@ 095,187 BMPBUTTON TYPE 2 ACTION Close(oDlg)
ACTIVATE MSDIALOG oDlg Centered

Return( NIL )

Static Function fWord_Imp(nTipoVar)

cArqWord := AllTrim( Mv_Par09 )

Setprvt("PRXFAT ,NumFat,_nCti,_n")
PrxFAT:=  ""
NUMFAT := " "
acols  := {} //Gaurda os CTI
aCti   := {} // Gaurda dados das baixas dos CTI
aFat   := {} // Guarda baixas das faturas

dbSelectArea("SE1")
dbSetOrder(1)
dbSeek(Xfilial()+mv_par03 + mv_par01 ,.T.)

If Found()
	While !Eof() .And. E1_Prefixo $ Mv_Par03 
		acols  := {}
		aCamcab  :={}
		If  E1_NUM >= mv_par01 .and. E1_NUM <= mv_par02
			
			If E1_parcela >= mv_par04 .and. E1_PARCELA <= mv_par05
				
				If E1_FATURA == "NOTFAT" .AND. !E1_TIPO $ "-"
					//Verificando conhecimentos da fatura
					aCols:={}
					walias     := Alias()
					wordem     := indexord()
					wrecord    := recno()
					cNumCo     := ""
					cNum:=Se1->e1_Prefixo + Se1->e1_Num
					DbSelectArea("SE1")
					DBORDERNICKNAME("FATPREF")
					CP:=INDEXORD()
					cIndDolar:= 0
					DbSeek(Xfilial("SE1") + cNum,.F.)
					Do While !Eof() .And. Se1->e1_FatPref + Se1->e1_Fatura == cNum                             //for i:= 1 to  1            2           3              4              5               6           7                 8           9             10
						If !empty(se1->e1_numsdim) //08/11/04
							aadd(acols,{SE1->E1_NUMSDIM,SE1->E1_MOEDA2,SE1->E1_VLDOLAR,Se1->e1_Valor,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_CLIENTE,SE1->E1_LOJA})
		                    cNumCo  := Alltrim(cNumCo)+Se1->e1_Numsdim
	                    Else
       						aadd(acols,{SE1->E1_NUM,SE1->E1_MOEDA2,SE1->E1_VLDOLAR,Se1->e1_Valor,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_CLIENTE,SE1->E1_LOJA})
							cNumCo  := Alltrim(cNumCo)+Se1->e1_Num
	                   Endif 						

						
						cIndDolar:= Se1->e1_Moeda2
						DbSelectArea("SE1")
						DbSkip()
					Enddo
					DbSelectArea("SE1")
					DbSetOrder(WOrdem)
					DbGoto(Wrecord)
				Endif
				
				// Encontrar baixas de titulos que geraram faturas
				aCti:={}
				FOR I:= 1 TO LEN(acols)
					_nCti:=acols[i,5]+acols[i,6]+acols[i,7]+acols[i,8]+acols[i,9]+acols[i,10]
					DbSelectArea("SE5")
					DbsetOrder(7)
					DbSeek(Xfilial("SE5") + _nCti,.F.)
					Do While !Eof() .And. Se5->e5_Prefixo+Se5->e5_Numero+Se5->e5_parcela+Se5->e5_Tipo + Se5->e5_Clifor+ Se5->e5_Loja == _nCti
						If !Se5->e5_Motbx $ "FAT"
							aadd(aCti,{Se5->e5_documen,Se5->e5_Valor})
						Endif
						DbSelectArea("SE5")
						DbSkip()
					Enddo
				Next
				
				DbSelectArea("SE1")
				
				
				//Procura baixas da fatura no Se5-Movimento bancario
				aFat:={}
				Numfat:=Se1->e1_Prefixo+Se1->e1_Num+Se1->e1_Parcela+Se1->e1_tipo+Se1->e1_Cliente+Se1->e1_loja
				DbSelectArea("SE5")
				DbsetOrder(7)
				DbSeek(Xfilial("SE5") + NumFat,.F.)
				Do While !Eof() .And. Se5->e5_Prefixo+Se5->e5_Numero+Se5->e5_parcela+Se5->e5_Tipo + Se5->e5_Clifor+ Se5->e5_Loja == Numfat
					aadd(aFat,{Se5->e5_Documen,Se5->e5_Valor})
					DbSelectArea("SE5")
					DbSkip()
				Enddo
				
				DbSelectArea("SE1")
				
			
				DbSelectArea("SA6")
				DbSetOrder(1)
				DbSeek(Xfilial()+SE1->E1_PORTADO+SE1->E1_AGEDEP+SE1->E1_CONTA)
				
				DbSelectArea("SA1")
				DbSetOrder(1)
				DbSeek(Xfilial()+SE1->E1_CLIENTE+SE1->E1_LOJA)
				
				DbSelectArea("SE1")
				aExtenso:= Subs(RTRIM(SUBS(EXTENSO(SE1->E1_VALOR),1,100)) + REPLICATE("*",100),1,100)
				
                FOR I:= 1 TO LEN(acols)
                    aAdd( aCamCab, {'DP_CONHE'+StrZero(I,2)					,	ACOLS[I,1] , ""			                         	,	"ACOLS1"      } )  
                    aAdd( aCamCab, {'DP_TAXA'+StrZero(I,2)					,	ACOLS[I,2] , ""			        	                ,	"ACOLS1"      } )   
                    aAdd( aCamCab, {'DP_VALDOLAR'+StrZero(I,2)		    	,	ACOLS[I,3],"@E 999,999,999.99"                   , 	"ACOLS1"      } )                    
                    aAdd( aCamCab, {'DP_VALREAL'+StrZero(I,2)				,	ACOLS[I,4] , "@E 999,999,999.99"                 ,	"ACOLS1"      } )                                      
                Next()

                For I:=len(acols)+1 to 20
                        aAdd( aCamCab, {'DP_CONHE'+StrZero(I,2)					,	" ", ""			      	,	"ACOLS1"      } )  
                        aAdd( aCamCab, {'DP_TAXA'+StrZero(I,2)					,	" ", ""			         ,	"ACOLS1"      } )   
                        aAdd( aCamCab, {'DP_VALDOLAR'+StrZero(I,2)		    	,	" ", ""                   , 	"ACOLS1"      } )                    
                        aAdd( aCamCab, {'DP_VALREAL'+StrZero(I,2)				,	" " ,""                    ,	"ACOLS1"      } )                                      
                Next

	            // Emite baixas dos CTI
			  	FOR I:= 1 TO LEN(aCti)
                    aAdd( aCamCab, {'DP_CTI'+StrZero(I,2)					,	ACTI[I,1] , ""			        	,	"ACOLS2"      } )  
                    aAdd( aCamCab, {'DP_CTIA'+StrZero(I,2)					,	- ACTI[I,2] , "@E 999,999,999.99"			        	,	"ACOLS2"      } )   
                Next
                //Grava em branco
                For I:=len(acti)+1 to 7
                      aAdd( aCamCab, {'DP_CTI'+StrZero(I,2)		    			,	" " , ""			        	,	"ACOLS2"      } )  
                      aAdd( aCamCab, {'DP_CTIA'+StrZero(I,2)					,	" " , ""			        	,	"ACOLS2"      } )   
                Next

    		   // Emite baixas das Faturas
	    	   FOR I:= 1 TO LEN(aFat)
                    aAdd( aCamCab, {'DP_FAT' +StrZero(I,2)	,	Substr(aFat[I,1],4,10) , ""			        	,	"ACOLS3"      } )  
                    aAdd( aCamCab, {'DP_FATA'+StrZero(I,2)  ,	- aFat[I,2] , "@E 999,999,999.99"			        	,	"ACOLS3"      } )   
               Next()

               for I:=len(aFat)+1 to 7
                   aAdd( aCamCab, {'DP_FAT' +StrZero(I,2)	,	" " , ""			        	,	"ACOLS3"      } )  
                   aAdd( aCamCab, {'DP_FATA'+StrZero(I,2)  ,	" " , ""			        	,	"ACOLS3"      } )   
               Next
                  





			    aAdd( aCamCab, {'DP_NOME'					,	SA1->A1_NOME        , ""			        	,	"NOME"      } ) 
		        aAdd( aCamCab, {'DP_END'			        ,   SA1->A1_END		    , ""						,	"ENDERECO"  } ) 
		        aAdd( aCamCab, {'DP_MUN'					,	SA1->A1_MUN		    , ""						,	"MUNICIPIO" } ) 
		        aAdd( aCamCab, {'DP_CGC'					,	SA1->A1_CGC		    , ""						,	"CGC      " } ) 
		        aAdd( aCamCab, {'DP_CEP'					,	SA1->A1_CEP		    , ""						,	"CEP      " } ) 
         		aAdd( aCamCab, {'DP_EST'					,	SA1->A1_EST		    , ""						,	"ESTADO"    } ) 
		        aAdd( aCamCab, {'DP_INSCR'					,	SA1->A1_INSCR	    , ""						,	"INSCRICAO" } ) 
        		aAdd( aCamCab, {'DP_VALOR'		    	    ,	SE1->E1_VALOR	    , "@E 999,999,999.99"	    		,	"VALOR "    } ) 
	            aAdd( aCamCab, {'DP_EMISSAO'		 		,	SE1->E1_EMIS1	    , ""						,	"EMISSAO"   } ) 
        		aAdd( aCamCab, {'DP_VENCTO'			        ,	SE1->E1_VENCTO	    , ""						,	"VENCTO "   } ) 
        		aAdd( aCamCab, {'DP_NUM'			        ,	SE1->E1_NUM  	    , ""						,	"NUMERO "   } )
                aAdd( aCamCab, {'DP_EXTENSO'			    ,	aExtenso     	    , ""						,	"EXTENSO"   } )	
                aAdd( aCamCab, {'DP_SALDO'     			    ,	SE1->E1_SALDO 	    , "@E 999,999,999.99"		,	"SALDO"   } )	
          
                //gera Word
              	U_FGeraW(1,2)

			EndIf

			
		Endif
		DBSELECTAREA("SE1")
		DBSETORDER(1)
		Dbskip()
		
	EndDo

EndIf




	Return(NIL)
	
