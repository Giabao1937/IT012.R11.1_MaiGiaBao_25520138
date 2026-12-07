# Mai Gia Bao - 25520138 - Phan Mo Rong (De quy)

.data
usage_arr: .word 95, 110, 140, 165, 205, 240, 255, 230, 185, 150, 120, 100
msg:       .asciiz "Tong de quy: "

.text
.globl main
main:
  la   $a0, usage_arr
  li   $a1, 12
  jal  sum_rec

  add  $t0, $v0, $zero
  li   $v0, 4
  la   $a0, msg
  syscall

  li   $v0, 1
  add  $a0, $t0, $zero
  syscall

  li   $v0, 10
  syscall

# sum_rec:
# Tham so: $a0 = dia chi phan tu dau, $a1 = so phan tu n
# Gia tri tra ve: $v0 = tong n phan tu
# Thanh ghi su dung: $ra, $s0 (da bao toan tren stack)
sum_rec:
  # Truong hop co so: neu n == 0 thi tra ve 0
  bne  $a1, $zero, rec_step
  li   $v0, 0
  jr   $ra

rec_step:
  addi $sp, $sp, -8    
  sw   $ra, 4($sp)      
  sw   $s0, 0($sp)   

  lw   $s0, 0($a0)      

  addi $a0, $a0, 4      
  addi $a1, $a1, -1     
  jal  sum_rec          

  add  $v0, $s0, $v0    

  lw   $s0, 0($sp)      
  lw   $ra, 4($sp)      
  addi $sp, $sp, 8      
  jr   $ra