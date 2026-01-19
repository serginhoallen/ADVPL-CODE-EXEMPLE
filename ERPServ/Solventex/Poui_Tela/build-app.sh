#!/bin/bash

npm run build 

archiveNameZip="gerenciamento_etiqueta.zip"
archiveNameApp="gerenciamento_etiqueta.app"

pathDist="./dist/"

cd $pathDist
echo $(pwd)
echo "pasta para compactar: $pathDist"
echo "Compactando arquivos... $archiveNameZip"
zip -r $archiveNameZip .

echo "Renomeando arquivo... $archiveNameApp"
mv $archiveNameZip $archiveNameApp
current_dir=$(pwd)
echo "Movendo arquivo para a pasta de deploy... $current_dir"
#mv $archiveNameApp $current_dir/gerenciamento_etiqueta.app
mv $current_dir/gerenciamento_etiqueta.app '/mnt/e/workspace_alt/Solventex-Protheus/fontes/Rotina'