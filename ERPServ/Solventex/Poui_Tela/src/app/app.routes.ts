import { Routes } from '@angular/router';
import { EtiquetaEntradaComponent } from './pages/etiqueta-entrada/etiqueta-entrada.component';
import { EtiquetaEmbalagemComponent } from './pages/etiqueta-embalagem/etiqueta-embalagem.component';
import { EtiquetaJatoTintaComponent } from './pages/etiqueta-jato-tinta/etiqueta-jato-tinta.component';
import { EtiquetaProdutoEspecialComponent } from './pages/etiqueta-produto-especial/etiqueta-produto-especial.component';
import { EtiquetaProdutoEspecialBComponent } from './pages/etiqueta-prod-especial-b/etiqueta-prod-especial-b.component';
import { EtiquetaProdEspecialGComponent } from './pages/etiqueta-prod-especial-g/etiqueta-prod-especial-g.component';
import { EtiquetaJatoTamborTintaComponent } from './pages/etiqueta-jato-tambor-tinta/etiqueta-jato-tambor-tinta.component';
import { EtiquetaJatoTamborSolventeComponent } from './pages/etiqueta-jato-tambor-solvente/etiqueta-jato-tambor-solvente.component';
import { EtiquetaBulaComponent } from './pages/etiqueta-bula/etiqueta-bula.component';

export const routes: Routes = [

    {path: 'etiqueta-entrada'         , component: EtiquetaEntradaComponent},
    {path: 'etiqueta-embalagem'       , component: EtiquetaEmbalagemComponent},
    {path: 'etiqueta-jato-tinta'      , component: EtiquetaJatoTintaComponent},
    {path: 'etiqueta-produto-especial', component: EtiquetaProdutoEspecialComponent},
    {path: 'etiqueta-prod-especial-b', component: EtiquetaProdutoEspecialBComponent},
    {path: 'etiqueta-prod-especial-g', component: EtiquetaProdEspecialGComponent},
    {path: 'etiqueta-jato-tambor-tinta', component: EtiquetaJatoTamborTintaComponent},
    {path: 'etiqueta-jato-tambor-solvente', component: EtiquetaJatoTamborSolventeComponent},
    {path: 'etiqueta-bula', component: EtiquetaBulaComponent}
];
