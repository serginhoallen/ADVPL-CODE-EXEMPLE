import { CommonModule } from '@angular/common';
import { HttpClientModule } from '@angular/common/http';
import { Component } from '@angular/core';
import { RouterOutlet } from '@angular/router';

import {
  PoMenuItem,
  PoMenuModule,
  PoPageModule,
  PoToolbarModule,
} from '@po-ui/ng-components';
import { ProtheuslibService } from './service/protheuslib.service';
import { ProAppConfigService, ProJsToAdvplService } from '@totvs/protheus-lib-core';


@Component({
  selector: 'app-root',
  standalone: true,
  imports: [
    CommonModule,
    RouterOutlet,
    PoToolbarModule,
    PoMenuModule,
    PoPageModule,
    HttpClientModule,
  ],
  templateUrl: './app.component.html',
  styleUrls: ['./app.component.css'],
})
export class AppComponent {

  constructor(private proJsToAdvplService: ProJsToAdvplService  ){
       
    }
  readonly menus: Array<PoMenuItem> = [
    { label: 'Etiqueta Padrão'                , link: "etiqueta-embalagem" },
    { label: 'Etiqueta de Produto Especial'   , link: "etiqueta-produto-especial" },
    { label: 'Especial Parte B - Quarto'      , link: "etiqueta-prod-especial-b" },
    { label: 'Especial Parte B - Galão'       , link: "etiqueta-prod-especial-g"},
    { label: 'Tambor - Base Água'             , link: "etiqueta-jato-tinta"},
    { label: 'Tambor - Base Tinta'             , link: "etiqueta-jato-tambor-tinta"},
    { label: 'Tambor - Base Solvente'          , link: "etiqueta-jato-tambor-solvente"},
    { label: 'Etiqueta de Entrada'            , link: "etiqueta-entrada" },
    { label: 'Etiqueta Bula'                   , link: "etiqueta-bula" },
    { label: 'Sair'       , action: this.sair.bind(this) },

  ];
  
  sair() {
   this.proJsToAdvplService.AdvplCloseApp();
  }

  
}

