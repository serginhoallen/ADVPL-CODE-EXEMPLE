<html>
    <head>
        <script type="text/javascript" src="/js/app.js" defer></script>
        <link rel="stylesheet" href="css/app.css">
    </head>
    <body>
        <div id="app">
            <carousel autoplay autoplay-timeout="10000" per-page="1" loop speed="2000">
                @foreach ($visitantes->groupBy('idempresa') as $empresa => $visits)
                    @php
                        switch (count($visits)) {
                            case 1: $avatar = 250; break;
                            case 2: $avatar = 200; break;
                            case 3: $avatar = 130; break;
                            case 4: $avatar = 95; break;
                            case 5: $avatar = 75; break;
                            case 6: $avatar = 60; break;
                            case 7: $avatar = 50; break;
                            case 8: $avatar = 45; break;
                        }    
                    @endphp
                    <slide>
                        <div class="background">
                            <div class="saudacao">
                                @if (count($visits) > 1)
                                    <p>SEJAM</p>
                                    <p>BEM-VINDOS</p>
                                @else 
                                    <p>SEJA</p>
                                    <p>BEM-VINDO</p> 
                                @endif
                            </div>
                            <div class="logo">
                                <img src="{{ $visits[0]->empresa->foto }}"/>
                            </div> 
                            <div class="conteudo">
                                @foreach ($visits as $v)
                                    <div class="pessoa">
                                        <img class="foto" src="{{ $v->foto }}" style="height: {{ $avatar }}; width: {{ $avatar }}"/>
                                        <div class="nome">
                                            <span style="font-size: {{ 65 - (count($visitantes) * 5) }}">{{ $v->apelido }}</span>
                                        </div>
                                    </div>
                                @endforeach
                            </div>
                        </div>
                    </slide>
                @endforeach
            </carousel>
        </div>
    </body>
</html> 