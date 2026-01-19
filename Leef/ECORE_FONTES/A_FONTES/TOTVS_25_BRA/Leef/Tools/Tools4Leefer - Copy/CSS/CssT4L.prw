	
User Function GET4LCSS(cVarMcro)
   Local  cStyle3   :=' QPushButton {background-repeat: none; margin: 0px; '+;
		'           border-style: solid;'+;
		' 		  border-width: 1px;'+;
		' 		  border: 1px solid #287308;'+;
		' 		  border-radius: 7px;'+;
		' 		  border-color: #287308;'+;
		' 		  font: bold 10px Arial;'+;
		' 		  padding: 1px; }'+;
		' QPushButton:pressed { background-color: #8cd138;border-style: inset;}'+;
		' QFrame{ border-style:solid; border-radius:7px; border-width:1px; border-color:#000000; background-color:#7fde5f; }'+;
		' QStatusBar {background-color:#55a931;background-repeat: none;}'+;
		' QDialog { background-repeat: none; background-color: #55a931;}'

	Local cCssBlue2:="QPushButtonn {"
	cCssBlue2+="	-moz-box-shadow:inset -1px 1px 3px 2px #ffffff;"
	cCssBlue2+="	-webkit-box-shadow:inset -1px 1px 3px 2px #ffffff;"
	cCssBlue2+="	box-shadow:inset -1px 1px 3px 2px #ffffff;"
	cCssBlue2+="	background:-webkit-gradient(linear, left top, left bottom, color-stop(0.05, #7892c2), color-stop(1, #476e9e));"
	cCssBlue2+="	background:-moz-linear-gradient(top, #7892c2 5%, #476e9e 100%);"
	cCssBlue2+="	background:-webkit-linear-gradient(top, #7892c2 5%, #476e9e 100%);"
	cCssBlue2+="	background:-o-linear-gradient(top, #7892c2 5%, #476e9e 100%);"
	cCssBlue2+="	background:-ms-linear-gradient(top, #7892c2 5%, #476e9e 100%);"
	cCssBlue2+="	background:linear-gradient(to bottom, #7892c2 5%, #476e9e 100%);"
	cCssBlue2+="	filter:progid:DXImageTransform.Microsoft.gradient(startColorstr='#7892c2', endColorstr='#476e9e',GradientType=0);"
	cCssBlue2+="	background-color:#7892c2;"
	cCssBlue2+="	-webkit-border-radius:10px;"
	cCssBlue2+="	-moz-border-radius:10px;"
	cCssBlue2+="	border-radius:10px;"
	cCssBlue2+="	border:1px solid #4e6096;"
	cCssBlue2+="	display:inline-block;"
	cCssBlue2+="	cursor:pointer;"
	cCssBlue2+="	color:#ffffff;"
	cCssBlue2+="	font-family:Arial;"
	cCssBlue2+="	font-size:15px;"
	cCssBlue2+="	font-weight:bold;"
	cCssBlue2+="	padding:6px 24px;"
	cCssBlue2+="	text-decoration:none;"
	cCssBlue2+="	text-shadow:-2px 3px 0px #283966;"
	cCssBlue2+="}"
	cCssBlue2+="QPushButtonn:hover {"
	cCssBlue2+="	background:-webkit-gradient(linear, left top, left bottom, color-stop(0.05, #476e9e), color-stop(1, #7892c2));"
	cCssBlue2+="	background:-moz-linear-gradient(top, #476e9e 5%, #7892c2 100%);"
	cCssBlue2+="	background:-webkit-linear-gradient(top, #476e9e 5%, #7892c2 100%);"
	cCssBlue2+="	background:-o-linear-gradient(top, #476e9e 5%, #7892c2 100%);"
	cCssBlue2+="	background:-ms-linear-gradient(top, #476e9e 5%, #7892c2 100%);"
	cCssBlue2+="	background:linear-gradient(to bottom, #476e9e 5%, #7892c2 100%);"
	cCssBlue2+="	filter:progid:DXImageTransform.Microsoft.gradient(startColorstr='#476e9e', endColorstr='#7892c2',GradientType=0);"
	cCssBlue2+="	background-color:#476e9e;"
	cCssBlue2+="}"

	Local   BtnBlue := ''
	BtnBlue   :="QPushButtonn { box-shadow:inset 1px 3px 4px 0px #bee2f9;"
	BtnBlue   +="	background:linear-gradient(to bottom, #63b8ee 5%, #468ccf 100%);"
	BtnBlue   +="	background-color:#63b8ee;"
	BtnBlue   +="	border-radius:6px;"
	BtnBlue   +="	border:1px solid #3866a3;"
	BtnBlue   +="	display:inline-block;"
	BtnBlue   +="	cursor:pointer;"
	BtnBlue   +="	color:#14396a;"
	BtnBlue   +="	font-family:Verdana;"
	BtnBlue   +="	font-size:15px;"
	BtnBlue   +="	font-weight:bold;"
	BtnBlue   +="	padding:8px 20px;"
	BtnBlue   +="	text-decoration:none;"
	BtnBlue   +="	text-shadow:2px 2px 0px #7cacde;"
	BtnBlue   +="}"
	BtnBlue   +="QPushButton:hover {background:linear-gradient(to bottom, #468ccf 5%, #63b8ee 100%);"
	BtnBlue   +="	background-color:#468ccf }"
	BtnBlue   +="QPushButton:active {"
	BtnBlue   +="	position:relative;"
	BtnBlue   +="	top:1px;"
	BtnBlue   +="}"
    Local cVarRet := &(cVarMcro)
    return(cVarRet)

