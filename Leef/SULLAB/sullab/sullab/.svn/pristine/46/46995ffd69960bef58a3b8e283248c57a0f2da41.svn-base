#INCLUDE "PROTHEUS.CH"               
#include "RWMAKE.ch"
#include "Colors.ch"
#include "Font.ch"
#Include "HBUTTON.CH"
#include "Topconn.ch"
#INCLUDE "AP5MAIL.CH"
#DEFINE CRLF Chr( 13)+Chr( 10)

User Function RasXml
Static aTpCT := {}
Static aFiles := {} // O array receberá os nomes dos arquivos e do diretório
Static aLista :={}
Static wnX
Static pCODIGO
Static nCount 
Static lFim
Static _kk_w
Static cAbMes := space(3)
Static cAno := space(4)
Local cMeses := "JANFEVMARABRMAIJUNJULAGOSETOUTNOVDEZ"
Local ncontames
Local nomepasta

Private TpRAS	 := GetNextAlias() //Alias Tabela Temporária

// // 533408
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010004460.xml')       8
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010007005.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010008547.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010014410.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010022368.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010024057.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010030187.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010030347.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010031069.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010031710.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010034316.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010036524.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010037951.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010040648.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010041642.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010041654.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010041776.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010042160.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010043012.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010043020.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010043127.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010045157.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010045265.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010046232.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010046233.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010046584.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010047551.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010048288.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010048696.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010048905.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010049876.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010050990.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010052125.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010052176.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010052241.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010052271.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010052764.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010053302.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010053388.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010053627.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010053987.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010054157.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010054182.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010054431.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010055458.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010055930.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010055990.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010056316.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010056762.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010057263.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010057553.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010057981.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010059105.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010059167.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010059537.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010060134.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010060390.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010061676.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010062844.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010062893.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010063398.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010063512.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010064036.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010064038.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010064110.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010064332.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010064396.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010064413.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010064999.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010065337.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010065610.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010065919.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010066383.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010066902.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010067468.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010067736.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010068236.xml')
// AADD(aLista,'G:\sistema\XML-NFE\mtz0010063422.xml')


// // 5334000
AADD(aLista,'G:\sistema\XML-NFE\mtz0010005498.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010008113.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010016464.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010018317.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010020339.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010020369.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010020955.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010023281.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010023290.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010024881.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010025027.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010031504.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010032162.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010032838.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010033224.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010034701.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010034724.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010034727.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010034728.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010034762.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010034985.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010035697.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010035910.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010036467.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010036623.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010036844.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010037104.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010037931.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010038513.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010038563.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010040748.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010040761.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010040884.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010040898.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010040899.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010041250.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010041283.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010042138.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010042151.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010042152.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010042971.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010043259.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010043264.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010043339.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010043811.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010044544.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010046234.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010046235.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010046259.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010046291.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010046293.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010046614.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010046718.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010046852.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010047223.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010048413.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010048585.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010048964.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010049534.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010050037.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010050091.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010050096.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010050272.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010051570.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010051591.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010051715.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010051792.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010051940.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010052008.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010052126.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010054242.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010054282.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010054283.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010054288.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010054289.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010054491.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010054541.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010055857.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010056248.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010056286.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010057625.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010057627.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010057628.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010057643.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010058050.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010059108.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010059109.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010059114.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010059466.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010059476.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010059488.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010059769.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010061095.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010061101.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010061105.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010061106.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010061110.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010061360.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010061535.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010061963.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010062207.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010062330.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010062421.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010062662.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010062713.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010063196.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010063275.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010063688.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010063737.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010063746.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010064084.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010064096.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010064103.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010064104.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010064105.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010064330.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010064394.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010064395.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010064474.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010064538.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010064568.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010065343.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010065355.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010065573.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010065675.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010065878.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010066421.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010066565.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010066714.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010066803.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010066872.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010067488.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010067501.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010067596.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010067699.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010067720.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010067804.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010067865.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010068419.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010068576.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010068599.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010068606.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010068681.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010068844.xml')
AADD(aLista,'G:\sistema\XML-NFE\mtz0010068845.xml')

cCodBar := Space(15)
cAno 	:= space(4)
DEFINE MSDIALOG _oPT00005 FROM  50, 050 TO 400,500 TITLE OemToAnsi('Busca produto em XML de Notas Fiscais de Saida') PIXEL	// "Movimenta‡„o Banc ria"
@ 003,005 Say OemToAnsi("Produto") Size 040,030
@ 003,060 Get cCodBar  Picture "@X"  Size 150,030
@ 014,005 Say OemToAnsi("Ano") Size 040,030
@ 014,060 Get cAno  Picture "9999"  Size 150,030
@ 135,110 Button OemToAnsi("Ok")  Size 036,016 Action (_oPT00005:End())
Activate Dialog _oPT00005 CENTERED
pCODIGO:=alltrim(cCodBar)
cAno:=alltrim(cAno)
aTpCT := {}
AADD(aTpCT,{ "NFISCAL" 		,"C", 9, 0 })
AADD(aTpCT,{ "DATANF"  		,"D", 8, 0 })
AADD(aTpCT,{ "CLIENTE"  	,"C", 40,0 })
AADD(aTpCT,{ "CNPJ"  		,"C", 14,0 })  
AADD(aTpCT,{ "CHAVE"		,"C", 44,0 })
AADD(aTpCT,{ "NOMEXML"		,"C", 200,0 })
AADD(aTpCT,{ "PRODUTO"		,"C", 15,0 })
AADD(aTpCT,{ "DESCRI"		,"C", 60,0 })
AADD(aTpCT,{ "QUANTI"		,"N", 5,0 })
AADD(aTpCT,{ "CFOP"			,"C", 4,0 })
AADD(aTpCT,{ "LOTE"			,"C", 20,0 })
AADD(aTpCT,{ "VALIDA"		,"D", 8,0 })

//cArqDBF0 := CriaTrab( aTpCT, .T. )
//cArqNTX0 := CriaTrab( NIL, .F. )
//Use &cArqDBF0 Alias "TpRAS" Exclusive New
//indregua("TpRAS",cArqNTX0,"NFISCAL",,,"Selecionando registros ...")
//SET INDEX TO &cArqNTX0

//-------------------
//Criação do objeto
//-------------------
If (Select(TpRAS) > 0)
    oTpRAS:Delete()
EndIf
oTpRAS := FWTemporaryTable():New( TpRAS, aTpCT )
oTpRAS:AddIndex("01", { "NFISCAL" } )	
oTpRAS:Create()	


//for ncontames:= 1 to 12 
//	cAbMes := subs(cMeses,((ncontames*3)-2),3)
	MsgAlert("Inciando o Processo em "+ cAbMes + "/"+ cAno)
	//nomepasta := "G:\sistema\XML-NFE\"+cAno+"\"+cAbMes+"\mtz*.XML"
	//aFiles := Directory(nomepasta, "D",nil,.F.,2)
	// nCount := Len( aFiles )
	nCount := len(aLista)
	wnX := 1
	lFim = .F.
//	MsAguarde({|lFim| LXMLRAS(@lFim)},"Processamento -> " + cAbMes + "/"+ cAno,"Aguarde a finalização do processamento...",.T.)
	MsAguarde({|lFim| LXMLRAS(@lFim)},"Processamento","Aguarde a finalização do processamento...",.T.)
// next ncontames	
Cconteudo:= "################## FINALIZANDO ##################"
_geralog("XMLRASTO",Cconteudo,"_abretxt")				
MsgAlert("Final do Processo -> Gravar Dbf !")
DbSelectarea(TpRAS)
_cArquivo := 'P'+pCODIGO+'.dbf'	
&("Copy to &_cArquivo VIA 'DBFCDXADS'")
TpRAS->(DbCloseArea())
MsgAlert("Saindo do Rastro XML !")
Return


Static Function LXMLRAS
Local nX
Local kk 
local _kk_w
While (wnX<=nCount)
	if (lFim)
		Return
	endif
	//cFile := "G:\sistema\XML-NFE\"+cAno+"\"+cAbMes+"\"+aFiles[wnX,1]
	cFile := aLista[wnX]
	Cconteudo:= "Abrindo  ->"+cFile+ " wnX = " + str(wnX,5)
	_geralog("XMLRASTO",Cconteudo,"_abretxt")				
	Private nHdl    := fOpen(cFile,0)
	If nHdl == -1
//		MsProcTxt(" Problema com "+ trim(aFiles[wnX,1]))
		MsProcTxt(" Problema com "+ trim(aLista[wnX]))
		Cconteudo:= "***** ERRO ***** AO Abrir   ->"+cFile+ " wnX = " + str(wnX,5)
		_geralog("XMLRASTO",Cconteudo,"_abretxt")				
		wnX++
		MsProcTxt("ERRO AO Abrir XML ")
		loop
	Endif
	nTamFile := fSeek(nHdl,0,2)
	fSeek(nHdl,0,0)
	cBuffer  := Space(nTamFile)                // Variavel para criacao da linha do registro para leitura
	nBtLidos := fRead(nHdl,@cBuffer,nTamFile)  // Leitura  do arquivo XML
	fClose(nHdl)
	cAviso := ""
	cErro  := "" 
	cTipoXML := ""
	cArqxml := cBuffer
	cBuffer := StrTran(cBuffer,"nm:","") //retira o 'nm:' do cbuffer. variavel que armazena a leitura do xml - david j g paiva 01/02/16
//	MsProcTxt(left(aFiles[wnX,1],15) + ' Arq->' + str(wnX,5))
	MsProcTxt(left(aLista[wnX],15) + ' Arq->' + str(wnX,5))
	oNfe := XmlParser(cBuffer,"_",@cAviso,@cErro)
	If &("Type('oNFe:_procEventoNFe')<> 'U'")
		wnX++
		MsProcTxt("ERRO AO Abrir XML ")
		loop
	endif
	Private oNF
	Private oNFChv
	If &("Type('oNFe:_NfeProc')<> 'U'")
		oNF 	:= oNFe:_NFeProc:_NFe
		oNFChv	:= oNFe:_NFeProc:_protNFe
	Else
		oNF 	:= oNFe:_NFe
		oNFChv	:= oNFe:_NFe:_protNFe
	Endif
	Private oEmitente  := oNF:_InfNfe:_Emit
	Private oIdent     := oNF:_InfNfe:_IDE
	Private oDestino   := oNF:_InfNfe:_Dest
	Private oDet       := oNF:_InfNfe:_Det
	Private cChvNfe    := oNFChv:_INFPROT:_CHNFE:TEXT
	Private oMed       := nil
	oDet := IIf(ValType(oDet)=="O",{oDet},oDet)
	cCgc := AllTrim(IIf(&("Type('oDestino:_CPF')=='U'"),oDestino:_CNPJ:TEXT,oDestino:_CPF:TEXT))
	cNomCli := AllTrim(IIf(&("Type('oDestino:_xNOME')=='U'"),"XML SEM NOME CLIENTE",oDestino:_xNOME:TEXT))
	cNNFE 	:= OIdent:_nNF:TEXT
	if &("Type('OIdent:_dhEmi')<> 'U'")
		cData:=Alltrim(OIdent:_dhEmi:TEXT)
		dData:=CTOD(Substr(cData,9,2)+'/'+Substr(cData,6,2)+'/'+left(cData,4))
	elseif &("Type('OIdent:_dEmi')<> 'U'")
		cData:=Alltrim(OIdent:_dEmi:TEXT)
		dData:=CTOD(Substr(cData,9,2)+'/'+Substr(cData,6,2)+'/'+left(cData,4))
	endif
	aPedIte:={}
	For nX := 1 To Len(oDet)
		cProduto:=AllTrim(oDet[nX]:_Prod:_cProd:TEXT)
		cDesXML := oDet[nX]:_Prod:_xProd:TEXT
		QTD 	:= val(oDet[nX]:_Prod:_qCom:TEXT)
		oMed 	:= nil
		oMed 	:= IIf(&("Type('oDet[' + alltrim(str(nX,3)) +']:_Prod:_Med')<>'U'"),oDet[nX]:_Prod:_Med,oMed)
//		if !(ValType(oMed)=="O")
//			oMed := IIf(Type("oDet[" + alltrim(str(nX,3)) +"]:_Prod:_rastro")<>"U",oDet[nX]:_Prod:_rastro,oMed)
//		endif
		oMed := IIf(&("ValType(oMed)=='O'"),{oMed},oMed)
		if cProduto=pCODIGO
			If &("Type('oMed')<>'U'")
				For kk:= 1 to len(oMed)
					cLote:=oMed[kk]:_nLote:TEXT
					dValida:=ctod(right(oMed[kk]:_dVal:TEXT,2)+"/"+subs(oMed[kk]:_dVal:TEXT,6,2)+"/"+left(oMed[kk]:_dVal:TEXT,4))
					// QTD 	:= val(oDet[nX]:_Prod:_qCom:TEXT)
					QTD 	:= Val(oMed[kk]:_qLote:TEXT)					

					AAdd(aPedIte,{;
					cProduto,;
					cDesXML,;
					QTD,;
					oDet[nX]:_Prod:_CFOP:TEXT,;
					cLote,;
					dValida})
				next kk	
			else 	
					AAdd(aPedIte,{;
					cProduto,;
					cDesXML,;
					QTD,;
					oDet[nX]:_Prod:_CFOP:TEXT,;
					"SEMLOTE",;
					ctod("  /  /  ")})
			endif
			
		endif
	Next nX
	if len(aPedIte)>0
		For kk:= 1 to len(aPedIte)
			Cconteudo:= "Grava no Dbf  nf-e->" + cNNFE + '  Emiss->' + cData + ' Item ' + aPedIte[kk,1] + ' lote ' + aPedIte[kk,5]
			_geralog("XMLRASTO",Cconteudo,"_abretxt")				
			DbSelectarea(TpRAS)
			(TpRAS)->(DBAppend()) //RECLOCK( "TpRAS", .T. )
			(TpRAS)->NFISCAL	:= cNNFE
			(TpRAS)->DATANF 	:= dData 
			(TpRAS)->CLIENTE	:= cNomCli  
			(TpRAS)->CNPJ  	:= cCgc
			(TpRAS)->CHAVE	:= cChvNfe
//			TpRAS->NOMEXML	:= trim(aFiles[wnX,1])
			(TpRAS)->NOMEXML	:= trim(aLista[wnX])
			(TpRAS)->PRODUTO	:= aPedIte[kk,1] 
			(TpRAS)->DESCRI	:= aPedIte[kk,2] 
			(TpRAS)->QUANTI	:= aPedIte[kk,3] 
			(TpRAS)->CFOP		:= aPedIte[kk,4] 
			(TpRAS)->LOTE		:= aPedIte[kk,5] 
			(TpRAS)->VALIDA	:= aPedIte[kk,6] 
			(TpRAS)->(DBCommit()) //MSUNLOCK()
		Next kk	 
	endif
	wnX++
Enddo
return


 static Function _geralog(_C_tipo,_Cconteudo,_lvarret)
 Local _Dec_Grv 	:= Upper(alltrim(IIf(ValType(_C_tipo)=="U","Ixml_G",_C_tipo)) + ".TXT")
 Local _Dir_Grv  := "C:\TEMP"
 Local _Arq_Grv  := _Dir_Grv + "\" + _Dec_Grv
 if valtype(_Cconteudo) == "U"
    MsgInfo( "Falta parametro com conteudo para Gravar no log" )
    Return
 elseif len(alltrim(_Cconteudo))<=0
    MsgInfo( "Falta Dados no conteudo para Gravar no log" )
    Return
 endif
 If File(_Arq_Grv)
    hdl := FOpen(_Arq_Grv, 1)
    FSeek(hdl,0,2)
 Else
 	if ! ExistDir(_Dir_Grv)  
        nRet := MakeDir( _Dir_Grv)
        if nRet != 0
           MsgInfo( "Não foi possível criar o diretório "+_Dir_Grv+" . Erro: " + cValToChar( FError() ) )
           Return
        endif
    	endif     
     hdl := FCreate(_Arq_Grv, 0)
 Endif
 FWrite(hdl,_Cconteudo+CRLF)
 FClose(hdl)
 if valtype(_lvarret) <> "U"
 	&_lvarret := .T.
 endif	
 Return
 
 