#!/bin/bash

# script transforms existing wiki files from md into html
# downloads all relevant images and replaces github image links to local image links
# make sure to have an up-to-date wiki clone

if [ ! -d dist ]; then
  mkdir dist
else
  rm dist/*.html
  rm dist/*.tmp
fi

if [ ! -d dist/img ]; then
  mkdir dist/img
fi

for f in *.md; do
  target="dist/${f//md/html}"
  echo "Working on $target"
  sed -i 's,https://github.com/greenorca/ECMan/blob/master/screenshots_doku,https://github.com/greenorca/ECMan/raw/master/screenshots_doku,g' $f
  pandoc -s $f -o $target --toc --toc-depth 2 -t html5 --self-contained -c style.css

  #images=` cat $target | grep -o '<img[ ]*src="[^"]*"' | grep -o '"[^"]*"' | sed 's,",,g' | sed 's,/blob/,/raw/,g' `
  #for i in $images; do
	#  echo "Downloading $i"
	  #wget ${i} -P dist/img/
  #done
  echo "Replacing URLs now..."
  #sed -i 's,https://github.com/greenorca/ECMan/blob/master/screenshots_doku,img,g' $target
  sed -r -i 's|https://github.com/greenorca/ECMan/wiki/([äöü,a-zA-Z-]+)">|\1.html">|g' $target

done
