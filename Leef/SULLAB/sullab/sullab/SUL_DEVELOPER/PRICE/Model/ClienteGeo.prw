
#INCLUDE "TOTVS.CH"

class ClienteGeo

DATA cCliente  AS STRING
DATA cLoja     AS STRING
DATA cZoom     AS STRING
DATA cNomeArq  AS STRING
DATA cHtml     AS STRING
DATA cPath     AS STRING
DATA aCords    AS ARRAY

DATA nCenter   AS INTEGER

METHOD new() CONSTRUCTOR
METHOD getCords()
METHOD getAdress()  
METHOD createMap()
METHOD createFile()
METHOD showMaps()
METHOD RetLatLong()

endClass

METHOD new(cCliente,cLoja) class ClienteGeo

    ::cCliente := cCliente
    ::cLoja    := cLoja
    ::aCords   := {}
    ::cZoom    := ""
    ::nCenter  := 1
    ::cNomeArq := 'Pricing'
    ::cHtml    := ""
    ::cPath    := GetTempPath() + "locationcheckin.html"

Return 

METHOD getCords() class ClienteGeo
   Local lRet := .F.
   dbSelectArea('SA1')
   dbSetOrder(1)
   If dbSeek(xFilial('SA1')+::cCliente+::cLoja )
        ::aCords:= ::RetLatLong(SA1->A1_END,SA1->A1_COD_MUN,SA1->A1_EST,10)
        ::cZoom := TECGtZoom(SA1->A1_END,SA1->A1_COD_MUN,SA1->A1_EST)
   EndIf

   If !Empty(::aCords) .and. !Empty(::cZoom)
        lRet := .T.
   EndIf

Return lRet

METHOD createMap() class ClienteGeo
    Local lRet := .F.
    ::cHtml := TECHTMLMap(::cNomeArq, ::aCords, ::cZoom, ::nCenter)
    If !Empty(::cHtml)
        If ::createFile()
            lRet := .T.
        EndIf
    EndIf

Return lRet

METHOD createFile() class ClienteGeo

    Local nHandle := 0
    Local lCriou  := .F.
    Local nSleep := 1000

    nHandle := FCREATE(::cPath, 0)
    IF nHandle == -1
        MsgAlert("O Arquivo não foi criado: " + STR(FERROR()))
    Else
        lCriou := .T.
        FWrite(nHandle, ::cHtml)	
        FClose(nHandle)	
        SLEEP(nSleep)
    EndIf

Return lCriou

METHOD showMaps() class ClienteGeo

    Local aSize := FWGetDialogSize( oMainWnd )	
    Local oDlg  := Nil
    Local oMap  := Nil
    
    oDlg:= MsDialog():New( aSize[1], aSize[2], aSize[3], aSize[4], "Geo Localização", , , , nOr( WS_VISIBLE, WS_POPUP ), , , , , .T. , , , , .F. )
	oLayer := FWLayer():New() 
	oLayer:Init(oDlg,.F., .F.)
    oLayer:AddLine("L01",100,.T.)
	oLayer:AddCollumn( "Col01", 100, .F. , "L01"  )
    oLayer:AddWindow( "Col01", "EQP01", "GeoLocalizacao", 100, .F.,.F., , "L01" )
	
    oMap := oLayer:GetWinPanel( "Col01", "EQP01", "L01" )
    oTIBrowser:= TIBrowser():New(0,0,aSize[3], aSize[4],'http://www.totvs.com.br',oMap )
    
    oDlg:lEscClose := .T.  
    oDlg:Activate() 

Return

Method RetLatLong(cEndereco,cMunic,cEstado,nVezes) class ClienteGeo

    Local aCord	 := {}
    Local cAddress
    Local nI
    Local cJson
    Local oJson
    Local aLocs	 := {}
    Local nR		 := 1
    Local cShowLog := ""
    Local cLocais	 := ""
    Local cEnder	 := ""
    Local cLat		 := ""
    Local cLng		 := ""
    Local lOk        := .F.

    Default cEndereco := ""
    Default cMunic := ""
    Default cEstado := ""
    Default nVezes := 10

    cAddress  := StrTran(Alltrim(cEndereco), ' ','%20') + StrTran(Alltrim(cMunic), ' ','%20') + StrTran(Alltrim(cEstado), ' ','%20')

    For nI := 1 To nVezes
        cJson  := HttpGet( 'https://maps.googleapis.com/maps/api/geocode/json?address='+cAddress+'&key=AIzaSyAq1rHGtiAeDMheGii7cIGo5YX6S-RMSEU')
        If  "You have exceeded your daily request" $ cJson		
            Loop						
        Else
            FWJsonDeserialize(cJson ,@oJson)
            lOk := .T.
            Exit
        EndIf
    Next nI 
   
    If lOk .AND. VALTYPE(oJson:Results) == 'A' .AND. !EMPTY(oJson:Results)
        If Len(oJson:Results) == 1	
        aCord := {}          
        cLat  := AllTrim(Str(oJson:Results[1]:GEOMETRY:LOCATION:LAT))
        cLng  := AllTrim(Str(oJson:Results[1]:GEOMETRY:LOCATION:LNG))	   
        aAdd(aCord, cLat)
        aAdd(aCord, cLng)
        
        Else
        cEnder  := AllTrim(oJson:Results[nR]:FORMATTED_ADDRESS)
        cLat    := AllTrim(Str(oJson:Results[1]:GEOMETRY:LOCATION:LAT))
        cLng    := AllTrim(Str(oJson:Results[1]:GEOMETRY:LOCATION:LNG))
            
        For nR := 1 To Len(oJson:Results)
                aAdd(aLocs, {cEnder, cLat, cLng} )
        Next nR
        aCord := {"",""}
        EndIf
    Else
        aCord := {"",""}
    EndIf

Return aCord

