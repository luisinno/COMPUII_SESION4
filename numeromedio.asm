;programa: hallar el numero medio entre 1000 y 99
	mayor: word 0
	menor: word 0
	medio: word 0
programa:
	LDD #1000
	STD mayor
	LDD # 99
	STD menor
bucle
;PUNTOmedio = (mayor+menor)/2
	LDD mayor
	ADDD menor
	LSRA
	RDRB
	STD medio
	PANTALLA
	LDD teclado
	CMPB #’<
	BEQ menor
	LDD medio
	STD menor
	BRA bucle
menor:
	LDD medio
	STD mayor
	BRA bucle
acabar:
	STA fin
;PROBLEMA: IMPRIMIR (no podemos sacarlo por pantalla), para solucionarlo, :
imprime D:
	LDX #'0
bucleCentenas:
	CMPD #100
	BLD bucleCentenasFin
	SUBD #100
	EXG X,D
		INCB
	EXG X,D
	BRA bucleCentenas
bucleCentenasFin
	EXG X,D
		ADDB #’0
		STB pantalla
	EXG X,D

	LDX #0
bucleDecenas:
	CMPD #10
	BLD bucleDecenasFin
	SUBD #10
	EXG X,D
		INCB
	EXG X,D
	BRA bucleDecenas
bucleDecenasFin
	EXG X,D
		ADDB #’0
		STB pantalla
	EXG X,D

;-----
	ADDB #'0
	STB pantalla
;-----
RTS
;fin de programa
;a la hora de depurar tiene que ser en hexadecimal