 
#Include "Protheus.ch"
#INCLUDE "FWCOMMAND.CH"
#Include "TopConn.ch"

/*/f/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
<Descricao>	 : GRPAPEC - Ponto de Entrada para incluir no menu rotina (MATA103)
<Data>		 : 04/10/2022
<Parametros> : Nenhum
<Retorno>	 : Nenhum
<Processo>	 : COMFICA
<Tipo> (Menu,Trigger,Validacao,Ponto de Entrada,Genericas,Especificas ) : PE
<Autor>		 : Henrique Martins  /   Alterado Clarice Kun
<Obs>		 :
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
*/
 
 
 
 

User function  GRPAPEC()


	Local aEntCtb := PARAMIXB[1]
	Local lEntCtb := PARAMIXB[2]
	Local cTpDoc  := PARAMIXB[3]


	Local aRetApv := {}
	Local nPosCCR := Ascan(aHeader,{|x| allTrim(x[2]) == "C7_XCCRATE"})
	Local nPosCta := Ascan(aHeader,{|x| allTrim(x[2]) == "C7_CONTA"})

	Local nPosClas:= Ascan(aHeader,{|x| allTrim(x[2]) == "C7_XCODCLA"})
	Local nPosNum := Ascan(aHeader,{|x| allTrim(x[2]) == "C7_NUM"})
	Local nPosItem:= Ascan(aHeader,{|x| allTrim(x[2]) == "C7_ITEM"})
	Local nPosFil := Ascan(aHeader,{|x| allTrim(x[2]) == "C7_FILIAL"}) 

	Local _cQuery := "" 


 
   
	If FunName() == 'MATA121'     

		  If INCLUI
		  	 ABACKCOLSSCH := {}
		  EndIf
 

          //// * Retirado pois foi retirado do Centro de Custo e Passado para Classe Comfica   C7_XCODCLA
		  /*
	  

	        	  _cQuery += "SELECT DBL_GRUPO FROM " + RetSqlName("DBL") + " DBL  "
		          _cQuery += "WHERE DBL_CC = '"+alltrim(aCols[n][nPosCCR])+"' "
		          If alltrim(aCols[n][nPosCta]) == '411010010001'
		         	 _cQuery += "AND DBL_CONTA = '"+alltrim(aCols[n][nPosCta])+"' "
		          EndIf
		          _cQuery += "AND DBL_FILIAL = '01' AND D_E_L_E_T_ <> '*' "

		          TCQUERY _cQuery NEW ALIAS "DBLA"

		           If DBLA->(!Eof())

		              If IIF(INCLUI,LEN(ACPISCH) > 0,LEN(ABACKCOLSSCH) > 0)

				         Aadd(aRetApv,DBLA->DBL_GRUPO)
			           	Aadd(aRetApv,"01")

			          EndIf

		           EndIf

		          DBLA->(DbCloseArea())
 
           /////////////////////////////////////////////////////////////////////// 
 
           */



		          aRetApv:={}
		          Aadd(aRetApv,aCols[1,nPosClas])
	              Aadd(aRetApv,'01') 
 
  		  
        
Endif 
 
    
	 
Return aRetApv

  