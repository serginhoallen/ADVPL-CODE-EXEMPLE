import { ComponentFixture, TestBed } from '@angular/core/testing';

import { EtiquetaEntradaComponent } from './etiqueta-entrada.component';

describe('EtiquetaEntradaComponent', () => {
  let component: EtiquetaEntradaComponent;
  let fixture: ComponentFixture<EtiquetaEntradaComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [EtiquetaEntradaComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(EtiquetaEntradaComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
