# Mai Gia Bao - 25520138 
# Ma nguon 2 -- thu tuc tier
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
.text
.globl main
main:
  li   $v0, 4
  la   $a0, prompt
  syscall
  li   $v0, 5           # doc kWh, ket qua o $v0
  syscall
  # >>> dat tham so va goi tier
  add  $a0, $v0, $zero  # chuyen gia tri kWh vua nhap sang $a0
  jal  tier
  add  $t0, $v0, $zero  # luu tam bac gia vao $t0 de tranh bi syscall ghi de
  # >>> in "Bac: " roi in ket qua cua tier
  li   $v0, 4
  la   $a0, msg
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 10
  syscall
# tier: $a0 = dien nang (kWh), tra ve $v0 = bac gia (1..4)
# Thanh ghi su dung: $t1, $v0
tier:
  # >>> xac dinh bac theo Bang 2
  slti $t1, $a0, 101    # neu kWh < 101 (0..100) thi $t1 = 1
  bne  $t1, $zero, bac1 
  slti $t1, $a0, 151    # neu kWh < 151 (101..150) thi $t1 = 1
  bne  $t1, $zero, bac2
  slti $t1, $a0, 201    # neu kWh < 201 (151..200) thi $t1 = 1
  bne  $t1, $zero, bac3
  li   $v0, 4           # tu 201 tro len -> bac 4
  jr   $ra
bac1:
  li   $v0, 1
  jr   $ra
bac2:
  li   $v0, 2
  jr   $ra
bac3:
  li   $v0, 3
  jr   $ra