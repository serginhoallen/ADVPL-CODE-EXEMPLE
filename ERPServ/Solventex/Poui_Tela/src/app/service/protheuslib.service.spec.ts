import { TestBed } from '@angular/core/testing';

import { ProtheuslibService } from './protheuslib.service';

describe('ProtheuslibService', () => {
  let service: ProtheuslibService;

  beforeEach(() => {
    TestBed.configureTestingModule({});
    service = TestBed.inject(ProtheuslibService);
  });

  it('should be created', () => {
    expect(service).toBeTruthy();
  });
});
