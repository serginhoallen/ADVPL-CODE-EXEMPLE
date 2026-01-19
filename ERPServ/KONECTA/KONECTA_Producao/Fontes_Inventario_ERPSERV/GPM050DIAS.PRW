#INCLUDE "Protheus.ch"    
#include "topconn.ch"

*------------------------------------------*
//PE - ALTERANDO A QTD DE DIAS UTEI DE VT //
*------------------------------------------*
User Function GPM050DIAS()   

Local nDVT		:= 0 // Dias Uteis de VT
Local nDVTNU 	:= 0 // Dias nao uteis de VT
Local nVR	 	:= 0 // Dias nao uteis de VT

Private aRegs   := {}
Private cPerg 	:= Substr("GPMDIAS" + Space(10),1,10)
Private lBum_	:= .F.
Static _dPerIni
Static _dPerFim
Static _Periodo

If Empty(_dPerini)  
	
	aAdd(aRegs, {cPerg,"01","Data Inicial:"," " ," ","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	aAdd(aRegs, {cPerg,"02","Data Final  :"," " ," ","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	aAdd(aRegs, {cPerg,"03","Calcula BUM :"," " ," ","mv_ch3","N",01,0,0,"C","","mv_par03","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})

	ValidPerg(aRegs,cPerg) 

	Pergunte(cPerg,.T.) 
	
	_dPerIni := MV_PAR01
	_dPerFim := MV_PAR02
     
EndIf  

CalcDias_(_dPerIni,_dPerFim,@nDVT,@nDVTNU,@nVR) 
fPosReg("SR0",1,SRA->RA_FILIAL+SRA->RA_MAT)

nDiasVt := nDVT  // Dias Uteis de VT

If SR0->R0_QDNUTIL > 0       
	nDiasVtNUT 	:=  nDVTNU// Dias nao uteis de VT
Else
	nDiasVtNUT 	:=  0
EndIf

Return

*------------------------------*
//INICIANDO O CALCULO DE DIAS //
*------------------------------*
Static Function CalcDias_(dDtaIni,dDtaFim,nDVT,nDVTNU,nVlRefei)

Local dDtaIni_ := dDataDia_:= dDataDia	:= dDtaIni            

Local cFil    	:= If(xFilial("RCF")=="  ", xFilial("RCF"), SRA->RA_FILIAL  )            
Local lPerAfas	:= .T. // Proporcional ao Afastamento (.T./.F.)                           
Local nDia		:= 0                                                                      
Private aAfast 	:= {}

If cFil == "  " .Or. cFil == Nil         // uso for compartilhado
If(nPos 	:= Ascan( aPeriodo, { |X| X[1]+ X[2] == SRA->RA_TNOTRAB +  cSemana } ) )== 0
	If( nPos := Ascan( aPeriodo, { |X| X[1]+ X[2] == Space( TamSX3("RA_TNOTRAB")[1] ) +  cSemana } ) ) == 0
		If( nPos := Ascan( aPeriodo, { |X| X[1]+ X[2] == SRA->RA_TNOTRAB +  "  "} ) ) == 0
			nPos:= Ascan( aPeriodo, { |X| x[1]+ x[2] == Space( TamSX3("RA_TNOTRAB")[1] ) + "  " } )
		EndIf
	Endif	
	Endif 
Else
	If(nPos 	:= Ascan( aPeriodo, { |X| X[6]+X[1]+ X[2] == SRA->RA_FILIAL + SRA->RA_TNOTRAB +  cSemana } ) )== 0
		If( nPos := Ascan( aPeriodo, { |X| X[6]+X[1]+ X[2] == SRA->RA_FILIAL + Space( TamSX3("RA_TNOTRAB")[1] ) +  cSemana } ) ) == 0
			If( nPos := Ascan( aPeriodo, { |X| X[6]+X[1]+ X[2] == SRA->RA_FILIAL + SRA->RA_TNOTRAB +  "  "} ) ) == 0
				nPos:= Ascan( aPeriodo, { |X| X[6]+x[1]+ x[2] == SRA->RA_FILIAL + Space( TamSX3("RA_TNOTRAB")[1] ) + "  " } )
			EndIf
		Endif	
	Endif 
Endif 

If nPos > 0 
	aDados	:= aClone(aPeriodo[nPos,5])
                                                                
	If SRA->RA_ADMISSAO > dDtaIni
		dDtaIni_ := SRA->RA_ADMISSAO 
	EndIf          
	
	If (SRA->RA_XDTAAV) < dDtaFim .And. !Empty(SRA->RA_XDTAAV)
		dDtaFim := (SRA->RA_XDTAAV)
	eNDiF

	fRetAfas(dDataDia,dDtaFim , , , , @aAfast ) 
	
	For nDia := 1 To Len(aDados)
	
	    If aDados[nDia,1] < dDtaIni_
	       Loop
	    EndIf
	
		If aDados[nDia,1] > dDtaFim
		   Exit
		EnDif   
		                                                  
		nPos1 := ascan(aAfast,{|x| !Empty(x[4]) .and. dDtaIni_ >= x[3] .and. dDtaIni_ <= x[4]}  )
		If nPos1 == 0
			nPos1 := ascan(aAfast,{|x| Empty(x[4]) .and. dDtaIni_ >= x[3] .and. dDtaIni_ <= dDtaFim  })
		Endif 
	
		If  (  lPerAfas  .And.  nPos1 <= 0 ) .Or. (  !lPerAfas .And.  dDtaIni_ <= dDtaFim )

	    	nDVTNU 	 += If( (Alltrim( Upper(  Cdow( aDados[nDia,1] ))) == "SATURDAY" .OR. Alltrim( Upper(  Cdow( aDados[nDia,1] ))) == "SUNDAY"   ) .AND. ; 
		   				   aDados[nDia,3] == "1"      ,1,0 )
			
			nDVT   	 += If( ( Alltrim( Upper( Cdow( aDados[nDia,1] ))) != "SATURDAY" .and. Alltrim( Upper( Cdow( aDados[nDia,1] ))) != "SUNDAY" ) .AND. ;
						  aDados[nDia,3] == "1"    ,1 ,0 ) 
			
			nVlRefei += If( aDados[nDia,5] == "1"  ,1 ,0 ) 
			
		Endif
		 
		dDtaIni_  ++ 
		
	
	Next nFor	
Endif  

Return

*-----------------------------------------*
//PE - REGRAVANDO BENEFICIOS DO TIPO BUM //
*-----------------------------------------*

User Function GPM5001()

//Local aArea1 := GetArea() 
//Local cBum   := ""
Local lRet__ := .T.
//Local nValVt_:= 0 
//Private cPerg 	:= Substr("GPMDIAS" + Space(10),1,10)
//Pergunte(cPerg,.F.)
 
//cBum 	:= POSICIONE("SRN",1,xFILIAL("SRN") + SR0->R0_MEIO, "RN_XBUM")
//nValVt_ := POSICIONE("SRN",1,xFILIAL("SRN") + SR0->R0_MEIO, "RN_VUNIATU")

//If cBum == "1" .And. MV_PAR03 == 1
//	SR0->R0_QDIACAL := 1
//	SR0->R0_VALCAL  := nValVt_   
//ElseIf cBum == "1".And. MV_PAR03 == 2
//	SR0->R0_QDIACAL := 0
//	SR0->R0_VALCAL  := 0 
//EndIf


//VERIFICANDO SE O TIPO DE MEIO DE TRANSPORTE E DO TIPO BUM
//If cBum == "1"  
//	SR0->R0_XBUM	:= "1"
//Else
//	SR0->R0_XBUM	:= "0"
//EndIf

//RestArea(aArea1)
Return(lRet__)
