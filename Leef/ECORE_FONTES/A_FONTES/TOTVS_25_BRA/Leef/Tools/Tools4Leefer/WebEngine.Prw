        local oWebEngine
        private oWebChannel 
        // WebSocket (comunicacao AdvPL x JavaScript)
        oWebChannel := TWebChannel():New()
        oWebChannel:bJsToAdvpl := {|self,key,value| jsToAdvpl(self,key,value) } 
        oWebChannel:connect()
        
        // WebEngine (chromium embedded)
        oWebEngine := TWebEngine():New(oDlg,0,0,100,100,/*cUrl*/,oWebChannel:nPort)
        oWebEngine:Align := CONTROL_ALIGN_ALLCLIENT
        
        // WebComponent de teste
        oObjeto_da_classe_que_Constroi_Html_com_O_JS := ClassHtmlJS():Constructor()
        oWebEngine:navigate(;
            iif(oObjeto_da_classe_que_Constroi_Html_com_O_JS:GetOS()=="UNIX", "file://", "")+;
            oObjeto_da_classe_que_Constroi_Html_com_O_JS:mainHTML)
       
        // bLoadFinished sera disparado ao fim da carga da pagina
        // instanciando o bloco de codigo do componente, e tambem um customizado
        oWebEngine:bLoadFinished := {|webengine, url| oObjeto_da_classe_que_Constroi_Html_com_O_JS:OnInit(webengine, url),;
                                                      myLoadFinish(webengine, url) }


    oDlg:Activate("MAXIMIZED")
return

// Funcao customizada que sera disparada apos o termino da carga da pagina
static function myLoadFinish(oWebEngine, url)
    conout("-> myLoadFinish(): Termino da carga da pagina")
    conout("-> Class: " + GetClassName(oWebEngine))
    conout("-> URL: " + url)
    conout("-> TempDir: " + oNiverComp::tmp)
    conout("-> Websocket port: " + cValToChar(oWebChannel:nPort))

    // Executa um runJavaScript
    oWebEngine:runJavaScript("alert('RunJavaScript: Termino da carga da pagina');")
return

// Blocos de codigo recebidos via JavaScript
static function jsToAdvpl(self,key,value)
	conout("",;
		"jsToAdvpl->key: " + key,;
           	"jsToAdvpl->value: " + value)
    // ---------------------------------------------------------------
    // Insira aqui o tratamento para as mensagens vindas do JavaScript
    // ---------------------------------------------------------------
    Do Case 
        case key  == "<submit>" // [*Submit]
            aadd( aNiversLocal, StrTokArr(value, ",") )
            oNiverComp:set("aNivers", aNiversLocal, {|| showNiverItens()} )
    
        case key  == "<delItem>" // [*Delete_Item]
            nItem := val(value) // Indice da linha
            ADel( aNiversLocal, nItem )
            ASize( aNiversLocal, len(aNiversLocal)-1 )
            oNiverComp:set("aNivers", aNiversLocal, {|| showNiverItens()})
    EndCase
Return

// Exibe itens inseridos
static function showNiverItens()
    local i, person, niver
    local aNivers := oNiverComp:get("aNivers")
    local cNiverItens := ""

        // [*LoopCreation]
        for i := 1 to len(aNivers)
            person := aNivers[i,1]
            niver := aNivers[i,2]

            // Constroi a linha, ja com o botao para sua propria delecao 
            // [*Material_UI Lite]
            cNiverItens +=;
            "<div class='divLine'>"+;
                "<button onclick='twebchannel.jsToAdvpl('<delItem>'," +cValTochar(i)+ ")'>" +;
                    "&#128465;"  +;
                "</button> |"+;
                niver + " | " + person +;
            "</div>"              
        next i
    // "Injeta" itens no DIV HTML (Ajax)
    //oWebEngine:runJavaScript('niver_item.innerHTML="' +cNiverItens+ '"')
    oWebChannel:advplToJS("<niver-new>", cNiverItens)
return






// JS
<script>
 function adicionar()
 {
   //Recupera as informações do campo dos formulários
    var codigo = document.getElementById('codigo').value;
    var nome   = document.getElementById('nome').value;

    //Encontra o elemento tabela
    tabela = document.getElementById("tabela");

    //Inclui uma linha no elemento tabela <tr></tr>
    //informei -1 para criar a linha no final da tabela
    var linha   = tabela.insertRow(-1);

    //Adiciona dua coluna na linha criada <td></td> <td></td>
    var coluna1 = linha.insertCell(0);
    var coluna2 = linha.insertCell(1);

    //Inclui o valor do campo do formulário em sua respectiva coluna
    coluna1.innerHTML = codigo;
    coluna2.innerHTML = nome;
 }
</script>
