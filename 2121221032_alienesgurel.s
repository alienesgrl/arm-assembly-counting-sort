	AREA ORNEK,CODE,READONLY
		EXPORT main
		ENTRY
		
main		PROC
			LDR     R0, =array       ; dizi'nin baslangiç adresini al

			MOV     R1, #12
			STR     R1, [R0, #0]    ; dizi[0] = 12

			MOV     R1, #2
			STR     R1, [R0, #4]    ; dizi[1] = 2

			MOV     R1, #0
			STR     R1, [R0, #8]    ; dizi[2] = 0

			MOV     R1, #2
			STR     R1, [R0, #12]   ; dizi[3] = 2

			MOV     R1, #3
			STR     R1, [R0, #16]   ; dizi[4] = 3
	
			MOV     R1, #3
			STR     R1, [R0, #20]   ; dizi[5] = 3

			MOV     R1, #0
			STR     R1, [R0, #24]   ; dizi[6] = 0

			MOV     R1, #1
			STR     R1, [R0, #28]   ; dizi[7] = 1

			MOV     R1, #0
			STR     R1, [R0, #32]   ; dizi[8] = 0

			MOV     R1, #0
			STR     R1, [R0, #36]   ; dizi[9] = 0

			MOV     R1, #4
			STR     R1, [R0, #40]   ; dizi[10] = 4

			MOV     R1, #2
			STR     R1, [R0, #44]   ; dizi[11] = 2

			MOV     R1, #1
			STR     R1, [R0, #48]   ; dizi[12] = 1
		
			LDR     R1, =array       ; dizi'nin baslangiç adresi R1'e ataniyor


			LDR R2, =2 ; hangi islem yapilacak
			CMP R2, #1 ; R2nin degeri 2 mi diye compare ediliyor
			BEQ bul ; eger islem 1e esitse find fonksiyonuna gidiliyor
			CMP R2, #2 ; R2nin degeri 2 mi diye compare ediliyor
			BEQ sirala ; eger islem 2ye esitse sort fonksiyonuna gidiliyor
			B son
		
;-----------------------------------bul--------------------------------------------------------
bul			LDR R7,[R1,#0] ; length
			MOV R4,#4 ; index tutma
			MOV R0,#3 ; bulunacak degeri R0 a atadim. ornegin 3
        
loop_bul	LDR R3,[R1,R4] ;arrayin R4. elemani
			ADD R4,R4,#4 ;int 4 byte, bir yana kaydirmak icin 4 ekliyorum
			CMP R0,R3 ;bulmak istedigim degerle suanki degeri karsilastirma
			BEQ bulunduysa ; bulduysam bulunduysa fonksiyonuna gidiyorum
			SUBS R7,R7,#1 ;loopun donme sayisini belirliyor
			CMP R7,#0 ;ilk elemana geldi mi kontrolu
			BNE loop_bul ; eger R7 1 den farkliysa loop doner
			MOV R0, #0 ;bulunamadiysa R0 degerini 0 yapiyorum
			B son

bulunduysa	SUB R4, R4, #4; Offset bir sonraki elemana gectigi icin geri aliyorum
			ADD R1, R1, R4; Arrayin adresine, bulunan elemanin adresi icin offset degeri ekliyorum.
			MOV R0, #1 ;bulunduysa R0 degerini 1 yapiyorum.
			B son
		
;-----------------------------------sirala-----------------------------------------------------

sirala		LDR R0,[R1,#0] ;size
			LDR R6,[R1,#4] ;max eleman tutulacak
			MOV R8,#8 
		
maxbul		LDR R7,[R1,R8] ; bu dongu diziyi gezer ve max elemani bulur.
			ADD R8, R8, #4 ; sonraki elemana gecmek icin 4 artiriyorum.
			CMP R6,R7 ; R6 ve R7 degerlerini karsilastirir.
			BGT sonraki ; R6 R7den buyukse moveItem a dallanir.
			MOV R6,R7 ; buyuk degilse R7, R6ya atanir.
			
sonraki		SUBS R0,R0,#1 ; R0 1 azaldi.
			CMP R0,#1 ;kontrolde son elemana geldi mi
			BNE maxbul
		
createArr	ADD R9,R6,#1 ;max elemanin bir fazlasini R9a atadim, yeni dizinin boyutu bu kadar olacak.
			MOV R5,R9 ;yeni dizinin boyutunu tutacak, R9un degerini R5e atadim.
			MOV R8,#0 ; yeni dizinin indexini tutacak.
			SUB SP,SP,R9,LSL #2 ; yeni dizi icin bellekte yer ayiriyor.
			MOV R10,SP
			
ArrLoop		MOV R3,#0 ; bu dongude yeni dizinin elemanlari sifirlanir.
			STR R3,[R10,R8] ; R10 adresindeki bellek bolgesine R8 indexli eleman olarak R3 ataniyor.
			ADD R8,#4 ; sonraki elemana gezmek icin 4 artti.
			SUBS R5,R5,#1 ; dongunun donme sayisini belirtir, 1 azaltiyorum.
			CMP R5,#0 ; R5 0 degeri ile karsilastiriliyor.
			BNE ArrLoop 
			MOV R8,#4 ; ilk index
			LDR R0,[R1,#0] ; size
			
IndexFill	LDR R5,[R1,R8] ; bu dongude indexler doldurulacak.
			MOV R7,#4
			MUL R5,R5,R7 ; hesaplanacak index hesabi
			LDR R3,[R10,R5] ; indexteki eleman
			ADD R3,R3,#1 ; elemani bir artir
			STR R3,[R10,R5] ; R3 u R10 adresindeki bellek bolgesinin R5 indexli elemani olarak atar.
			ADD R8,#4 ; sonraki elemana gecmek icin 4 artti.
			SUBS R0,R0,#1 ; dizi boyutu
			CMP R0,#0 ; R0 0 mi karsilastirmasi
			BNE IndexFill
			
			MOV R0,#0 ; R0 a 0 atamasi
			MOV R4,#1
			ADD R5, R5, #1
			MOV R3,#4 ; R3 e 4 atamasi
			MOV R5,R9 ;yeni dizi boyutu
			
Sort    	LDR R2, [R10, R0]      ; count[index] degerini R2'ye yükle
			CMP R2, #0             ; Eger R2 sifirsa, atla
			BEQ skip
			
			MOV R3, R0, LSR #2     ; index / 4 -> Gerçek degeri hesapla (R0'i 4 ile böl)
loop_sort	STR R3, [R1, R4, LSL #2] ; R3'ü sirali array'e yaz (R1 adresi, R4 indeks)
			ADD R4, R4, #1         ; Sonraki adrese geç
			SUB R2, R2, #1         ; Sayaci bir azalt
			CMP R2, #0             ; Sayaci sifirla karsilastir
			BNE loop_sort          ; Eger sifir degilse, döngüyü tekrar et

skip    	ADD R0, R0, #4         ; index'i 4 artir
			SUB R5, R5, #1         ; Gerçek sayilarin kalani
			CMP R5, #0             ; Eger sifirsa, bitir
			BNE Sort               ; Eger sifir degilse, Sort et
			MOV R0, R1             ; Sonuçlari R0'a aktar (son diziyi R1'e yaz)
			ADD SP, SP, R9, LSL #2 ; stack'te ayirdigim bellegi geri al

son			b son
			ENDP
				

		AREA    MyData,DATA,READWRITE
array SPACE 100
        align        
			
		END