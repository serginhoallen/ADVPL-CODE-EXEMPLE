#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"

User Function MyGetCss(cCSS) 
	
	Local cRet := ""
	
	Do Case
		Case cCSS == "STYLE0001"
			If GetRemoteType() == 5
				cRet := "input { color: #004b78; "+;
								" border-style: solid; "+;
								" border-width: 2px } "
			Else
				cRet := "QLineEdit {	color: #ffffff } "+;
						"QLineEdit {			border-style: solid } "+;
						"QLineEdit {			border-image: url(rpo:TafSmallApp_DarkBorderBlk.png) 6 6 6 6 stretch }"+;		
						"QLineEdit {			border-width: 6px }"+;
						"QLineEdit:hover { 		color: #ffffff } "+;
						"QLineEdit:hover { 		border-style: solid } "+;
						"QLineEdit:hover {		border-image: url(rpo:TafSmallApp_DarkBorderBlkOver.png) 6 6 6 6 stretch }"+;		
						"QLineEdit:hover {		border-width: 6px }"+;
						"QLineEdit:focus { 		color: #ffffff } "+;
						"QLineEdit:focus { 		border-style: solid } "+;
						"QLineEdit:focus {		border-image: url(rpo:TafSmallApp_DarkBorderBlkFocus.png) 6 6 6 6 stretch }"+;		
						"QLineEdit:focus {		border-width: 6px }"  
			EndIf 
			
		Case cCSS == "STYLE0002"
			If GetRemoteType() == 5
				cRet := "img { display:none; } "+;
						"input { border-width: 1px; "+;
							"border-style: solid; "+; 
							"border-color: #ced7de; "+;
							"border-radius: 5px 5px 5px 5px; "+;
							"background-color: #f7f7ff; "+;
							"background-image: url(rpo:button_2.png); "+;
							"color: #4e6195 }"
			Else
				cRet := "QPushButton {	color: #4e6195 } "+;
						"QPushButton { 			border-style: solid } "+;                           	
						"QPushButton {			border-image: url(rpo:TafSmallApp_DarkBorderBl.png) 9 9 9 9 stretch }"+;		
						"QPushButton {			border-width: 9px }"+;
						"QPushButton:hover { 	color: #000000 } "+;
						"QPushButton:hover { 	border-style: solid } "+;
						"QPushButton:hover {	border-image: url(rpo:TafSmallApp_DarkBorderBlFocus.png) 9 9 9 9 stretch }"+;		
						"QPushButton:hover {	border-width: 9px }"+;
						"QPushButton:focus { 	color: #000000 } "+;
						"QPushButton:focus { 	border-style: solid } "+;
						"QPushButton:focus {	border-image: url(rpo:TafSmallApp_DarkBorderBlFocus.png) 9 9 9 9 stretch }"+;		
						"QPushButton:focus {	border-width: 9px }"+;
						"QPushButton:pressed { 	color: #000000 } "+;
						"QPushButton:pressed { 	border-style: solid } "+;
						"QPushButton:pressed {	border-image: url(rpo:TafSmallApp_DarkBorderBlFocus.png) 9 9 9 9 stretch }"+;		
						"QPushButton:pressed {	border-width: 9px }" 
			EndIf
			
		Case cCSS == "STYLE_COMBOBOX"
			If GetRemoteType() == 5
				cRet := "{ border-width: 2px; "+;
							"border-style: solid; "+; 
							"border-color: #e6e6e6; "+;
							"border-radius: 5px 5px 5px 5px; "+;
							"background-repeat: repeat-y; "+;
							"background-image: url(rpo:TafSmallApp_SetaScroll.png); "+;
							"background-position: right; "+;
							"color: #000000; "+;
							"height: 26px }"
						
			Else
				cRet := "QComboBox{color:#000000;"+;
								" border-style:solid;"+;
								" border-width:9px;"+;
								" background-position:right;"+;
								" min-height:12px;"+;
								" padding-right:5px;"+;
								" border-image:url(rpo:cssComBobox.png) 9 9 17 9 stretch;}"+;
						"QComboBox::down-arrow{image:url(rpo:TafSmallApp_SetaScroll.png);}"+;
						"QComboBox:content{border-image:url(rpo:cssComBobox.png) 9 9 9 9 stretch}"+;
						"QComboBox::down-arrow:on{top:1px;left: 1px;}"+;
						"QComboBox::drop-down{subcontrol-origin:padding;"+;
								" subcontrol-position:top right;"+;
								" width:15px;"+;
								" border-left-width:1px;"+;
								" border-left-color:darkgray;"+;
								" border-left-style:solid;"+;
								" border-top-right-radius:3px;"+;
								" border-bottom-right-radius:3px;}"+;
						"QComboBox QListView{background-color:#fff;}" 
			EndIf  
			
		Case cCSS == "STYLE_BTN_COMFIRM"
			If GetRemoteType() == 5
				cRet := "img { display:none; } "+;
						"input { border-width: 1px; "+;
								"border-style: solid; "+; 
								"border-color: #aeaeae; "+;
								"border-radius: 5px 5px 5px 5px; "+;
								"color: #000000; "+;
								"background-image: url(rpo:button_confirm.png) }"
						
			Else
				cRet := "QPushButton {			color: #000000 } "+;
						"QPushButton { 			border-style: solid } "+;                           	
						"QPushButton {			border-image: url(rpo:TafSmallApp_cssBtnConfirm.png) 10 10 10 10 stretch }"+;		
						"QPushButton {			border-width: 10px }"+;
						"QPushButton:hover { 	color: #000000 } "+;
						"QPushButton:hover {	border-style: solid } "+;                           	
						"QPushButton:hover {	border-image: url(rpo:TafSmallApp_cssBtnConfirm.png) 10 10 10 10 stretch }"+;		
						"QPushButton:hover {	border-width: 10px }"+;
						"QPushButton:focus { 	color: #000000 } "+;
						"QPushButton:focus { 	border-style: solid } "+;
						"QPushButton:focus {	border-image: url(rpo:TafSmallApp_cssBtnConfirm.png) 10 10 10 10 stretch }"+;		
						"QPushButton:focus {	border-width: 10px }"
			EndIf    
			
		Case cCSS == "STYLE_BTN"
			If GetRemoteType() == 5
				cRet := "input { color: #FFFFFF; "+;
								"background-image: url(rpo:button_back3.png) }"  
								
			Else
				cRet := "QPushButton {			color: #FFFFFF } "+;
						"QPushButton { 			padding-top: 2px } "+;
						"QPushButton { 			border-style: solid } "+;                           	
						"QPushButton {			border-image: url(rpo:TafSmallApp_cssBtn.png) 15 15 15 15 stretch }"+;		
						"QPushButton {			border-width: 15px }"+;
						"QPushButton:hover { 	color: #FFFFFF } "+;
						"QPushButton:hover {	border-style: solid } "+;                           	
						"QPushButton:hover {	border-image: url(rpo:TafSmallApp_cssBtnOver.png) 15 15 15 15 stretch }"+;		
						"QPushButton:hover {	border-width: 15px }"+;
						"QPushButton:focus { 	color: #FFFFFF } "+;
						"QPushButton:focus { 	border-style: solid } "+;
						"QPushButton:focus {	border-image: url(rpo:TafSmallApp_cssBtnClick.png) 15 15 15 15 stretch }"+;		
						"QPushButton:focus {	border-width: 15px }"
			EndIf 
			
		Case cCSS == "STYLE_SUBMENU_BTN"
			If GetRemoteType() == 5
				cRet := "input { color: #264162; "+;
								"background-image: url(rpo:TafSmallApp_bg_submenu.png) }"  
								
			Else
				cRet := "QPushButton {			color: #264162 }"+;
						"QPushButton {			border-image: url(rpo:TafSmallApp_bg_submenu.png) stretch } "+;
						"QPushButton:hover {	text-decoration: underline }"
			EndIf		
			
		Case cCSS == "STYLE_BTN_CLOSE"
			If GetRemoteType() == 5
				cRet := "input { color: #FFFFFF; "+;
								"background-image: url(rpo:button_back3.png) }"
								
			Else
						
				cRet := "QPushButton {			color: #FFFFFF } "+;
						"QPushButton { 			padding-top: 2px } "+;
						"QPushButton { 			border-style: solid } "+;                           	
						"QPushButton {			border-image: url(rpo:TafSmallApp_cssGet.png) 15 15 15 15 stretch }"+;		
						"QPushButton {			border-width: 15px }"+;
						"QPushButton:hover { 	color: #FFFFFF } "+;
						"QPushButton:hover {	border-style: solid } "+;                           	
						"QPushButton:hover {	border-image: url(rpo:TafSmallApp_cssBtnOver.png) 15 15 15 15 stretch }"+;		
						"QPushButton:hover {	border-width: 15px }"+;
						"QPushButton:focus { 	color: #FFFFFF } "+;
						"QPushButton:focus { 	border-style: solid } "+;
						"QPushButton:focus {	border-image: url(rpo:TafSmallApp_cssBtnClick.png) 15 15 15 15 stretch }"+;		
						"QPushButton:focus {	border-width: 15px }"

			EndIf  
			
		Case cCSS == "GENERAL_PANEL"
			If GetRemoteType() == 5
				cRet := "input {  border-style: solid; "+;
								" border-width: 0px } "
			EndIf  
			
		Case cCSS == "SMALL_DROPDOWN_BUTTON"

				cRet := "QPushButton {			color: #000000 } "+;
								"QPushButton { 			border-style: solid } "+;                           	
								"QPushButton {			border-image: url(rpo:TafSmallApp_cssBtnConfirm.png) 10 10 10 10 stretch }"+;		
								"QPushButton {			border-width: 10px }"+;
								"QPushButton:hover { 	color: #000000 } "+;
								"QPushButton:hover {	border-style: solid } "+;                           	
								"QPushButton:hover {	border-image: url(rpo:TafSmallApp_cssBtnConfirm.png) 10 10 10 10 stretch }"+;		
								"QPushButton:hover {	border-width: 10px }"+;
								"QPushButton:focus { 	color: #000000 } "+;
								"QPushButton:focus { 	border-style: solid } "+;
								"QPushButton:focus {	border-image: url(rpo:TafSmallApp_cssBtnConfirm.png) 10 10 10 10 stretch }"+;		
								"QPushButton:focus {	border-width: 10px }"+;
							"QPushButton:menu-indicator{ image:url(rpo:small_dropdown_seta.png); "+;
							"    subcontrol-position:right; "+;
							"    subcontrol-origin:padding; "+;
							"    left:-2px; }"
			
		Case cCSS == "SMALL_DROPDOWN_BUTTON_MENU"

				cRet := "QMenu { border-style: none;background-color: #f3f3f3; }"+;
							"QMenu::item:selected{color: #000000;text-decoration: underline;}"+;
							"QMenu::item { background-color:transparent; padding: 2px 6px 2px 6px;}"
							
	    Case cCSS == "SLIDER"
			   /*	cRet := "QSlider::groove:horizontal {"+;
							    "border: 1px solid #999999;"+;
							    "height: 12px;"+; 
							    "background: qlineargradient(x1:0, y1:0, x2:0, y2:1, stop:0 #00007F, stop:1 #7F0000);"+;
							    "margin: 2px 0;"+;
							"}"+;
							"QSlider::handle:horizontal {"+;
							    "background: qlineargradient(x1:0, y1:0, x2:1, y2:1, stop:0 #b4b4b4, stop:1 #8f8f8f);"+;
							    "border: 1px solid #5c5c5c;"+;
							    "width: 20px;"+;
							    "margin: -2px 0;"+; 
							    "border-radius: 3px;"+;
							"}"
				*/
		cRet :="QSlider::groove:horizontal {"+;
		"							border: 1px solid #999999;"+;
		"							height: 18px;"+;
		"							border-radius: 9px;"+;
		"							}"+;
		"QSlider::handle:horizontal {"+;
		"							width: 18px;"+;
		"							background-image: url(:/slider-knob.png)"+;
		"							}"+;
		"QSlider::add-page:qlineargradient {"+;
		"							background: lightgrey;"+;
		"							border-top-right-radius: 9px;"+;
		"							border-bottom-right-radius: 9px;"+;
		"							border-top-left-radius: 0px;"+;
		"							border-bottom-left-radius: 0px;"+;
		"							}"+;
		"QSlider::sub-page:qlineargradient {"+;
		"							background: blue;"+;
		"							border-top-right-radius: 0px;"+;
		"							border-bottom-right-radius: 0px;"+;
		"							border-top-left-radius: 9px;"+;
		"							border-bottom-left-radius: 9px;"+;
		"							}"	
			
		OtherWise
			cRet := ""
	EndCase

Return( cRet )
