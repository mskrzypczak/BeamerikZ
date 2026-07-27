#! /bin/bash -ea

echo "Compiling manual.pdf..."
pdflatex -interaction=nonstopmode -output-directory=build ./manual.tex 1>/dev/null

echo "Compiling example.pdf..."
pdflatex -interaction=nonstopmode -output-directory=build ./example.tex 1>/dev/null

echo "Compiling minimal.pdf..."
pdflatex -interaction=nonstopmode -output-directory=build ./minimal.tex 1>/dev/null

echo "Compiling template.pdf..."
pdflatex -interaction=nonstopmode -output-directory=build ./template.tex 1>/dev/null

echo "Copying manual.pdf..."
cp ./build/manual.pdf ./manual.pdf

cd ..

files="./BeamerikZ/beamerikz2.cls ./BeamerikZ/example.tex ./BeamerikZ/manual.tex ./BeamerikZ/minimal.tex ./BeamerikZ/template.tex ./BeamerikZ/upgrade.txt ./BeamerikZ/manual.pdf"

echo "Creating BeamerikZ.tar.gz..."
tar czf BeamerikZ/BeamerikZ.tar.gz $files 1>/dev/null

echo "Creating BeamerikZ.zip..."
zip -r BeamerikZ/BeamerikZ.zip $files 1>/dev/null

cd ./BeamerikZ

scpPath=duch.mimuw.edu.pl:./public_html/projects/beamerikz/files/

echo "Uploading..."
scp -r ./BeamerikZ.tar.gz $scpPath
scp -r ./BeamerikZ.zip $scpPath

scp -r ./logo.png $scpPath

scp -r ./beamerikz2.cls $scpPath
scp -r ./example.tex $scpPath
scp -r ./manual.tex $scpPath
scp -r ./minimal.tex $scpPath
scp -r ./template.tex $scpPath

scp -r ./upgrade.txt $scpPath
scp -r ./manual.pdf $scpPath

rm ./manual.pdf

