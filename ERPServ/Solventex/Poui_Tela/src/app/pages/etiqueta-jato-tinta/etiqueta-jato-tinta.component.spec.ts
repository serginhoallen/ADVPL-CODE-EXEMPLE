import { ComponentFixture, TestBed } from '@angular/core/testing';

import { EtiquetaJatoTintaComponent } from './etiqueta-jato-tinta.component';

describe('EtiquetaJatoTintaComponent', () => {
  let component: EtiquetaJatoTintaComponent;
  let fixture: ComponentFixture<EtiquetaJatoTintaComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [EtiquetaJatoTintaComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(EtiquetaJatoTintaComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
