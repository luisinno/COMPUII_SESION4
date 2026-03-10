;ejercicio abecedario minusculas
;inicio de programa
programa: 
	lda #32
	lda #'a
bucle
	sta pantalla
	trf a,b
	inca
	subb #'z
	bne bucle
bucle_f: 
	lda teclado
	sta pantalla
	suba #'f
	bne bucle_f

;fin de programa      