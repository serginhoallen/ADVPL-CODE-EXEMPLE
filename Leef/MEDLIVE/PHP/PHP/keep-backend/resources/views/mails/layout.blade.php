<html>
    <div style="margin: 0 auto; max-width: 800px;">
        @yield('cabecalho', View::make('mails.cabecalho'))

        <div style="background-color: whitesmoke; min-height: 300px;">
            <div style="display: flex; align-items: center; justify-content: center; word-wrap: break-word">
                @yield('content')
            </div>
        </div>
    
        @yield('rodape', View::make('mails.rodape'))
    </div>
</html>