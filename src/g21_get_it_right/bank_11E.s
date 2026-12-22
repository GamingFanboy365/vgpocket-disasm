; Get it Right -- bank $11E, file $23C000-$23DFFF, CPU $C000-$DFFF
; code 2709 bytes, CPU data 1686, graphics 0, untouched 3984
.segment "BANK_11E"

    .byte $0E
LC001:
    .addr LC007                 ; C001
    .addr LC093                 ; C003
    .addr LC11F                 ; C005
LC007:
    .byte $03,$12,$20,$1E,$00,$02,$00,$00,$00,$00
    .addr LC013                 ; C011
LC013:
    .byte $2D,$00,$00,$00,$0E,$00,$1D,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0A,$00,$1A,$00,$2A,$00,$20,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $27,$00,$07,$00,$16,$00,$11,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $01,$00,$21,$00,$17,$00,$14,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC093:
    .byte $03,$12,$20,$1E,$00,$02,$08,$00,$04,$00
    .addr LC09F                 ; C09D
LC09F:
    .byte $2D,$00,$00,$00,$0E,$00,$1D,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0A,$00,$1A,$00,$2A,$00,$20,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $27,$00,$07,$00,$16,$00,$11,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $01,$00
LC101:
    .byte $21
LC102:
    .byte $00,$17,$00,$14,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC11F:
    .byte $00,$12,$10,$0F,$04,$FF,$00,$00,$08,$00
    .addr LC12B                 ; C129
LC12B:
    .byte $0E,$00,$2C,$00,$20,$00,$29,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $1A,$00,$37,$00,$2A,$00,$15,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $16,$00,$38,$00,$11,$00,$21,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $28,$00,$35,$00,$14,$00,$24,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC1AB:
    .byte $1D,$14,$15,$16,$17,$18,$19,$1A,$1B,$1C
LC1B5:
    .byte $05,$06,$07,$08,$09
LC1BA:
    .byte $0A,$0B,$0C,$0D,$0E
LC1BF:
    .byte $2A
LC1C0:
    .byte $15
LC1C1:
    .byte $2A
LC1C2:
    .byte $15
LC1C3:
    .byte $2A
LC1C4:
    .byte $15,$FF,$FF,$30,$24,$0A,$24,$21,$1B,$FF,$FF,$0C,$30,$31,$21,$06
    .byte $0E,$FF,$FF,$38,$1C,$2A,$07,$23,$15,$FF,$FF,$2E,$1D,$1B,$17,$2E
    .byte $11,$FF,$FF,$3A,$1D,$0A,$17,$2B,$11,$FF,$FF,$1C,$38,$31,$23,$07
    .byte $0E,$FF,$FF,$32,$0D,$2A,$16,$29,$15,$FF,$FF,$0E,$31,$31,$31,$0E
    .byte $0E,$FF,$FF,$22,$0D,$2A,$16,$28,$15,$FF,$FF,$0E,$31,$11,$31,$0E
    .byte $0A,$FF,$FF,$26,$25,$1B,$34,$2C,$1B,$FF,$FF,$32,$25,$0A,$34,$29
    .byte $1B,$FF,$FF,$26,$05,$3B,$14,$2C,$15,$FF,$FF,$22,$2D,$0A,$36,$28
    .byte $1B,$FF,$FF,$24,$24,$1B,$24,$24,$1B,$FF,$FF,$16,$29,$31,$32,$0D
    .byte $0E,$FF,$FF,$36,$2D,$1B,$36,$2D,$1B,$FF,$FF,$1C,$38,$31,$23,$07
    .byte $0E,$FF,$FF,$2A,$15,$0A,$15,$2A,$11
; data region $23C25D-$23C25E (unused): the two $FF padding bytes 6-7 of row 19 of the 8-byte-per-level socket link table at $C1BF: LDA $C1BF-$C1C4,X at $C9B9-$C9D7 (InitLevelState, X = Level * 8) read bytes 0-5 only
    .byte $FF,$FF
LC25F:
    .byte $03
LC260:
    .byte $00
LC261:
    .byte $01
LC262:
    .byte $04
LC263:
    .byte $02,$FF,$FF,$FF,$04,$02,$03,$01,$00,$FF,$FF,$FF,$03,$04,$00,$01
    .byte $02,$FF,$FF,$FF,$04,$03,$01,$00,$02,$FF,$FF,$FF,$03,$02,$04,$01
    .byte $00,$FF,$FF,$FF,$04,$03,$01,$02,$00,$FF,$FF,$FF,$02,$03,$04,$00
    .byte $01,$FF,$FF,$FF,$04,$03,$00,$02,$01,$FF,$FF,$FF,$02,$03,$04,$00
    .byte $01,$FF,$FF,$FF,$03,$00,$04,$01,$02,$FF,$FF,$FF,$04,$02,$00,$01
    .byte $03,$FF,$FF,$FF,$04,$03,$00,$01,$02,$FF,$FF,$FF,$03,$04,$00,$02
    .byte $01,$FF,$FF,$FF,$03,$04,$01,$02,$00,$FF,$FF,$FF,$03,$02,$00,$04
    .byte $01,$FF,$FF,$FF,$01,$04,$03,$00,$02,$FF,$FF,$FF,$04,$02,$03,$01
    .byte $00,$FF,$FF,$FF,$03,$04,$00,$02,$01,$FF,$FF,$FF,$04,$02,$01,$00
    .byte $03,$FF,$FF,$FF,$03,$00,$04,$02,$01
; data region $23C2FC-$23C2FE (unused): the three $FF padding bytes 5-7 of row 19 of the 8-byte-per-level piece socket table at $C25F: LDA $C25F-$C263,X at $C99B-$C9B3 (InitLevelState, X = Level * 8) read bytes 0-4 only
    .byte $FF,$FF,$FF
LC2FF:
; data region $23C2FF-$23C30D (table): move path X table $C2FF of socket 0 (GetMovePath $CC4F), row for target socket 0: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
; data region $23C30E-$23C30E (unused): byte 15 of the 16-byte row for target socket 0 of the move path X table at $C2FF (socket 0): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $00
; data region $23C30F-$23C31D (table): move path X table $C2FF of socket 0 (GetMovePath $CC4F), row for target socket 1: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $59,$58,$57,$56,$56,$55,$55,$55,$55,$55,$56,$56,$57,$58,$59
; data region $23C31E-$23C31E (unused): byte 15 of the 16-byte row for target socket 1 of the move path X table at $C2FF (socket 0): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $5A
; data region $23C31F-$23C32D (table): move path X table $C2FF of socket 0 (GetMovePath $CC4F), row for target socket 2: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $5E,$61,$64,$67,$6A,$6D,$6F,$72,$74,$76,$78,$7A,$7C,$7D,$7E
; data region $23C32E-$23C32E (unused): byte 15 of the 16-byte row for target socket 2 of the move path X table at $C2FF (socket 0): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $80
; data region $23C32F-$23C33D (table): move path X table $C2FF of socket 0 (GetMovePath $CC4F), row for target socket 3: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $5E,$63,$67,$6C,$71,$76,$7B,$80,$85,$8A,$8E,$94,$99,$9D,$A2
; data region $23C33E-$23C33E (unused): byte 15 of the 16-byte row for target socket 3 of the move path X table at $C2FF (socket 0): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $A5
; data region $23C33F-$23C34D (table): move path X table $C2FF of socket 0 (GetMovePath $CC4F), row for target socket 4: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $5F,$63,$67,$6C,$71,$76,$7B,$80,$85,$8A,$8E,$92,$97,$9C,$A1
; data region $23C34E-$23C34E (unused): byte 15 of the 16-byte row for target socket 4 of the move path X table at $C2FF (socket 0): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $A5
; data region $23C34F-$23C35D (table): move path X table $C2FF of socket 0 (GetMovePath $CC4F), row for target socket 5: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $5A,$5C,$5E,$60,$62,$64,$66,$68,$6C,$6F,$71,$74,$77,$7A,$7D
; data region $23C35E-$23C35E (unused): byte 15 of the 16-byte row for target socket 5 of the move path X table at $C2FF (socket 0): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $80
LC35F:
; data region $23C35F-$23C36D (table): move path X table $C35F of socket 1 (GetMovePath $CC4F), row for target socket 0: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $59,$58,$57,$56,$56,$55,$55,$55,$55,$55,$56,$57,$58,$59,$5A
; data region $23C36E-$23C36E (unused): byte 15 of the 16-byte row for target socket 0 of the move path X table at $C35F (socket 1): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $5F
; data region $23C36F-$23C37D (table): move path X table $C35F of socket 1 (GetMovePath $CC4F), row for target socket 1: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
; data region $23C37E-$23C37E (unused): byte 15 of the 16-byte row for target socket 1 of the move path X table at $C35F (socket 1): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $00
; data region $23C37F-$23C38D (table): move path X table $C35F of socket 1 (GetMovePath $CC4F), row for target socket 2: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $5C,$5D,$5F,$61,$63,$66,$68,$6B,$6E,$70,$73,$75,$78,$7A,$7D
; data region $23C38E-$23C38E (unused): byte 15 of the 16-byte row for target socket 2 of the move path X table at $C35F (socket 1): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $80
; data region $23C38F-$23C39D (table): move path X table $C35F of socket 1 (GetMovePath $CC4F), row for target socket 3: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $5F,$64,$69,$6D,$72,$76,$7B,$80,$87,$8A,$8F,$93,$97,$9B,$A0
; data region $23C39E-$23C39E (unused): byte 15 of the 16-byte row for target socket 3 of the move path X table at $C35F (socket 1): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $A6
; data region $23C39F-$23C3AD (table): move path X table $C35F of socket 1 (GetMovePath $CC4F), row for target socket 4: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $5F,$64,$69,$6E,$73,$77,$7B,$80,$85,$8A,$8F,$94,$98,$9D,$A1
; data region $23C3AE-$23C3AE (unused): byte 15 of the 16-byte row for target socket 4 of the move path X table at $C35F (socket 1): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $A5
; data region $23C3AF-$23C3BD (table): move path X table $C35F of socket 1 (GetMovePath $CC4F), row for target socket 5: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $5E,$62,$65,$67,$6A,$6D,$6F,$72,$74,$76,$79,$7A,$7C,$7D,$7E
; data region $23C3BE-$23C3BE (unused): byte 15 of the 16-byte row for target socket 5 of the move path X table at $C35F (socket 1): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $80
LC3BF:
; data region $23C3BF-$23C3CD (table): move path X table $C3BF of socket 2 (GetMovePath $CC4F), row for target socket 0: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $7E,$7D,$7C,$7A,$78,$76,$74,$72,$6F,$6D,$6A,$67,$64,$61,$5E
; data region $23C3CE-$23C3CE (unused): byte 15 of the 16-byte row for target socket 0 of the move path X table at $C3BF (socket 2): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $5F
; data region $23C3CF-$23C3DD (table): move path X table $C3BF of socket 2 (GetMovePath $CC4F), row for target socket 1: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $7D,$7A,$78,$75,$73,$70,$6E,$6B,$68,$66,$63,$61,$5F,$5D,$5C
; data region $23C3DE-$23C3DE (unused): byte 15 of the 16-byte row for target socket 1 of the move path X table at $C3BF (socket 2): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $5A
; data region $23C3DF-$23C3ED (table): move path X table $C3BF of socket 2 (GetMovePath $CC4F), row for target socket 2: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
; data region $23C3EE-$23C3EE (unused): byte 15 of the 16-byte row for target socket 2 of the move path X table at $C3BF (socket 2): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $00
; data region $23C3EF-$23C3FD (table): move path X table $C3BF of socket 2 (GetMovePath $CC4F), row for target socket 3: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $83,$86,$89,$8C,$8F,$91,$94,$96,$99,$9B,$9E,$9F,$A1,$A3,$A4
; data region $23C3FE-$23C3FE (unused): byte 15 of the 16-byte row for target socket 3 of the move path X table at $C3BF (socket 2): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $A6
; data region $23C3FF-$23C40D (table): move path X table $C3BF of socket 2 (GetMovePath $CC4F), row for target socket 4: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $81,$82,$84,$86,$87,$8A,$8C,$8D,$90,$92,$95,$98,$9B,$9E,$A2
; data region $23C40E-$23C40E (unused): byte 15 of the 16-byte row for target socket 4 of the move path X table at $C3BF (socket 2): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $A5
; data region $23C40F-$23C41D (table): move path X table $C3BF of socket 2 (GetMovePath $CC4F), row for target socket 5: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80
; data region $23C41E-$23C41E (unused): byte 15 of the 16-byte row for target socket 5 of the move path X table at $C3BF (socket 2): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $80
LC41F:
; data region $23C41F-$23C42D (table): move path X table $C41F of socket 3 (GetMovePath $CC4F), row for target socket 0: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $A2,$9D,$99,$94,$8E,$8A,$85,$80,$7B,$76,$71,$6C,$67,$63,$5E
; data region $23C42E-$23C42E (unused): byte 15 of the 16-byte row for target socket 0 of the move path X table at $C41F (socket 3): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $5F
; data region $23C42F-$23C43D (table): move path X table $C41F of socket 3 (GetMovePath $CC4F), row for target socket 1: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $A0,$9B,$97,$93,$8F,$8A,$87,$80,$7B,$76,$72,$6D,$69,$64,$5F
; data region $23C43E-$23C43E (unused): byte 15 of the 16-byte row for target socket 1 of the move path X table at $C41F (socket 3): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $5A
; data region $23C43F-$23C44D (table): move path X table $C41F of socket 3 (GetMovePath $CC4F), row for target socket 2: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $A4,$A3,$A1,$9F,$9E,$9B,$99,$96,$94,$91,$8F,$8C,$89,$86,$83
; data region $23C44E-$23C44E (unused): byte 15 of the 16-byte row for target socket 2 of the move path X table at $C41F (socket 3): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $80
; data region $23C44F-$23C45D (table): move path X table $C41F of socket 3 (GetMovePath $CC4F), row for target socket 3: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
; data region $23C45E-$23C45E (unused): byte 15 of the 16-byte row for target socket 3 of the move path X table at $C41F (socket 3): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $00
; data region $23C45F-$23C46D (table): move path X table $C41F of socket 3 (GetMovePath $CC4F), row for target socket 4: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $A7,$A8,$A9,$AA,$AA,$AB,$AB,$AB,$AB,$AB,$AA,$AA,$A9,$A8,$A7
; data region $23C46E-$23C46E (unused): byte 15 of the 16-byte row for target socket 4 of the move path X table at $C41F (socket 3): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $A5
; data region $23C46F-$23C47D (table): move path X table $C41F of socket 3 (GetMovePath $CC4F), row for target socket 5: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $A2,$9E,$9B,$98,$96,$93,$90,$8D,$8B,$89,$87,$85,$83,$82,$81
; data region $23C47E-$23C47E (unused): byte 15 of the 16-byte row for target socket 5 of the move path X table at $C41F (socket 3): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $80
LC47F:
; data region $23C47F-$23C48D (table): move path X table $C47F of socket 4 (GetMovePath $CC4F), row for target socket 0: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $A5,$A1,$9C,$97,$92,$8E,$8A,$85,$80,$7B,$76,$71,$6C,$67,$63
; data region $23C48E-$23C48E (unused): byte 15 of the 16-byte row for target socket 0 of the move path X table at $C47F (socket 4): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $5F
; data region $23C48F-$23C49D (table): move path X table $C47F of socket 4 (GetMovePath $CC4F), row for target socket 1: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $A1,$9D,$98,$94,$8F,$8A,$85,$80,$7B,$77,$73,$6E,$69,$64,$5F
; data region $23C49E-$23C49E (unused): byte 15 of the 16-byte row for target socket 1 of the move path X table at $C47F (socket 4): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $5A
; data region $23C49F-$23C4AD (table): move path X table $C47F of socket 4 (GetMovePath $CC4F), row for target socket 2: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $A2,$9E,$9B,$98,$95,$92,$90,$8D,$8C,$8A,$87,$86,$84,$82,$81
; data region $23C4AE-$23C4AE (unused): byte 15 of the 16-byte row for target socket 2 of the move path X table at $C47F (socket 4): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $80
; data region $23C4AF-$23C4BD (table): move path X table $C47F of socket 4 (GetMovePath $CC4F), row for target socket 3: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $A7,$A8,$A9,$AA,$AA,$AB,$AB,$AB,$AB,$AB,$AA,$AA,$A9,$A8,$A7
; data region $23C4BE-$23C4BE (unused): byte 15 of the 16-byte row for target socket 3 of the move path X table at $C47F (socket 4): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $A6
; data region $23C4BF-$23C4CD (table): move path X table $C47F of socket 4 (GetMovePath $CC4F), row for target socket 4: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
; data region $23C4CE-$23C4CE (unused): byte 15 of the 16-byte row for target socket 4 of the move path X table at $C47F (socket 4): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $00,$A4,$A3,$A2,$A0,$9E,$9C,$9A,$97,$95,$92,$8F,$8C,$89,$86,$83
; data region $23C4DE-$23C4DE (unused): byte 15 of the 16-byte row for target socket 5 of the move path X table at $C47F (socket 4): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $80
LC4DF:
; data region $23C4DF-$23C4ED (table): move path X table $C4DF of socket 5 (GetMovePath $CC4F), row for target socket 0: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $7D,$7A,$77,$74,$71,$6F,$6C,$68,$66,$64,$62,$60,$5E,$5C,$5A
; data region $23C4EE-$23C4EE (unused): byte 15 of the 16-byte row for target socket 0 of the move path X table at $C4DF (socket 5): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $5F
; data region $23C4EF-$23C4FD (table): move path X table $C4DF of socket 5 (GetMovePath $CC4F), row for target socket 1: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $7E,$7D,$7C,$7A,$79,$76,$74,$72,$6F,$6D,$6A,$67,$65,$62,$5E
; data region $23C4FE-$23C4FE (unused): byte 15 of the 16-byte row for target socket 1 of the move path X table at $C4DF (socket 5): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $5A
; data region $23C4FF-$23C50D (table): move path X table $C4DF of socket 5 (GetMovePath $CC4F), row for target socket 2: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80
; data region $23C50E-$23C50E (unused): byte 15 of the 16-byte row for target socket 2 of the move path X table at $C4DF (socket 5): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $80
; data region $23C50F-$23C51D (table): move path X table $C4DF of socket 5 (GetMovePath $CC4F), row for target socket 3: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $81,$82,$83,$85,$87,$89,$8B,$8D,$90,$93,$96,$98,$9B,$9E,$A2
; data region $23C51E-$23C51E (unused): byte 15 of the 16-byte row for target socket 3 of the move path X table at $C4DF (socket 5): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $A5
; data region $23C51F-$23C52D (table): move path X table $C4DF of socket 5 (GetMovePath $CC4F), row for target socket 4: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $83,$86,$89,$8C,$8F,$92,$95,$97,$9A,$9C,$9E,$A0,$A2,$A3,$A4
; data region $23C52E-$23C52E (unused): byte 15 of the 16-byte row for target socket 4 of the move path X table at $C4DF (socket 5): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $A5
; data region $23C52F-$23C53D (table): move path X table $C4DF of socket 5 (GetMovePath $CC4F), row for target socket 5: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
; data region $23C53E-$23C53E (unused): byte 15 of the 16-byte row for target socket 5 of the move path X table at $C4DF (socket 5): AnimatePieceMove reads LDA ($00),Y at $CC13 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $00
LC53F:
; data region $23C53F-$23C54D (table): move path Y table $C53F of socket 0 (GetMovePath $CC4F), row for target socket 0: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
; data region $23C54E-$23C54E (unused): byte 15 of the 16-byte row for target socket 0 of the move path Y table at $C53F (socket 0): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $00
; data region $23C54F-$23C55D (table): move path Y table $C53F of socket 0 (GetMovePath $CC4F), row for target socket 1: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $97,$94,$92,$8F,$8D,$8A,$87,$85,$83,$80,$7D,$7A,$77,$75,$72
; data region $23C55E-$23C55E (unused): byte 15 of the 16-byte row for target socket 1 of the move path Y table at $C53F (socket 0): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $70
; data region $23C55F-$23C56D (table): move path Y table $C53F of socket 0 (GetMovePath $CC4F), row for target socket 2: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $96,$93,$90,$8C,$88,$84,$80,$7D,$79,$74,$70,$EC,$67,$63,$5E
; data region $23C56E-$23C56E (unused): byte 15 of the 16-byte row for target socket 2 of the move path Y table at $C53F (socket 0): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $59
; data region $23C56F-$23C57D (table): move path Y table $C53F of socket 0 (GetMovePath $CC4F), row for target socket 3: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $96,$93,$91,$8E,$8C,$89,$87,$84,$81,$7F,$7D,$7A,$77,$75,$72
; data region $23C57E-$23C57E (unused): byte 15 of the 16-byte row for target socket 3 of the move path Y table at $C53F (socket 0): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $70
; data region $23C57F-$23C58D (table): move path Y table $C53F of socket 0 (GetMovePath $CC4F), row for target socket 4: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $97,$95,$94,$93,$92,$91,$90,$90,$90,$91,$92,$93,$94,$95,$97
; data region $23C58E-$23C58E (unused): byte 15 of the 16-byte row for target socket 4 of the move path Y table at $C53F (socket 0): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $99
; data region $23C58F-$23C59D (table): move path Y table $C53F of socket 0 (GetMovePath $CC4F), row for target socket 5: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $9A,$9C,$9F,$A1,$A3,$A5,$A7,$A9,$AA,$AC,$AD,$AD,$AE,$AF,$AF
; data region $23C59E-$23C59E (unused): byte 15 of the 16-byte row for target socket 5 of the move path Y table at $C53F (socket 0): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $AF
LC59F:
; data region $23C59F-$23C5AD (table): move path Y table $C59F of socket 1 (GetMovePath $CC4F), row for target socket 0: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $72,$75,$77,$7A,$7D,$80,$83,$85,$87,$8A,$8D,$8F,$92,$94,$96
; data region $23C5AE-$23C5AE (unused): byte 15 of the 16-byte row for target socket 0 of the move path Y table at $C59F (socket 1): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $97
; data region $23C5AF-$23C5BD (table): move path Y table $C59F of socket 1 (GetMovePath $CC4F), row for target socket 1: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
; data region $23C5BE-$23C5BE (unused): byte 15 of the 16-byte row for target socket 1 of the move path Y table at $C59F (socket 1): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $00
; data region $23C5BF-$23C5CD (table): move path Y table $C59F of socket 1 (GetMovePath $CC4F), row for target socket 2: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $6D,$6B,$69,$66,$64,$62,$60,$5F,$5D,$5C,$5B,$5B,$5A,$59,$59
; data region $23C5CE-$23C5CE (unused): byte 15 of the 16-byte row for target socket 2 of the move path Y table at $C59F (socket 1): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $59
; data region $23C5CF-$23C5DD (table): move path Y table $C59F of socket 1 (GetMovePath $CC4F), row for target socket 3: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $70,$72,$74,$75,$76,$76,$77,$77,$77,$76,$75,$74,$73,$72,$71
; data region $23C5DE-$23C5DE (unused): byte 15 of the 16-byte row for target socket 3 of the move path Y table at $C59F (socket 1): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $70
; data region $23C5DF-$23C5ED (table): move path Y table $C59F of socket 1 (GetMovePath $CC4F), row for target socket 4: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $74,$77,$79,$7C,$7F,$81,$83,$85,$88,$8B,$8D,$90,$92,$95,$97
; data region $23C5EE-$23C5EE (unused): byte 15 of the 16-byte row for target socket 4 of the move path Y table at $C59F (socket 1): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $99
; data region $23C5EF-$23C5FD (table): move path Y table $C59F of socket 1 (GetMovePath $CC4F), row for target socket 5: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $73,$77,$7A,$7D,$81,$84,$89,$8C,$91,$95,$99,$9D,$A2,$A6,$AB
; data region $23C5FE-$23C5FE (unused): byte 15 of the 16-byte row for target socket 5 of the move path Y table at $C59F (socket 1): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $AF
LC5FF:
; data region $23C5FF-$23C60D (table): move path Y table $C5FF of socket 2 (GetMovePath $CC4F), row for target socket 0: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $5E,$63,$67,$6C,$70,$74,$79,$7D,$80,$84,$88,$8C,$90,$93,$96
; data region $23C60E-$23C60E (unused): byte 15 of the 16-byte row for target socket 0 of the move path Y table at $C5FF (socket 2): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $97,$59,$59,$5A,$5B,$5B,$5C,$5D,$5F,$60,$62,$64,$66,$69,$6B,$6D
; data region $23C61E-$23C61E (unused): byte 15 of the 16-byte row for target socket 1 of the move path Y table at $C5FF (socket 2): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $6F
; data region $23C61F-$23C62D (table): move path Y table $C5FF of socket 2 (GetMovePath $CC4F), row for target socket 2: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
; data region $23C62E-$23C62E (unused): byte 15 of the 16-byte row for target socket 2 of the move path Y table at $C5FF (socket 2): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $00
; data region $23C62F-$23C63D (table): move path Y table $C5FF of socket 2 (GetMovePath $CC4F), row for target socket 3: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $59,$59,$5A,$5B,$5C,$5D,$5E,$5F,$61,$63,$64,$66,$68,$6B,$6D
; data region $23C63E-$23C63E (unused): byte 15 of the 16-byte row for target socket 3 of the move path Y table at $C5FF (socket 2): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $70
; data region $23C63F-$23C64D (table): move path Y table $C5FF of socket 2 (GetMovePath $CC4F), row for target socket 4: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $60,$65,$69,$6E,$72,$77,$7B,$7E,$82,$86,$89,$8D,$91,$94,$97
; data region $23C64E-$23C64E (unused): byte 15 of the 16-byte row for target socket 4 of the move path Y table at $C5FF (socket 2): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $99
; data region $23C64F-$23C65D (table): move path Y table $C5FF of socket 2 (GetMovePath $CC4F), row for target socket 5: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $60,$66,$6B,$70,$76,$7B,$80,$85,$8B,$90,$95,$98,$A0,$A5,$AB
; data region $23C65E-$23C65E (unused): byte 15 of the 16-byte row for target socket 5 of the move path Y table at $C5FF (socket 2): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $AF
LC65F:
; data region $23C65F-$23C66D (table): move path Y table $C65F of socket 3 (GetMovePath $CC4F), row for target socket 0: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $72,$75,$77,$7A,$7D,$7F,$81,$84,$87,$89,$8C,$8E,$91,$93,$96
; data region $23C66E-$23C66E (unused): byte 15 of the 16-byte row for target socket 0 of the move path Y table at $C65F (socket 3): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $97
; data region $23C66F-$23C67D (table): move path Y table $C65F of socket 3 (GetMovePath $CC4F), row for target socket 1: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $70,$72,$73,$74,$75,$76,$77,$77,$77,$76,$76,$75,$74,$72,$70
; data region $23C67E-$23C67E (unused): byte 15 of the 16-byte row for target socket 1 of the move path Y table at $C65F (socket 3): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $6F
; data region $23C67F-$23C68D (table): move path Y table $C65F of socket 3 (GetMovePath $CC4F), row for target socket 2: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $6D,$6B,$68,$66,$64,$63,$61,$5F,$5E,$5D,$5C,$5B,$5A,$59,$59
; data region $23C68E-$23C68E (unused): byte 15 of the 16-byte row for target socket 2 of the move path Y table at $C65F (socket 3): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $59
; data region $23C68F-$23C69D (table): move path Y table $C65F of socket 3 (GetMovePath $CC4F), row for target socket 3: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
; data region $23C69E-$23C69E (unused): byte 15 of the 16-byte row for target socket 3 of the move path Y table at $C65F (socket 3): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $00
; data region $23C69F-$23C6AD (table): move path Y table $C65F of socket 3 (GetMovePath $CC4F), row for target socket 4: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $71,$73,$75,$78,$7B,$7E,$81,$83,$85,$88,$8B,$8D,$90,$92,$95
; data region $23C6AE-$23C6AE (unused): byte 15 of the 16-byte row for target socket 4 of the move path Y table at $C65F (socket 3): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $99
; data region $23C6AF-$23C6BD (table): move path Y table $C65F of socket 3 (GetMovePath $CC4F), row for target socket 5: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $73,$76,$79,$7D,$80,$84,$88,$8C,$90,$94,$98,$9D,$A4,$A6,$AB
; data region $23C6BE-$23C6BE (unused): byte 15 of the 16-byte row for target socket 5 of the move path Y table at $C65F (socket 3): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $AF
LC6BF:
; data region $23C6BF-$23C6CD (table): move path Y table $C6BF of socket 4 (GetMovePath $CC4F), row for target socket 0: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $99,$97,$95,$94,$93,$92,$91,$90,$90,$90,$91,$92,$93,$94,$95
; data region $23C6CE-$23C6CE (unused): byte 15 of the 16-byte row for target socket 0 of the move path Y table at $C6BF (socket 4): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $97
; data region $23C6CF-$23C6DD (table): move path Y table $C6BF of socket 4 (GetMovePath $CC4F), row for target socket 1: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $97,$95,$92,$90,$8D,$8B,$88,$85,$83,$81,$7F,$7C,$79,$77,$74
; data region $23C6DE-$23C6DE (unused): byte 15 of the 16-byte row for target socket 1 of the move path Y table at $C6BF (socket 4): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $6F
; data region $23C6DF-$23C6ED (table): move path Y table $C6BF of socket 4 (GetMovePath $CC4F), row for target socket 2: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $97,$94,$91,$8D,$89,$86,$82,$7E,$7B,$77,$72,$6E,$69,$65,$60
; data region $23C6EE-$23C6EE (unused): byte 15 of the 16-byte row for target socket 2 of the move path Y table at $C6BF (socket 4): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $59
; data region $23C6EF-$23C6FD (table): move path Y table $C6BF of socket 4 (GetMovePath $CC4F), row for target socket 3: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $95,$92,$90,$8D,$8B,$88,$85,$83,$81,$7E,$7B,$78,$75,$73,$71
; data region $23C6FE-$23C6FE (unused): byte 15 of the 16-byte row for target socket 3 of the move path Y table at $C6BF (socket 4): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $70
; data region $23C6FF-$23C70D (table): move path Y table $C6BF of socket 4 (GetMovePath $CC4F), row for target socket 4: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
; data region $23C70E-$23C70E (unused): byte 15 of the 16-byte row for target socket 4 of the move path Y table at $C6BF (socket 4): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $00,$9C,$9E,$A0,$A2,$A4,$A6,$A7,$AA,$AB,$AC,$AD,$AE,$AF,$B0,$B0
; data region $23C71E-$23C71E (unused): byte 15 of the 16-byte row for target socket 5 of the move path Y table at $C6BF (socket 4): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $AF
LC71F:
; data region $23C71F-$23C72D (table): move path Y table $C71F of socket 5 (GetMovePath $CC4F), row for target socket 0: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $AF,$AF,$AE,$AD,$AD,$AC,$AA,$A9,$A7,$A5,$A3,$A1,$9F,$9C,$9A
; data region $23C72E-$23C72E (unused): byte 15 of the 16-byte row for target socket 0 of the move path Y table at $C71F (socket 5): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $97
; data region $23C72F-$23C73D (table): move path Y table $C71F of socket 5 (GetMovePath $CC4F), row for target socket 1: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $AB,$A6,$A2,$9D,$99,$95,$91,$8C,$89,$84,$81,$7D,$7A,$77,$73
; data region $23C73E-$23C73E (unused): byte 15 of the 16-byte row for target socket 1 of the move path Y table at $C71F (socket 5): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $6F
; data region $23C73F-$23C74D (table): move path Y table $C71F of socket 5 (GetMovePath $CC4F), row for target socket 2: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $AB,$A5,$A0,$98,$95,$90,$8B,$85,$80,$7B,$76,$70,$6B,$66,$60
; data region $23C74E-$23C74E (unused): byte 15 of the 16-byte row for target socket 2 of the move path Y table at $C71F (socket 5): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $59
; data region $23C74F-$23C75D (table): move path Y table $C71F of socket 5 (GetMovePath $CC4F), row for target socket 3: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $AB,$A6,$A4,$9D,$98,$94,$90,$8C,$88,$84,$80,$7D,$79,$76,$73
; data region $23C75E-$23C75E (unused): byte 15 of the 16-byte row for target socket 3 of the move path Y table at $C71F (socket 5): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $70
; data region $23C75F-$23C76D (table): move path Y table $C71F of socket 5 (GetMovePath $CC4F), row for target socket 4: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $B0,$B0,$AF,$AE,$AD,$AC,$AB,$AA,$A7,$A6,$A4,$A2,$A0,$9E,$9C
; data region $23C76E-$23C76E (unused): byte 15 of the 16-byte row for target socket 4 of the move path Y table at $C71F (socket 5): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $99
; data region $23C76F-$23C77D (table): move path Y table $C71F of socket 5 (GetMovePath $CC4F), row for target socket 5: bytes +0..+14 read by $CC13/$CC18 at Y = target*16 + step $0627 (step 0-14, reset at CMP #$0F $CC3A); 6 sockets $0605-$060A
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
; data region $23C77E-$23C77E (unused): byte 15 of the 16-byte row for target socket 5 of the move path Y table at $C71F (socket 5): AnimatePieceMove reads LDA ($04),Y at $CC18 with Y = target*16 + MovePathStep, and MovePathStep goes 0-14 (reset to 0 when it reaches 15 at $CC3A, before the next read)
    .byte $00
LC77F:
    .byte $48
LC780:
    .byte $01,$00,$04,$10,$04,$00,$06,$10,$06,$00,$08,$10,$08,$00,$0A,$10
    .byte $0A,$00,$0C,$10,$0C,$00,$0E,$10,$0E,$48,$01,$00,$04,$10,$04,$00
    .byte $06,$10,$06,$00,$08,$10,$08
RunGame:
; title screen, then PlayGame, forever (JMP to itself)
    LDA #$40                    ; C7A7
    STA Reg2010_Shadow          ; C7A9
    JSR ShowTitleScreen         ; C7AB
    JSR EmptyStub               ; C7AE
    JSR PlayGame                ; C7B1
    JMP RunGame                 ; C7B4
; data region $23C7B7-$23C7BC (unused): code: LDA #$FE / STA SndRequest / RTS at $C7B7 (stop all sounds) after RunGame's JMP at $C7B4; no JSR/JMP or pointer to $C7B7 in the module's banks
    .byte $A9,$FE,$8D,$CD,$05,$60
    LDA #$01                    ; C7BD
    STA SndRequest              ; C7BF
    LDA #$00                    ; C7C2
    STA StageStartScrollY       ; C7C4
    LDA #$00                    ; C7C6
    STA StageStartScrollX       ; C7C8
    LDA #$02                    ; C7CA
    JSR LoadStageNumber         ; C7CC
    JSR EndFrameWithPalette     ; C7CF
LC7D2:
    JSR JmpClrACTFun            ; C7D2
    JSR JmpBiosKeyFun           ; C7D5
    LDA #$0D                    ; C7D8
    STA Addr8000Bank            ; C7DA
    JSR MapRom8000              ; C7DC
    LDA PadPressed              ; C7DF
    AND #$80                    ; C7E1
    BNE LC7EB                   ; C7E3
    JSR EndFrame                ; C7E5
    JMP LC7D2                   ; C7E8
LC7EB:
    JSR ClearScreenFrame        ; C7EB
    RTS                         ; C7EE
ShowTitleScreen:
; stage 2, sound 2; waits for A, then ClearScreenFrame
    LDA #$02                    ; C7EF
    STA SndRequest              ; C7F1
    LDA #$00                    ; C7F4
    STA StageStartScrollY       ; C7F6
    LDA #$00                    ; C7F8
    STA StageStartScrollX       ; C7FA
    LDA #$02                    ; C7FC
    JSR LoadStageNumber         ; C7FE
    JSR EndFrameWithPalette     ; C801
LC804:
    JSR JmpClrACTFun            ; C804
    JSR JmpBiosKeyFun           ; C807
    LDA PadPressed              ; C80A
    AND #$80                    ; C80C
    BNE LC816                   ; C80E
    JSR EndFrame                ; C810
    JMP LC804                   ; C813
LC816:
    JSR ClearScreenFrame        ; C816
    RTS                         ; C819
EmptyStub:
; a lone RTS, called by RunGame between the title and the game
    RTS                         ; C81A
PlayGame:
; level $0618 = 0, lives $0615 = 3; per level: InitLevelState, stage 0, DrawBoard, DrawLifeIcons, then the frame loop dispatching on $0619 (1 level done, 2 time up, 3/4 all levels done, 5 game over)
    LDA #$00                    ; C81B
    STA Level                   ; C81D
    LDA #$03                    ; C820
    STA Lives                   ; C822
LC825:
    JSR InitLevelState          ; C825
    LDA #$00                    ; C828
    STA StageStartScrollY       ; C82A
    LDA #$00                    ; C82C
    STA StageStartScrollX       ; C82E
    LDA Level                   ; C830
    CMP #$0D                    ; C833
    BMI LC83C                   ; C835
    LDA #$01                    ; C837
    JMP LC83E                   ; C839
LC83C:
    LDA #$00                    ; C83C
LC83E:
    JSR LoadStageNumber         ; C83E
    JSR DrawBoard               ; C841
    JSR DrawLifeIcons           ; C844
    LDA #$0D                    ; C847
    STA Addr8000Bank            ; C849
    JSR MapRom8000              ; C84B
    LDA #$00                    ; C84E
    STA $00                     ; C850
    LDA #$00                    ; C852
    STA $01                     ; C854
    LDA #$0C                    ; C856
    STA SprChrSetup             ; C858
    JSR SetSpriteChrBanks       ; C85A
    LDA #<B11D_8545             ; C85D
    STA $04                     ; C85F
    LDA #>B11D_8545             ; C861
    STA $05                     ; C863
    JSR LoadPaletteBlocks       ; C865
    JSR EndFrameWithPalette     ; C868
LC86B:
    JSR JmpClrACTFun            ; C86B
    JSR JmpBiosKeyFun           ; C86E
    LDA #$0D                    ; C871
    STA Addr8000Bank            ; C873
    JSR MapRom8000              ; C875
    JSR CheckPuzzleSolved       ; C878
    LDA PlayStatus              ; C87B
    AND #$07                    ; C87E
    JSR JumpTableA              ; C880
    .word RunPlayFrame          ; C883
    .word HandleLevelSolved     ; C885
    .word HandleTimeUp          ; C887
; data region $23C889-$23C88C (unused): entries 3 and 4 (HandleAllLevelsDone) of the jump table after JSR JumpTableA at $C880, indexed by PlayStatus AND 7; PlayStatus is only set to 0, 1, 2 and 5 ($C908, $CFFA, $CD2F, $CD8B; HandleLevelSolved calls HandleAllLevelsDone itself), so these entries are never taken
    .word HandleAllLevelsDone   ; C889
    .word HandleAllLevelsDone   ; C88B
; data region $23C88D-$23C88E (table): entry 5 (HandleGameOver) of the jump table after JSR JumpTableA at $C880, taken when PlayStatus is 5 (set at $CD8B when the last life is lost)
    .word HandleGameOver        ; C88D
; data region $23C88F-$23C892 (unused): entries 6 and 7 (RunPlayFrame) of the jump table at $C883 (PlayStatus AND 7); PlayStatus is never 6 or 7
    .word RunPlayFrame          ; C88F
    .word RunPlayFrame          ; C891
HandleLevelSolved:
; status 1: level $0618 + 1; at 20 HandleAllLevelsDone, else ShowLevelDone and the next level
    INC Level                   ; C893
    LDA Level                   ; C896
    CMP #$14                    ; C899
    BEQ HandleAllLevelsDone     ; C89B
    JSR ShowLevelDone           ; C89D
    JSR ClearScreenFrame        ; C8A0
    JMP LC825                   ; C8A3
HandleTimeUp:
; status 2: lives $0615 - 1; none left: HandleGameOver, else ShowTimeUp and the level again
    DEC Lives                   ; C8A6
    LDA Lives                   ; C8A9
    CMP #$00                    ; C8AC
    BEQ HandleGameOver          ; C8AE
    JSR ShowTimeUp              ; C8B0
    JSR ClearScreenFrame        ; C8B3
    JMP LC825                   ; C8B6
HandleAllLevelsDone:
; status 3 and 4 (and level 20): ShowAllLevelsDone, ClearScreenFrame, back to RunGame
    JSR ShowAllLevelsDone       ; C8B9
    JSR ClearScreenFrame        ; C8BC
    RTS                         ; C8BF
HandleGameOver:
; status 5: ShowGameOver, ClearScreenFrame, back to RunGame
    JSR ShowGameOver            ; C8C0
    JSR ClearScreenFrame        ; C8C3
    RTS                         ; C8C6
RunPlayFrame:
; status $0619 = 0 (also 6 and 7): DrawCursor, DrawPieces, UpdatePieceFlash, AnimatePieceMove, UpdateClock, DrawLevelNumber, ReadCursorPad, Start pauses, EndFrame
    JMP LC8CA                   ; C8C7
LC8CA:
    JSR DrawCursor              ; C8CA
    JSR DrawPieces              ; C8CD
    JSR UpdatePieceFlash        ; C8D0
    JSR AnimatePieceMove        ; C8D3
    JSR UpdateClock             ; C8D6
    JSR DrawLevelNumber         ; C8D9
    JSR ReadCursorPad           ; C8DC
    LDA PadPressed              ; C8DF
    AND #$10                    ; C8E1
    BEQ LC8E8                   ; C8E3
    JSR PauseGame               ; C8E5
LC8E8:
    JSR EndFrame                ; C8E8
    JMP LC86B                   ; C8EB
; data region $23C8EE-$23C8F1 (unused): code: JSR ClearScreenFrame ($E549) / RTS at $C8EE after the JMP $C86B at $C8EB; no JSR/JMP or pointer to $C8EE in the module's banks
    .byte $20,$49,$E5,$60
; data region $23C8F2-$23C8F3 (unused): two lone RTS bytes ($C8F2, $C8F3) before InitLevelState; no JSR/JMP or pointer to them in the code banks (word hits for $C8F2 only inside sound driver instructions such as LDY $F2 / INY)
    .byte $60,$60
InitLevelState:
; clock digits $064D/$064C/$064B = 1/5/0 (150), socket coordinates, piece sockets ($C25F) and socket links ($C1BF) of level $0618, cursor at ($80,$80)
    LDA #$00                    ; C8F4
    STA MoveStepToggle          ; C8F6
    LDA #$30                    ; C8F9
    STA MessageTimer            ; C8FB
    LDA #$05                    ; C8FE
    STA CursorPiece             ; C900
    STA EmptySocket             ; C903
    LDA #$00                    ; C906
    STA PlayStatus              ; C908
    LDA #$05                    ; C90B
    STA InitByte0614            ; C90D
    LDA #$0C                    ; C910
    STA FlashTimer              ; C912
    LDA #$00                    ; C915
    STA MovePathStep            ; C917
    LDA #$00                    ; C91A
    STA PieceState              ; C91C
    STA PieceState+1            ; C91F
    STA PieceState+2            ; C922
    STA PieceState+3            ; C925
    STA PieceState+4            ; C928
    LDA #$00                    ; C92B
    STA ClockDigits             ; C92D
    LDA #$05                    ; C930
    STA ClockDigits+1           ; C932
    LDA #$01                    ; C935
    STA ClockDigits+2           ; C937
    LDA #$00                    ; C93A
    STA ClockFrames             ; C93C
    LDA #$01                    ; C93F
    STA LevelOnesDigit          ; C941
    LDA #$00                    ; C944
    STA LevelTensDigit          ; C946
    LDA #$57                    ; C949
    STA SocketX                 ; C94B
    LDA #$96                    ; C94E
    STA SocketY                 ; C950
    LDA #$57                    ; C953
    STA SocketX+1               ; C955
    LDA #$6D                    ; C958
    STA SocketY+1               ; C95A
    LDA #$7E                    ; C95D
    STA SocketX+2               ; C95F
    LDA #$5A                    ; C962
    STA SocketY+2               ; C964
    LDA #$A7                    ; C967
    STA SocketX+3               ; C969
    LDA #$6D                    ; C96C
    STA SocketY+3               ; C96E
    LDA #$A7                    ; C971
    STA SocketX+4               ; C973
    LDA #$96                    ; C976
    STA SocketY+4               ; C978
    LDA #$7E                    ; C97B
    STA SocketX+5               ; C97D
    LDA #$AB                    ; C980
    STA SocketY+5               ; C982
    LDA #$80                    ; C985
    STA CursorX                 ; C987
    LDA #$80                    ; C98A
    STA CursorY                 ; C98C
    LDA #$1E                    ; C98F
    STA CursorSprite            ; C991
    LDA Level                   ; C994
    ASL A                       ; C997
    ASL A                       ; C998
    ASL A                       ; C999
    TAX                         ; C99A
    LDA LC25F,X                 ; C99B
    STA PieceSocket             ; C99E
    LDA LC260,X                 ; C9A1
    STA PieceSocket+1           ; C9A4
    LDA LC261,X                 ; C9A7
    STA PieceSocket+2           ; C9AA
    LDA LC262,X                 ; C9AD
    STA PieceSocket+3           ; C9B0
    LDA LC263,X                 ; C9B3
    STA PieceSocket+4           ; C9B6
    LDA LC1BF,X                 ; C9B9
    STA SocketLinks             ; C9BC
    LDA LC1C0,X                 ; C9BF
    STA SocketLinks+1           ; C9C2
    LDA LC1C1,X                 ; C9C5
    STA SocketLinks+2           ; C9C8
    LDA LC1C2,X                 ; C9CB
    STA SocketLinks+3           ; C9CE
    LDA LC1C3,X                 ; C9D1
    STA SocketLinks+4           ; C9D4
    LDA LC1C4,X                 ; C9D7
    STA SocketLinks+5           ; C9DA
    RTS                         ; C9DD
StartPieceMove:
; A pressed on piece $0616 while all pieces rest: if its socket is linked to empty socket $0617 (bit mask $0630+socket), records the move in $062E/$0625/$0626, advances its state, sound $13
    LDY CursorPiece             ; C9DE
    CPY #$05                    ; C9E1
    BCS LCA35                   ; C9E3
    LDA PieceState              ; C9E5
    CMP #$01                    ; C9E8
    BNE LCA35                   ; C9EA
    LDA PieceState+1            ; C9EC
    CMP #$01                    ; C9EF
    BNE LCA35                   ; C9F1
    LDA PieceState+2            ; C9F3
    CMP #$01                    ; C9F6
    BNE LCA35                   ; C9F8
    LDA PieceState+3            ; C9FA
    CMP #$01                    ; C9FD
    BNE LCA35                   ; C9FF
    LDA PieceState+4            ; CA01
    CMP #$01                    ; CA04
    BNE LCA35                   ; CA06
    LDX PieceSocket,Y           ; CA08
    LDA SocketLinks,X           ; CA0B
    LDX EmptySocket             ; CA0E
LCA11:
    DEX                         ; CA11
    BMI LCA18                   ; CA12
    LSR A                       ; CA14
    JMP LCA11                   ; CA15
LCA18:
    AND #$01                    ; CA18
    BEQ LCA35                   ; CA1A
    LDX PieceSocket,Y           ; CA1C
    LDA EmptySocket             ; CA1F
    STY MovingPiece             ; CA22
    STX MoveFromSocket          ; CA25
    STA MoveToSocket            ; CA28
    TYA                         ; CA2B
    TAX                         ; CA2C
    INC PieceState,X            ; CA2D
    LDA #$13                    ; CA30
    STA SndRequest              ; CA32
LCA35:
    RTS                         ; CA35
FindPieceUnderCursor:
; cursor sprite $1E, or $1F and piece number in $0616 when the cursor is within a piece's box
    LDY #$00                    ; CA36
    LDA #$1E                    ; CA38
    STA CursorSprite            ; CA3A
    LDA #$05                    ; CA3D
    STA CursorPiece             ; CA3F
LCA42:
    LDX PieceSocket,Y           ; CA42
    LDA SocketX,X               ; CA45
    SEC                         ; CA48
    SBC #$0C                    ; CA49
    CMP CursorX                 ; CA4B
    BCS LCA79                   ; CA4E
    CLC                         ; CA50
    ADC #$18                    ; CA51
    CMP CursorX                 ; CA53
    BCC LCA79                   ; CA56
    LDX PieceSocket,Y           ; CA58
    LDA SocketY,X               ; CA5B
    SEC                         ; CA5E
    SBC #$08                    ; CA5F
    CMP CursorY                 ; CA61
    BCS LCA79                   ; CA64
    CLC                         ; CA66
    ADC #$10                    ; CA67
    CMP CursorY                 ; CA69
    BCC LCA79                   ; CA6C
    LDA #$1F                    ; CA6E
    STA CursorSprite            ; CA70
    STY CursorPiece             ; CA73
    JMP LCA7E                   ; CA76
LCA79:
    INY                         ; CA79
    CPY #$05                    ; CA7A
    BCC LCA42                   ; CA7C
LCA7E:
    RTS                         ; CA7E
DrawPieces:
; sprite n for each piece n whose state is 1, at its socket
    LDA PieceState              ; CA7F
    AND #$03                    ; CA82
    STA PieceState              ; CA84
    CMP #$01                    ; CA87
    BNE LCAAE                   ; CA89
    LDA #$00                    ; CA8B
    LDY PieceSocket             ; CA8D
    LDX SocketX,Y               ; CA90
    STX WorkX                   ; CA93
    LDX PieceSocket             ; CA96
    LDY SocketY,X               ; CA99
    LDX WorkX                   ; CA9C
    JSR DrawSpriteAt            ; CA9F
    LDA PieceState+1            ; CAA2
    AND #$03                    ; CAA5
    STA PieceState+1            ; CAA7
    CMP #$01                    ; CAAA
    BNE LCAD1                   ; CAAC
LCAAE:
    LDA #$01                    ; CAAE
    LDY PieceSocket+1           ; CAB0
    LDX SocketX,Y               ; CAB3
    STX WorkX                   ; CAB6
    LDX PieceSocket+1           ; CAB9
    LDY SocketY,X               ; CABC
    LDX WorkX                   ; CABF
    JSR DrawSpriteAt            ; CAC2
    LDA PieceState+2            ; CAC5
    AND #$03                    ; CAC8
    STA PieceState+2            ; CACA
    CMP #$01                    ; CACD
    BNE LCAF4                   ; CACF
LCAD1:
    LDA #$02                    ; CAD1
    LDY PieceSocket+2           ; CAD3
    LDX SocketX,Y               ; CAD6
    STX WorkX                   ; CAD9
    LDX PieceSocket+2           ; CADC
    LDY SocketY,X               ; CADF
    LDX WorkX                   ; CAE2
    JSR DrawSpriteAt            ; CAE5
    LDA PieceState+3            ; CAE8
    AND #$03                    ; CAEB
    STA PieceState+3            ; CAED
    CMP #$01                    ; CAF0
    BNE LCB17                   ; CAF2
LCAF4:
    LDA #$03                    ; CAF4
    LDY PieceSocket+3           ; CAF6
    LDX SocketX,Y               ; CAF9
    STX WorkX                   ; CAFC
    LDX PieceSocket+3           ; CAFF
    LDY SocketY,X               ; CB02
    LDX WorkX                   ; CB05
    JSR DrawSpriteAt            ; CB08
    LDA PieceState+4            ; CB0B
    AND #$03                    ; CB0E
    STA PieceState+4            ; CB10
    CMP #$01                    ; CB13
    BNE LCB2E                   ; CB15
LCB17:
    LDA #$04                    ; CB17
    LDY PieceSocket+4           ; CB19
    LDX SocketX,Y               ; CB1C
    STX WorkX                   ; CB1F
    LDX PieceSocket+4           ; CB22
    LDY SocketY,X               ; CB25
    LDX WorkX                   ; CB28
    JSR DrawSpriteAt            ; CB2B
LCB2E:
    RTS                         ; CB2E
UpdatePieceFlash:
; every 12 frames ($0613) sets bit 0 of every piece state; in between draws the pieces without it with frames from $C1B5/$C1BA
    LDX FlashTimer              ; CB2F
    CPX #$00                    ; CB32
    BNE LCB66                   ; CB34
    LDA #$0C                    ; CB36
    STA FlashTimer              ; CB38
    LDA PieceState              ; CB3B
    ORA #$01                    ; CB3E
    STA PieceState              ; CB40
    LDA PieceState+1            ; CB43
    ORA #$01                    ; CB46
    STA PieceState+1            ; CB48
    LDA PieceState+2            ; CB4B
    ORA #$01                    ; CB4E
    STA PieceState+2            ; CB50
    LDA PieceState+3            ; CB53
    ORA #$01                    ; CB56
    STA PieceState+3            ; CB58
    LDA PieceState+4            ; CB5B
    ORA #$01                    ; CB5E
    STA PieceState+4            ; CB60
    JMP LCBBA                   ; CB63
LCB66:
    DEC FlashTimer              ; CB66
    LDA #$00                    ; CB69
    STA FlashPieceIndex         ; CB6B
LCB6E:
    LDA FlashPieceIndex         ; CB6E
    CMP #$05                    ; CB71
    BEQ LCBBA                   ; CB73
    TAX                         ; CB75
    LDA PieceState,X            ; CB76
    AND #$01                    ; CB79
    BNE LCBB4                   ; CB7B
    LDX FlashPieceIndex         ; CB7D
    LDY PieceSocket,X           ; CB80
    LDX SocketX,Y               ; CB83
    STX WorkX                   ; CB86
    LDY FlashPieceIndex         ; CB89
    LDX PieceSocket,Y           ; CB8C
    LDY SocketY,X               ; CB8F
    STY WorkY                   ; CB92
    LDX FlashTimer              ; CB95
    CPX #$06                    ; CB98
    BMI LCBA5                   ; CB9A
    LDX FlashPieceIndex         ; CB9C
    LDA LC1B5,X                 ; CB9F
    JMP LCBAB                   ; CBA2
LCBA5:
    LDX FlashPieceIndex         ; CBA5
    LDA LC1BA,X                 ; CBA8
LCBAB:
    LDX WorkX                   ; CBAB
    LDY WorkY                   ; CBAE
    JSR DrawSpriteAt            ; CBB1
LCBB4:
    INC FlashPieceIndex         ; CBB4
    JMP LCB6E                   ; CBB7
LCBBA:
    RTS                         ; CBBA
AnimatePieceMove:
; for the piece in state 3: moves it to the target socket and draws sprite $13 along the path (GetMovePath), 15 steps; then advances its state, sound $11
    LDA #$00                    ; CBBB
    STA MovingPieceIndex        ; CBBD
    LDA PieceState              ; CBC0
    CMP #$03                    ; CBC3
    BEQ LCBF5                   ; CBC5
    INC MovingPieceIndex        ; CBC7
    LDA PieceState+1            ; CBCA
    CMP #$03                    ; CBCD
    BEQ LCBF5                   ; CBCF
    INC MovingPieceIndex        ; CBD1
    LDA PieceState+2            ; CBD4
    CMP #$03                    ; CBD7
    BEQ LCBF5                   ; CBD9
    INC MovingPieceIndex        ; CBDB
    LDA PieceState+3            ; CBDE
    CMP #$03                    ; CBE1
    BEQ LCBF5                   ; CBE3
    INC MovingPieceIndex        ; CBE5
    LDA PieceState+4            ; CBE8
    CMP #$03                    ; CBEB
    BEQ LCBF5                   ; CBED
    INC MovingPieceIndex        ; CBEF
    JMP LCC4E                   ; CBF2
LCBF5:
    LDY MovingPiece             ; CBF5
    LDX MoveFromSocket          ; CBF8
    LDA MoveToSocket            ; CBFB
    STX EmptySocket             ; CBFE
    STA PieceSocket,Y           ; CC01
    JSR GetMovePath             ; CC04
    LDA MoveToSocket            ; CC07
    ASL A                       ; CC0A
    ASL A                       ; CC0B
    ASL A                       ; CC0C
    ASL A                       ; CC0D
    CLC                         ; CC0E
    ADC MovePathStep            ; CC0F
    TAY                         ; CC12
    LDA ($00),Y                 ; CC13
    STA WorkX                   ; CC15
    LDA ($04),Y                 ; CC18
    STA WorkY                   ; CC1A
    LDX WorkX                   ; CC1D
    LDY WorkY                   ; CC20
    LDA #$13                    ; CC23
    JSR DrawSpriteAt            ; CC25
    LDA MoveStepToggle          ; CC28
    EOR #$01                    ; CC2B
    STA MoveStepToggle          ; CC2D
    LDA MovePathStep            ; CC30
    CLC                         ; CC33
    ADC MoveStepToggle          ; CC34
    STA MovePathStep            ; CC37
    CMP #$0F                    ; CC3A
    BNE LCC4E                   ; CC3C
    LDA #$00                    ; CC3E
    STA MovePathStep            ; CC40
    LDX MovingPieceIndex        ; CC43
    INC PieceState,X            ; CC46
    LDA #$11                    ; CC49
    STA SndRequest              ; CC4B
LCC4E:
    RTS                         ; CC4E
GetMovePath:
; from socket $0625: X table pointer in $00/$01 and Y table pointer in $04/$05
    LDA MoveFromSocket          ; CC4F
    AND #$07                    ; CC52
    JSR JumpTableA              ; CC54
; data region $23CC57-$23CC5E (table): entries 0-3 (SetMovePathSocket0-3) of the jump table after JSR JumpTableA at $CC54 in GetMovePath, taken with A = MoveFromSocket AND 7 (the socket the piece leaves, PieceSocket 0-5, $CA25)
    .word SetMovePathSocket0    ; CC57
    .word SetMovePathSocket1    ; CC59
    .word SetMovePathSocket2    ; CC5B
    .word SetMovePathSocket3    ; CC5D
    .word SetMovePathSocket4    ; CC5F
; data region $23CC61-$23CC62 (table): entry 5 (SetMovePathSocket5) of the jump table after JSR JumpTableA at $CC54 in GetMovePath (A = MoveFromSocket, 0-5)
    .word SetMovePathSocket5    ; CC61
; data region $23CC63-$23CC66 (unused): entries 6 and 7 (SetMovePathDefault) of the jump table at $CC57 in GetMovePath; MoveFromSocket is a socket number 0-5, so they are never taken
    .word SetMovePathDefault    ; CC63
    .word SetMovePathDefault    ; CC65
SetMovePathSocket0:
; GetMovePath for socket 0: X path table $C2FF in $00/$01, Y path table $C53F in $04/$05
    LDA #<LC2FF                 ; CC67
    STA $00                     ; CC69
    LDA #>LC2FF                 ; CC6B
    STA $01                     ; CC6D
    LDA #<LC53F                 ; CC6F
    STA $04                     ; CC71
    LDA #>LC53F                 ; CC73
    STA $05                     ; CC75
    RTS                         ; CC77
SetMovePathSocket1:
; socket 1: tables $C35F / $C59F
    LDA #<LC35F                 ; CC78
    STA $00                     ; CC7A
    LDA #>LC35F                 ; CC7C
    STA $01                     ; CC7E
    LDA #<LC59F                 ; CC80
    STA $04                     ; CC82
    LDA #>LC59F                 ; CC84
    STA $05                     ; CC86
    RTS                         ; CC88
SetMovePathSocket2:
; socket 2: tables $C3BF / $C5FF
    LDA #<LC3BF                 ; CC89
    STA $00                     ; CC8B
    LDA #>LC3BF                 ; CC8D
    STA $01                     ; CC8F
    LDA #<LC5FF                 ; CC91
    STA $04                     ; CC93
    LDA #>LC5FF                 ; CC95
    STA $05                     ; CC97
    RTS                         ; CC99
SetMovePathSocket3:
; socket 3: tables $C41F / $C65F
    LDA #<LC41F                 ; CC9A
    STA $00                     ; CC9C
    LDA #>LC41F                 ; CC9E
    STA $01                     ; CCA0
    LDA #<LC65F                 ; CCA2
    STA $04                     ; CCA4
    LDA #>LC65F                 ; CCA6
    STA $05                     ; CCA8
    RTS                         ; CCAA
SetMovePathSocket4:
; socket 4: tables $C47F / $C6BF
    LDA #<LC47F                 ; CCAB
    STA $00                     ; CCAD
    LDA #>LC47F                 ; CCAF
    STA $01                     ; CCB1
    LDA #<LC6BF                 ; CCB3
    STA $04                     ; CCB5
    LDA #>LC6BF                 ; CCB7
    STA $05                     ; CCB9
    RTS                         ; CCBB
SetMovePathSocket5:
; socket 5: tables $C4DF / $C71F
    LDA #<LC4DF                 ; CCBC
    STA $00                     ; CCBE
    LDA #>LC4DF                 ; CCC0
    STA $01                     ; CCC2
    LDA #<LC71F                 ; CCC4
    STA $04                     ; CCC6
    LDA #>LC71F                 ; CCC8
    STA $05                     ; CCCA
    RTS                         ; CCCC
SetMovePathDefault:
; sockets 6 and 7: the socket 0 tables $C2FF / $C53F
    LDA #<LC2FF                 ; CCCD
    STA $00                     ; CCCF
    LDA #>LC2FF                 ; CCD1
    STA $01                     ; CCD3
    LDA #<LC53F                 ; CCD5
    STA $04                     ; CCD7
    LDA #>LC53F                 ; CCD9
    STA $05                     ; CCDB
    RTS                         ; CCDD
UpdateClock:
; draws the 3 clock digits and counts them down once every $3C frames; at 000 sets $0619 = 2
    LDX ClockDigits             ; CCDE
    LDA LC1AB,X                 ; CCE1
    LDX #$E0                    ; CCE4
    LDY #$14                    ; CCE6
    JSR DrawSpriteAt            ; CCE8
    LDX ClockDigits+1           ; CCEB
    LDA LC1AB,X                 ; CCEE
    LDX #$D8                    ; CCF1
    LDY #$14                    ; CCF3
    JSR DrawSpriteAt            ; CCF5
    LDX ClockDigits+2           ; CCF8
    LDA LC1AB,X                 ; CCFB
    LDX #$D0                    ; CCFE
    LDY #$14                    ; CD00
    JSR DrawSpriteAt            ; CD02
    INC ClockFrames             ; CD05
    LDA ClockFrames             ; CD08
    CMP #$3C                    ; CD0B
    BNE LCD32                   ; CD0D
    LDA #$00                    ; CD0F
    STA ClockFrames             ; CD11
    DEC ClockDigits             ; CD14
    BPL LCD32                   ; CD17
    LDA #$09                    ; CD19
    STA ClockDigits             ; CD1B
    DEC ClockDigits+1           ; CD1E
    BPL LCD32                   ; CD21
    LDA #$09                    ; CD23
    STA ClockDigits+1           ; CD25
    DEC ClockDigits+2           ; CD28
    BPL LCD32                   ; CD2B
    LDA #$02                    ; CD2D
    STA PlayStatus              ; CD2F
LCD32:
    RTS                         ; CD32
DrawLifeIcons:
; a 2x2 stage block per life beyond the current one; with no lives left sets $0619 = 5
    LDX Lives                   ; CD33
    CPX #$00                    ; CD36
    BEQ LCD89                   ; CD38
    DEX                         ; CD3A
    STX WorkX                   ; CD3B
    LDA #$48                    ; CD3E
    STA WorkY                   ; CD40
LCD43:
    CPX #$00                    ; CD43
    BEQ LCD8E                   ; CD45
    LDA #$C0                    ; CD47
    STA $04                     ; CD49
    LDA #$05                    ; CD4B
    STA $05                     ; CD4D
    LDA WorkY                   ; CD4F
    STA $02                     ; CD52
    LDA #$00                    ; CD54
    STA $03                     ; CD56
    LDA #$02                    ; CD58
    STA $06                     ; CD5A
    LDA #$02                    ; CD5C
    STA $07                     ; CD5E
    JSR QueueScreenBlock        ; CD60
    LDA #$C0                    ; CD63
    STA $04                     ; CD65
    LDA #$05                    ; CD67
    STA $05                     ; CD69
    LDA WorkY                   ; CD6B
    STA $02                     ; CD6E
    LDA #$00                    ; CD70
    STA $03                     ; CD72
    LDA #$02                    ; CD74
    STA $06                     ; CD76
    LDA #$02                    ; CD78
    STA $07                     ; CD7A
    JSR QueueScreenBlock_2      ; CD7C
    DEX                         ; CD7F
    DEC WorkY                   ; CD80
    DEC WorkY                   ; CD83
    JMP LCD43                   ; CD86
LCD89:
    LDA #$05                    ; CD89
    STA PlayStatus              ; CD8B
LCD8E:
    RTS                         ; CD8E
DrawLevelNumber:
; two digit sprites for level $0618 + 1 at ($80/$88,$14)
    LDA #$00                    ; CD8F
    STA LevelTensDigit          ; CD91
    LDX Level                   ; CD94
    INX                         ; CD97
    TXA                         ; CD98
LCD99:
    CMP #$0A                    ; CD99
    BMI LCDA6                   ; CD9B
    SEC                         ; CD9D
    SBC #$0A                    ; CD9E
    INC LevelTensDigit          ; CDA0
    JMP LCD99                   ; CDA3
LCDA6:
    STA LevelOnesDigit          ; CDA6
    LDX LevelOnesDigit          ; CDA9
    LDA LC1AB,X                 ; CDAC
    LDX #$88                    ; CDAF
    LDY #$14                    ; CDB1
    JSR DrawSpriteAt            ; CDB3
    LDX LevelTensDigit          ; CDB6
    LDA LC1AB,X                 ; CDB9
    LDX #$80                    ; CDBC
    LDY #$14                    ; CDBE
    JSR DrawSpriteAt            ; CDC0
    RTS                         ; CDC3
DrawCursor:
; sprite $0622 at $0620/$0621
    LDA CursorSprite            ; CDC4
    LDX CursorX                 ; CDC7
    LDY CursorY                 ; CDCA
    JSR DrawSpriteAt            ; CDCD
    RTS                         ; CDD0
ShowLevelDone:
; sound $12, queues an 8x2 stage block at PPU $01CC, waits $0612 frames
    LDA #$12                    ; CDD1
    STA SndRequest              ; CDD3
    LDA #$D2                    ; CDD6
    STA $04                     ; CDD8
    LDA #$09                    ; CDDA
    STA $05                     ; CDDC
    LDA #$CC                    ; CDDE
    STA $02                     ; CDE0
    LDA #$01                    ; CDE2
    STA $03                     ; CDE4
    LDA #$08                    ; CDE6
    STA $06                     ; CDE8
    LDA #$02                    ; CDEA
    STA $07                     ; CDEC
    JSR QueueScreenBlock        ; CDEE
    LDA #$D2                    ; CDF1
    STA $04                     ; CDF3
    LDA #$09                    ; CDF5
    STA $05                     ; CDF7
    LDA #$CC                    ; CDF9
    STA $02                     ; CDFB
    LDA #$01                    ; CDFD
    STA $03                     ; CDFF
    LDA #$08                    ; CE01
    STA $06                     ; CE03
    LDA #$02                    ; CE05
    STA $07                     ; CE07
    JSR QueueScreenBlock_2      ; CE09
LCE0C:
    JSR EndFrame                ; CE0C
    LDA MessageTimer            ; CE0F
    CMP #$00                    ; CE12
    BEQ LCE1C                   ; CE14
    DEC MessageTimer            ; CE16
    JMP LCE0C                   ; CE19
LCE1C:
    LDA #$30                    ; CE1C
    STA MessageTimer            ; CE1E
    RTS                         ; CE21
ShowTimeUp:
; queues another 8x2 stage block at PPU $01CC, waits $0612 frames
    LDA #$C0                    ; CE22
    STA $04                     ; CE24
    LDA #$09                    ; CE26
    STA $05                     ; CE28
    LDA #$CC                    ; CE2A
    STA $02                     ; CE2C
    LDA #$01                    ; CE2E
    STA $03                     ; CE30
    LDA #$08                    ; CE32
    STA $06                     ; CE34
    LDA #$02                    ; CE36
    STA $07                     ; CE38
    JSR QueueScreenBlock        ; CE3A
    LDA #$C0                    ; CE3D
    STA $04                     ; CE3F
    LDA #$09                    ; CE41
    STA $05                     ; CE43
    LDA #$CC                    ; CE45
    STA $02                     ; CE47
    LDA #$01                    ; CE49
    STA $03                     ; CE4B
    LDA #$08                    ; CE4D
    STA $06                     ; CE4F
    LDA #$02                    ; CE51
    STA $07                     ; CE53
    JSR QueueScreenBlock_2      ; CE55
LCE58:
    JSR EndFrame                ; CE58
    LDA MessageTimer            ; CE5B
    CMP #$00                    ; CE5E
    BEQ LCE68                   ; CE60
    DEC MessageTimer            ; CE62
    JMP LCE58                   ; CE65
LCE68:
    LDA #$30                    ; CE68
    STA MessageTimer            ; CE6A
    RTS                         ; CE6D
DrawPauseText:
; queues an 8x2 stage block at PPU $01CC and ends the frame
    LDA #$C8                    ; CE6E
    STA $04                     ; CE70
    LDA #$09                    ; CE72
    STA $05                     ; CE74
    LDA #$CC                    ; CE76
    STA $02                     ; CE78
    LDA #$01                    ; CE7A
    STA $03                     ; CE7C
    LDA #$08                    ; CE7E
    STA $06                     ; CE80
    LDA #$02                    ; CE82
    STA $07                     ; CE84
    JSR QueueScreenBlock        ; CE86
    LDA #$C8                    ; CE89
    STA $04                     ; CE8B
    LDA #$09                    ; CE8D
    STA $05                     ; CE8F
    LDA #$CC                    ; CE91
    STA $02                     ; CE93
    LDA #$01                    ; CE95
    STA $03                     ; CE97
    LDA #$08                    ; CE99
    STA $06                     ; CE9B
    LDA #$02                    ; CE9D
    STA $07                     ; CE9F
    JSR QueueScreenBlock_2      ; CEA1
    JSR EndFrame                ; CEA4
    RTS                         ; CEA7
ShowAllLevelsDone:
; queues stage blocks, then waits for A
    LDA #$C0                    ; CEA8
    STA $04                     ; CEAA
    LDA #$0D                    ; CEAC
    STA $05                     ; CEAE
    LDA #$CA                    ; CEB0
    STA $02                     ; CEB2
    LDA #$01                    ; CEB4
    STA $03                     ; CEB6
    LDA #$08                    ; CEB8
    STA $06                     ; CEBA
    LDA #$02                    ; CEBC
    STA $07                     ; CEBE
    JSR QueueScreenBlock        ; CEC0
    LDA #$C0                    ; CEC3
    STA $04                     ; CEC5
    LDA #$0D                    ; CEC7
    STA $05                     ; CEC9
    LDA #$CA                    ; CECB
    STA $02                     ; CECD
    LDA #$01                    ; CECF
    STA $03                     ; CED1
    LDA #$08                    ; CED3
    STA $06                     ; CED5
    LDA #$02                    ; CED7
    STA $07                     ; CED9
    JSR QueueScreenBlock_2      ; CEDB
    LDA #$C0                    ; CEDE
    CLC                         ; CEE0
    ADC #$08                    ; CEE1
    STA $04                     ; CEE3
    LDA #$0D                    ; CEE5
    STA $05                     ; CEE7
    LDA #$CA                    ; CEE9
    CLC                         ; CEEB
    ADC #$08                    ; CEEC
    STA $02                     ; CEEE
    LDA #$01                    ; CEF0
    STA $03                     ; CEF2
    LDA #$04                    ; CEF4
    STA $06                     ; CEF6
    LDA #$02                    ; CEF8
    STA $07                     ; CEFA
    JSR QueueScreenBlock        ; CEFC
    LDA #$C0                    ; CEFF
    CLC                         ; CF01
    ADC #$08                    ; CF02
    STA $04                     ; CF04
    LDA #$0D                    ; CF06
    STA $05                     ; CF08
    LDA #$CA                    ; CF0A
    CLC                         ; CF0C
    ADC #$08                    ; CF0D
    STA $02                     ; CF0F
    LDA #$01                    ; CF11
    STA $03                     ; CF13
    LDA #$04                    ; CF15
    STA $06                     ; CF17
    LDA #$02                    ; CF19
    STA $07                     ; CF1B
    JSR QueueScreenBlock_2      ; CF1D
LCF20:
    JSR JmpBiosKeyFun           ; CF20
    LDA PadPressed              ; CF23
    AND #$80                    ; CF25
    BNE LCF2F                   ; CF27
    JSR EndFrame                ; CF29
    JMP LCF20                   ; CF2C
LCF2F:
    RTS                         ; CF2F
ShowGameOver:
; queues stage blocks, then waits for A
    LDA #$C4                    ; CF30
    STA $04                     ; CF32
    LDA #$05                    ; CF34
    STA $05                     ; CF36
    LDA #$C6                    ; CF38
    STA $02                     ; CF3A
    LDA #$01                    ; CF3C
    STA $03                     ; CF3E
    LDA #$08                    ; CF40
    STA $06                     ; CF42
    LDA #$02                    ; CF44
    STA $07                     ; CF46
    JSR QueueScreenBlock        ; CF48
    LDA #$C4                    ; CF4B
    STA $04                     ; CF4D
    LDA #$05                    ; CF4F
    STA $05                     ; CF51
    LDA #$C6                    ; CF53
    STA $02                     ; CF55
    LDA #$01                    ; CF57
    STA $03                     ; CF59
    LDA #$08                    ; CF5B
    STA $06                     ; CF5D
    LDA #$02                    ; CF5F
    STA $07                     ; CF61
    JSR QueueScreenBlock_2      ; CF63
    LDA #$C4                    ; CF66
    CLC                         ; CF68
    ADC #$0A                    ; CF69
    STA $04                     ; CF6B
    LDA #$05                    ; CF6D
    STA $05                     ; CF6F
    LDA #$C6                    ; CF71
    CLC                         ; CF73
    ADC #$0C                    ; CF74
    STA $02                     ; CF76
    LDA #$01                    ; CF78
    STA $03                     ; CF7A
    LDA #$08                    ; CF7C
    STA $06                     ; CF7E
    LDA #$02                    ; CF80
    STA $07                     ; CF82
    JSR QueueScreenBlock        ; CF84
    LDA #$C4                    ; CF87
    CLC                         ; CF89
    ADC #$0A                    ; CF8A
    STA $04                     ; CF8C
    LDA #$05                    ; CF8E
    STA $05                     ; CF90
    LDA #$C6                    ; CF92
    CLC                         ; CF94
    ADC #$0C                    ; CF95
    STA $02                     ; CF97
    LDA #$01                    ; CF99
    STA $03                     ; CF9B
    LDA #$08                    ; CF9D
    STA $06                     ; CF9F
    LDA #$02                    ; CFA1
    STA $07                     ; CFA3
    JSR QueueScreenBlock_2      ; CFA5
LCFA8:
    JSR JmpBiosKeyFun           ; CFA8
    LDA PadPressed              ; CFAB
    AND #$80                    ; CFAD
    BNE LCFB7                   ; CFAF
    JSR EndFrame                ; CFB1
    JMP LCFA8                   ; CFB4
LCFB7:
    RTS                         ; CFB7
CheckPuzzleSolved:
; when every piece n sits on socket n and all states are 1, sets $0619 = 1
    LDA #$00                    ; CFB8
    STA WorkX                   ; CFBA
LCFBD:
    LDX WorkX                   ; CFBD
    LDA PieceSocket,X           ; CFC0
    CMP WorkX                   ; CFC3
    BNE LCFFD                   ; CFC6
    INC WorkX                   ; CFC8
    LDA WorkX                   ; CFCB
    CMP #$05                    ; CFCE
    BEQ LCFD5                   ; CFD0
    JMP LCFBD                   ; CFD2
LCFD5:
    LDA PieceState              ; CFD5
    CMP #$01                    ; CFD8
    BNE LCFFD                   ; CFDA
    LDA PieceState+1            ; CFDC
    CMP #$01                    ; CFDF
    BNE LCFFD                   ; CFE1
    LDA PieceState+2            ; CFE3
    CMP #$01                    ; CFE6
    BNE LCFFD                   ; CFE8
    LDA PieceState+3            ; CFEA
    CMP #$01                    ; CFED
    BNE LCFFD                   ; CFEF
    LDA PieceState+4            ; CFF1
    CMP #$01                    ; CFF4
    BNE LCFFD                   ; CFF6
    LDA #$01                    ; CFF8
    STA PlayStatus              ; CFFA
LCFFD:
    RTS                         ; CFFD
ReadCursorPad:
; Up/Down/Left/Right move the cursor one pixel; FindPieceUnderCursor; A pressed: StartPieceMove
    LDA PadHeld                 ; CFFE
    AND #$08                    ; D000
    BEQ LD00E                   ; D002
    LDA CursorY                 ; D004
    CMP #$00                    ; D007
    BEQ LD00E                   ; D009
    DEC CursorY                 ; D00B
LD00E:
    LDA PadHeld                 ; D00E
    AND #$04                    ; D010
    BEQ LD01E                   ; D012
    LDA CursorY                 ; D014
    CMP #$F0                    ; D017
    BEQ LD01E                   ; D019
    INC CursorY                 ; D01B
LD01E:
    LDA PadHeld                 ; D01E
    AND #$02                    ; D020
    BEQ LD02E                   ; D022
    LDA CursorX                 ; D024
    CMP #$00                    ; D027
    BEQ LD02E                   ; D029
    DEC CursorX                 ; D02B
LD02E:
    LDA PadHeld                 ; D02E
    AND #$01                    ; D030
    BEQ LD03E                   ; D032
    LDA CursorX                 ; D034
    CMP #$FF                    ; D037
    BEQ LD03E                   ; D039
    INC CursorX                 ; D03B
LD03E:
    JSR FindPieceUnderCursor    ; D03E
    LDA PadPressed              ; D041
    AND #$80                    ; D043
    BEQ LD04A                   ; D045
    JSR StartPieceMove          ; D047
LD04A:
    RTS                         ; D04A
PauseGame:
; sound $10; until Start is pressed again draws the pause text each frame; then DrawBoard
    LDA #$10                    ; D04B
    STA SndRequest              ; D04D
LD050:
    JSR JmpBiosKeyFun           ; D050
    LDA PadPressed              ; D053
    AND #$10                    ; D055
    BNE LD062                   ; D057
    JSR DrawPauseText           ; D059
    JSR EndFrame                ; D05C
    JMP LD050                   ; D05F
LD062:
    JSR DrawBoard               ; D062
    RTS                         ; D065
DrawBoard:
; SetBoardGraphics, then queues the level's picture ($C77F) block by block, columns 0-12 in steps of 4 over rows 0-6, one block per frame
    JSR SetBoardGraphics        ; D066
    JSR GetBoardSource          ; D069
    LDA #$48                    ; D06C
    STA BoardPpuAddr            ; D06E
    LDA #$01                    ; D071
    STA BoardPpuAddr+1          ; D073
    LDA $5000                   ; D076
    LDA #$00                    ; D079
    TAY                         ; D07B
LD07C:
    LDA #$00                    ; D07C
    TAX                         ; D07E
LD07F:
    TXA                         ; D07F
    STA BoardColumn             ; D080
    TYA                         ; D083
    STA BoardRow                ; D084
    JSR GetBoardBlockSource     ; D087
    JSR GetBoardBlockTarget     ; D08A
    JSR QueueBoardBlock         ; D08D
    TXA                         ; D090
    CLC                         ; D091
    ADC #$04                    ; D092
    TAX                         ; D094
    SEC                         ; D095
    SBC #$10                    ; D096
    BCS LD09D                   ; D098
    JMP LD07F                   ; D09A
LD09D:
    INY                         ; D09D
    TYA                         ; D09E
    SEC                         ; D09F
    SBC #$07                    ; D0A0
    BCC LD07C                   ; D0A2
    RTS                         ; D0A4
SetBoardGraphics:
; at level 0 and level 13 (tracked in $0648) loads a stage and the sprite CHR banks and palettes
    LDA Level                   ; D0A5
    BNE LD0E5                   ; D0A8
    LDA BoardGfxSet             ; D0AA
    BEQ LD124                   ; D0AD
    LDA #$00                    ; D0AF
    STA BoardGfxSet             ; D0B1
    LDA #$00                    ; D0B4
    STA StageStartScrollY       ; D0B6
    LDA #$00                    ; D0B8
    STA StageStartScrollX       ; D0BA
    LDA #$00                    ; D0BC
    JSR LoadStageNumber         ; D0BE
    LDA #$0D                    ; D0C1
    STA Addr8000Bank            ; D0C3
    JSR MapRom8000              ; D0C5
    LDA #$00                    ; D0C8
    STA $00                     ; D0CA
    LDA #$00                    ; D0CC
    STA $01                     ; D0CE
    LDA #$0C                    ; D0D0
    STA SprChrSetup             ; D0D2
    JSR SetSpriteChrBanks       ; D0D4
    LDA #$45                    ; D0D7
    STA $04                     ; D0D9
    LDA #$85                    ; D0DB
    STA $05                     ; D0DD
    JSR LoadPaletteBlocks       ; D0DF
    JMP LD124                   ; D0E2
LD0E5:
    LDA Level                   ; D0E5
    CMP #$0D                    ; D0E8
    BNE LD124                   ; D0EA
    LDA BoardGfxSet             ; D0EC
    BNE LD124                   ; D0EF
    LDA #$01                    ; D0F1
    STA BoardGfxSet             ; D0F3
    LDA #$00                    ; D0F6
    STA StageStartScrollY       ; D0F8
    LDA #$00                    ; D0FA
    STA StageStartScrollX       ; D0FC
    LDA #$01                    ; D0FE
    JSR LoadStageNumber         ; D100
    LDA #$0D                    ; D103
    STA Addr8000Bank            ; D105
    JSR MapRom8000              ; D107
    LDA #$00                    ; D10A
    STA $00                     ; D10C
    LDA #$00                    ; D10E
    STA $01                     ; D110
    LDA #$0C                    ; D112
    STA SprChrSetup             ; D114
    JSR SetSpriteChrBanks       ; D116
    LDA #$45                    ; D119
    STA $04                     ; D11B
    LDA #$85                    ; D11D
    STA $05                     ; D11F
    JSR LoadPaletteBlocks       ; D121
LD124:
    RTS                         ; D124
GetBoardSource:
; level $0618 -> screen-block offset $0640/$0641 from $C77F
    TXA                         ; D125
    PHA                         ; D126
    TYA                         ; D127
    PHA                         ; D128
    LDA Level                   ; D129
    ASL A                       ; D12C
    TAX                         ; D12D
    LDA LC77F,X                 ; D12E
    STA BoardSrcOffset          ; D131
    LDA LC780,X                 ; D134
    STA BoardSrcOffset+1        ; D137
    PLA                         ; D13A
    TAY                         ; D13B
    PLA                         ; D13C
    TAX                         ; D13D
    RTS                         ; D13E
QueueBoardBlock:
; QueueScreenBlock and QueueScreenBlock_2 from $0640/$0641 to $0642/$0643, then EndFrame
    LDA BoardSrcOffset          ; D13F
    STA $04                     ; D142
    LDA BoardSrcOffset+1        ; D144
    STA $05                     ; D147
    LDA BoardPpuAddr            ; D149
    STA $02                     ; D14C
    LDA BoardPpuAddr+1          ; D14E
    STA $03                     ; D151
    LDA #$04                    ; D153
    STA $06                     ; D155
    LDA #$02                    ; D157
    STA $07                     ; D159
    JSR QueueScreenBlock        ; D15B
    LDA BoardSrcOffset          ; D15E
    STA $04                     ; D161
    LDA BoardSrcOffset+1        ; D163
    STA $05                     ; D166
    LDA BoardPpuAddr            ; D168
    STA $02                     ; D16B
    LDA BoardPpuAddr+1          ; D16D
    STA $03                     ; D170
    LDA #$04                    ; D172
    STA $06                     ; D174
    LDA #$02                    ; D176
    STA $07                     ; D178
    JSR QueueScreenBlock_2      ; D17A
    JSR EndFrame                ; D17D
    RTS                         ; D180
GetBoardBlockSource:
; $0640/$0641 = level offset + row $0645 * $40 + column $0644
    TXA                         ; D181
    PHA                         ; D182
    TYA                         ; D183
    PHA                         ; D184
    JSR GetBoardSource          ; D185
    LDA BoardRow                ; D188
    BEQ LD1A3                   ; D18B
    TAY                         ; D18D
LD18E:
    LDA BoardSrcOffset          ; D18E
    CLC                         ; D191
    ADC #$40                    ; D192
    STA BoardSrcOffset          ; D194
    LDA BoardSrcOffset+1        ; D197
    ADC #$00                    ; D19A
    STA BoardSrcOffset+1        ; D19C
    DEY                         ; D19F
    TYA                         ; D1A0
    BNE LD18E                   ; D1A1
LD1A3:
    LDA BoardSrcOffset          ; D1A3
    CLC                         ; D1A6
    ADC BoardColumn             ; D1A7
    STA BoardSrcOffset          ; D1AA
    LDA BoardSrcOffset+1        ; D1AD
    ADC #$00                    ; D1B0
    STA BoardSrcOffset+1        ; D1B2
    PLA                         ; D1B5
    TAY                         ; D1B6
    PLA                         ; D1B7
    TAX                         ; D1B8
    RTS                         ; D1B9
GetBoardBlockTarget:
; $0642/$0643 = base + row $0645 * $40 + column $0644
    TXA                         ; D1BA
    PHA                         ; D1BB
    TYA                         ; D1BC
    PHA                         ; D1BD
    LDA #$48                    ; D1BE
    STA BoardPpuAddr            ; D1C0
    LDA #$01                    ; D1C3
    STA BoardPpuAddr+1          ; D1C5
    LDA BoardRow                ; D1C8
    BEQ LD1E3                   ; D1CB
    TAY                         ; D1CD
LD1CE:
    LDA BoardPpuAddr            ; D1CE
    CLC                         ; D1D1
    ADC #$40                    ; D1D2
    STA BoardPpuAddr            ; D1D4
    LDA BoardPpuAddr+1          ; D1D7
    ADC #$00                    ; D1DA
    STA BoardPpuAddr+1          ; D1DC
    DEY                         ; D1DF
    TYA                         ; D1E0
    BNE LD1CE                   ; D1E1
LD1E3:
    LDA BoardPpuAddr            ; D1E3
    CLC                         ; D1E6
    ADC BoardColumn             ; D1E7
    STA BoardPpuAddr            ; D1EA
    LDA BoardPpuAddr+1          ; D1ED
    ADC #$00                    ; D1F0
    STA BoardPpuAddr+1          ; D1F2
    PLA                         ; D1F5
    TAY                         ; D1F6
    PLA                         ; D1F7
    TAX                         ; D1F8
    RTS                         ; D1F9
    .byte $00,$00,$FA,$FF,$F4,$FF,$EE,$FF,$E7,$FF,$E1,$FF,$DB,$FF,$D5,$FF
    .byte $CF,$FF,$C8,$FF,$C2,$FF,$BC,$FF,$B6,$FF,$B0,$FF,$AA,$FF,$A4,$FF
    .byte $9F,$FF,$99,$FF,$93,$FF,$8D,$FF,$88,$FF,$82,$FF,$7D,$FF,$78,$FF
    .byte $72,$FF,$6D,$FF,$68,$FF,$63,$FF,$5E,$FF,$59,$FF,$55,$FF,$50,$FF
    .byte $4B,$FF,$47,$FF,$43,$FF,$3F,$FF,$3B,$FF,$37,$FF,$33,$FF,$2F,$FF
    .byte $2C,$FF,$28,$FF,$25,$FF,$22,$FF,$1F,$FF,$1C,$FF,$19,$FF,$16,$FF
    .byte $14,$FF,$12,$FF,$0F,$FF,$0D,$FF,$0C,$FF,$0A,$FF,$08,$FF,$07,$FF
    .byte $05,$FF,$04,$FF,$03,$FF,$02,$FF,$02,$FF,$01,$FF,$01,$FF,$01,$FF
    .byte $00,$FF,$01,$FF,$01,$FF,$01,$FF,$02,$FF,$02,$FF,$03,$FF,$04,$FF
    .byte $05,$FF,$07,$FF,$08,$FF,$0A,$FF,$0C,$FF,$0D,$FF,$0F,$FF,$12,$FF
    .byte $14,$FF,$16,$FF,$19,$FF,$1C,$FF,$1F,$FF,$22,$FF,$25,$FF,$28,$FF
    .byte $2C,$FF,$2F,$FF,$33,$FF,$37,$FF,$3B,$FF,$3F,$FF,$43,$FF,$47,$FF
    .byte $4B,$FF,$50,$FF,$55,$FF,$59,$FF,$5E,$FF,$63,$FF,$68,$FF,$6D,$FF
    .byte $72,$FF,$78,$FF,$7D,$FF,$82,$FF,$88,$FF,$8D,$FF,$93,$FF,$99,$FF
    .byte $9F,$FF,$A4,$FF,$AA,$FF,$B0,$FF,$B6,$FF,$BC,$FF,$C2,$FF,$C8,$FF
    .byte $CF,$FF,$D5,$FF,$DB,$FF,$E1,$FF,$E7,$FF,$EE,$FF,$F4,$FF,$FA,$FF
    .byte $00,$00,$06,$00,$0C,$00,$12,$00,$19,$00,$1F,$00,$25,$00,$2B,$00
    .byte $31,$00,$38,$00,$3E,$00,$44,$00,$4A,$00,$50,$00,$56,$00,$5C,$00
    .byte $61,$00,$67,$00,$6D,$00,$73,$00,$78,$00,$7E,$00,$83,$00,$88,$00
    .byte $8E,$00,$93,$00,$98,$00,$9D,$00,$A2,$00,$A7,$00,$AB,$00,$B0,$00
    .byte $B5,$00,$B9,$00,$BD,$00,$C1,$00,$C5,$00,$C9,$00,$CD,$00,$D1,$00
    .byte $D4,$00,$D8,$00,$DB,$00,$DE,$00,$E1,$00,$E4,$00,$E7,$00,$EA,$00
    .byte $EC,$00,$EE,$00,$F1,$00,$F3,$00,$F4,$00,$F6,$00,$F8,$00,$F9,$00
    .byte $FB,$00,$FC,$00,$FD,$00,$FE,$00,$FE,$00,$FF,$00,$FF,$00,$FF,$00
; data region $23D37A-$23D37B (unused): entry 192 ($0100) of the 256-word sine table at $D1FA (word k = -256*sin(k*2*pi/256), the same bytes as Bird Craze's table at $C770); nothing in this game refers to $D1FA or $D3FA (no word, immediate pair or operand)
    .byte $00,$01,$FF,$00,$FF,$00,$FF,$00,$FE,$00,$FE,$00,$FD,$00,$FC,$00
    .byte $FB,$00,$F9,$00,$F8,$00,$F6,$00,$F4,$00,$F3,$00,$F1,$00,$EE,$00
    .byte $EC,$00,$EA,$00,$E7,$00,$E4,$00,$E1,$00,$DE,$00,$DB,$00,$D8,$00
    .byte $D4,$00,$D1,$00,$CD,$00,$C9,$00,$C5,$00,$C1,$00,$BD,$00,$B9,$00
    .byte $B5,$00,$B0,$00,$AB,$00,$A7,$00,$A2,$00,$9D,$00,$98,$00,$93,$00
    .byte $8E,$00,$88,$00,$83,$00,$7E,$00,$78,$00,$73,$00,$6D,$00,$67,$00
    .byte $61,$00,$5C,$00,$56,$00,$50,$00,$4A,$00,$44,$00,$3E,$00,$38,$00
    .byte $31,$00,$2B,$00,$25,$00,$1F,$00,$19,$00,$12,$00,$0C,$00,$06,$00
; data region $23D3FA-$23D3FB (unused): entry 0 ($0100) of the 256-word cosine table at $D3FA (word k = 256*cos(k*2*pi/256), the same bytes as Bird Craze's table at $C970); nothing in this game refers to it
    .byte $00,$01,$FF,$00,$FF,$00,$FF,$00,$FE,$00,$FE,$00,$FD,$00,$FC,$00
    .byte $FB,$00,$F9,$00,$F8,$00,$F6,$00,$F4,$00,$F3,$00,$F1,$00,$EE,$00
    .byte $EC,$00,$EA,$00,$E7,$00,$E4,$00,$E1,$00,$DE,$00,$DB,$00,$D8,$00
    .byte $D4,$00,$D1,$00,$CD,$00,$C9,$00,$C5,$00,$C1,$00,$BD,$00,$B9,$00
    .byte $B5,$00,$B0,$00,$AB,$00,$A7,$00,$A2,$00,$9D,$00,$98,$00,$93,$00
    .byte $8E,$00,$88,$00,$83,$00,$7E,$00,$78,$00,$73,$00,$6D,$00,$67,$00
    .byte $61,$00,$5C,$00,$56,$00,$50,$00,$4A,$00,$44,$00,$3E,$00,$38,$00
    .byte $31,$00,$2B,$00,$25,$00,$1F,$00,$19,$00,$12,$00,$0C,$00,$06,$00
    .byte $00,$00,$FA,$FF,$F4,$FF,$EE,$FF,$E7,$FF,$E1,$FF,$DB,$FF,$D5,$FF
    .byte $CF,$FF,$C8,$FF,$C2,$FF,$BC,$FF,$B6,$FF,$B0,$FF,$AA,$FF,$A4,$FF
    .byte $9F,$FF,$99,$FF,$93,$FF,$8D,$FF,$88,$FF,$82,$FF,$7D,$FF,$78,$FF
    .byte $72,$FF,$6D,$FF,$68,$FF,$63,$FF,$5E,$FF,$59,$FF,$55,$FF,$50,$FF
    .byte $4B,$FF,$47,$FF,$43,$FF,$3F,$FF,$3B,$FF,$37,$FF,$33,$FF,$2F,$FF
    .byte $2C,$FF,$28,$FF,$25,$FF,$22,$FF,$1F,$FF,$1C,$FF,$19,$FF,$16,$FF
    .byte $14,$FF,$12,$FF,$0F,$FF,$0D,$FF,$0C,$FF,$0A,$FF,$08,$FF,$07,$FF
    .byte $05,$FF,$04,$FF,$03,$FF,$02,$FF,$02,$FF,$01,$FF,$01,$FF,$01,$FF
    .byte $00,$FF,$01,$FF,$01,$FF,$01,$FF,$02,$FF,$02,$FF,$03,$FF,$04,$FF
    .byte $05,$FF,$07,$FF,$08,$FF,$0A,$FF,$0C,$FF,$0D,$FF,$0F,$FF,$12,$FF
    .byte $14,$FF,$16,$FF,$19,$FF,$1C,$FF,$1F,$FF,$22,$FF,$25,$FF,$28,$FF
    .byte $2C,$FF,$2F,$FF,$33,$FF,$37,$FF,$3B,$FF,$3F,$FF,$43,$FF,$47,$FF
    .byte $4B,$FF,$50,$FF,$55,$FF,$59,$FF,$5E,$FF,$63,$FF,$68,$FF,$6D,$FF
    .byte $72,$FF,$78,$FF,$7D,$FF,$82,$FF,$88,$FF,$8D,$FF,$93,$FF,$99,$FF
    .byte $9F,$FF,$A4,$FF,$AA,$FF,$B0,$FF,$B6,$FF,$BC,$FF,$C2,$FF,$C8,$FF
    .byte $CF,$FF,$D5,$FF,$DB,$FF,$E1,$FF,$E7,$FF,$EE,$FF,$F4,$FF,$FA,$FF
    .byte $00,$00,$06,$00,$0C,$00,$12,$00,$19,$00,$1F,$00,$25,$00,$2B,$00
    .byte $31,$00,$38,$00,$3E,$00,$44,$00,$4A,$00,$50,$00,$56,$00,$5C,$00
    .byte $61,$00,$67,$00,$6D,$00,$73,$00,$78,$00,$7E,$00,$83,$00,$88,$00
    .byte $8E,$00,$93,$00,$98,$00,$9D,$00,$A2,$00,$A7,$00,$AB,$00,$B0,$00
    .byte $B5,$00,$B9,$00,$BD,$00,$C1,$00,$C5,$00,$C9,$00,$CD,$00,$D1,$00
    .byte $D4,$00,$D8,$00,$DB,$00,$DE,$00,$E1,$00,$E4,$00,$E7,$00,$EA,$00
    .byte $EC,$00,$EE,$00,$F1,$00,$F3,$00,$F4,$00,$F6,$00,$F8,$00,$F9,$00
    .byte $FB,$00,$FC,$00,$FD,$00,$FE,$00,$FE,$00,$FF,$00,$FF,$00,$FF,$00
; data region $23D5FA-$23D6FA (unused): arctangent table, 257 bytes: entry i = floor(atan(i/256) * 128/pi), the angle in 1/256 turns ($00-$20); the same bytes as Earth'sstarfighter's table at $8E28 (file $080E28) that its GetAimAngle ($D929) reads; nothing in this game refers to $D5FA (no word, immediate pair or operand)
    .byte $00,$00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$02,$02,$02
    .byte $02,$02,$02,$03,$03,$03,$03,$03,$03,$03,$04,$04,$04,$04,$04,$04
    .byte $05,$05,$05,$05,$05,$05,$06,$06,$06,$06,$06,$06,$06,$07,$07,$07
    .byte $07,$07,$07,$08,$08,$08,$08,$08,$08,$08,$09,$09,$09,$09,$09,$09
    .byte $09,$0A,$0A,$0A,$0A,$0A,$0A,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0C,$0C
    .byte $0C,$0C,$0C,$0C,$0C,$0D,$0D,$0D,$0D,$0D,$0D,$0D,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$10,$10,$10,$10,$10
    .byte $10,$10,$11,$11,$11,$11,$11,$11,$11,$11,$12,$12,$12,$12,$12,$12
    .byte $12,$13,$13,$13,$13,$13,$13,$13,$13,$14,$14,$14,$14,$14,$14,$14
    .byte $14,$14,$15,$15,$15,$15,$15,$15,$15,$15,$16,$16,$16,$16,$16,$16
    .byte $16,$16,$16,$17,$17,$17,$17,$17,$17,$17,$17,$17,$18,$18,$18,$18
    .byte $18,$18,$18,$18,$18,$19,$19,$19,$19,$19,$19,$19,$19,$19,$1A,$1A
    .byte $1A,$1A,$1A,$1A,$1A,$1A,$1A,$1A,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$1B
    .byte $1B,$1B,$1B,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1D,$1D,$1D
    .byte $1D,$1D,$1D,$1D,$1D,$1D,$1D,$1D,$1D,$1E,$1E,$1E,$1E,$1E,$1E,$1E
    .byte $1E,$1E,$1E,$1E,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F
    .byte $20
LD6FB:
    .byte $00
LD6FC:
    .byte $00
LD6FD:
    .byte $00
LD6FE:
    .byte $00
LD6FF:
    .byte $00
LD700:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; D701
    CLD                         ; D703
    SEI                         ; D704
    LDX #$FF                    ; D705
    TXS                         ; D707
    LDA #$00                    ; D708
    STA PPUCTRL                 ; D70A
    STA PPUMASK                 ; D70D
    STA PPUSCROLL               ; D710
    STA PPUSCROLL               ; D713
    STA VT_TIMER_IRQOFF         ; D716
    LDA #$00                    ; D719
    STA SND_CHN                 ; D71B
    LDA #$C0                    ; D71E
    STA JOY2                    ; D720
LD723:
    LDA PPUSTATUS               ; D723
    BMI LD723                   ; D726
LD728:
    LDA PPUSTATUS               ; D728
    BPL LD728                   ; D72B
    LDA #$3F                    ; D72D
    STA PPUADDR                 ; D72F
    LDA #$00                    ; D732
    STA PPUADDR                 ; D734
    LDX #$00                    ; D737
LD739:
    LDA #$0E                    ; D739
    STA PPUDATA                 ; D73B
    INX                         ; D73E
    BNE LD739                   ; D73F
    TYA                         ; D741
    PHA                         ; D742
    LDA LD6FB,Y                 ; D743
    PHA                         ; D746
    LDA LD6FC,Y                 ; D747
    PHA                         ; D74A
    LDA LD6FD,Y                 ; D74B
    PHA                         ; D74E
    LDA LD6FE,Y                 ; D74F
    PHA                         ; D752
    LDA LD6FF,Y                 ; D753
    PHA                         ; D756
    LDA LD700,Y                 ; D757
    PHA                         ; D75A
    LDX #$00                    ; D75B
LD75D:
    LDA LD76F,X                 ; D75D
    STA MapRowStrip,X           ; D760
    INX                         ; D763
    TXA                         ; D764
    CLC                         ; D765
    ADC #$6F                    ; D766
    CMP #$9B                    ; D768
    BNE LD75D                   ; D76A
    JMP MapRowStrip             ; D76C
LD76F:
    .incbin "baserom.bin", $23D76F, $0891   ; never accessed in recorded play
