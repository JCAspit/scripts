if [ -e /tmp/ocr.png ]; then
	rm /tmp/ocr.png
fi

flameshot gui --path /tmp/ocr.png &> /dev/null
tesseract -c debug_file=/dev/null /tmp/ocr.png stdout | xclip -selection clipboard
