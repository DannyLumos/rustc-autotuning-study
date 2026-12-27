00000000000012c0 <init_array>:
    12c0:      	pushq	%rbp
    12c1:      	movq	%rsp, %rbp
    12c4:      	movq	%r8, -0x30(%rbp)
    12c8:      	movq	%rcx, -0x28(%rbp)
    12cc:      	movq	%rdx, -0x20(%rbp)
    12d0:      	movq	%rsi, -0x18(%rbp)
    12d4:      	movq	%rdi, -0x10(%rbp)
    12d8:      	xorl	%eax, %eax
    12da:      	movl	%eax, -0x4(%rbp)
    12dd:      	jmp	0x12df <init_array+0x1f>
    12df:      	movq	-0x28(%rbp), %rdx
    12e3:      	movq	-0x20(%rbp), %rdi
    12e7:      	movq	-0x18(%rbp), %r8
    12eb:      	movq	-0x10(%rbp), %rax
    12ef:      	movl	-0x4(%rbp), %ecx
    12f2:      	movl	%ecx, -0x74(%rbp)
    12f5:      	cvtsi2sd	%ecx, %xmm0
    12f9:      	movsd	0xd07(%rip), %xmm1      # 0x2008 <_IO_stdin_used+0x8>
    1301:      	divsd	%xmm1, %xmm0
    1305:      	movl	%ecx, %esi
    1307:      	movq	%rsi, -0x70(%rbp)
    130b:      	movsd	%xmm0, (%rax,%rsi,8)
    1310:      	movl	%ecx, %r9d
    1313:      	incl	%r9d
    1316:      	movl	%r9d, -0x64(%rbp)
    131a:      	xorl	%eax, %eax
    131c:      	movl	%r9d, %r10d
    131f:      	subl	$0x7d0, %r10d           # imm = 0x7D0
    1326:      	cmovel	%eax, %r9d
    132a:      	cvtsi2sd	%r9d, %xmm0
    132f:      	divsd	%xmm1, %xmm0
    1333:      	movsd	%xmm0, (%r8,%rsi,8)
    1339:      	movl	%ecx, %r8d
    133c:      	addl	$0xfffff833, %r8d       # imm = 0xFFFFF833
    1343:      	movl	%ecx, %r9d
    1346:      	addl	$0x3, %r9d
    134a:      	movl	%ecx, %r10d
    134d:      	subl	$0x7cd, %r10d           # imm = 0x7CD
    1354:      	cmovbl	%r9d, %r8d
    1358:      	cvtsi2sd	%r8d, %xmm0
    135d:      	divsd	%xmm1, %xmm0
    1361:      	movsd	%xmm0, (%rdi,%rsi,8)
    1366:      	movl	%ecx, %edi
    1368:      	addl	$0xfffff834, %edi       # imm = 0xFFFFF834
    136e:      	movl	%ecx, %r8d
    1371:      	addl	$0x4, %r8d
    1375:      	movl	%ecx, %r9d
    1378:      	subl	$0x7cc, %r9d            # imm = 0x7CC
    137f:      	cmovbl	%r8d, %edi
    1383:      	cvtsi2sd	%edi, %xmm0
    1387:      	divsd	%xmm1, %xmm0
    138b:      	movsd	%xmm0, (%rdx,%rsi,8)
    1390:      	movd	%ecx, %xmm0
    1394:      	pshufd	$0x50, %xmm0, %xmm0     # xmm0 = xmm0[0,0,1,1]
    1399:      	movaps	%xmm0, -0x60(%rbp)
    139d:      	movaps	0xc7c(%rip), %xmm0      # 0x2020 <_IO_stdin_used+0x20>
    13a4:      	movl	%eax, -0x44(%rbp)
    13a7:      	movaps	%xmm0, -0x40(%rbp)
    13ab:      	jmp	0x13ad <init_array+0xed>
    13ad:      	movaps	-0x40(%rbp), %xmm0
    13b1:      	movl	-0x44(%rbp), %eax
    13b4:      	movq	-0x30(%rbp), %rcx
    13b8:      	movq	-0x70(%rbp), %rsi
    13bc:      	movaps	-0x60(%rbp), %xmm1
    13c0:      	movaps	%xmm0, %xmm3
    13c3:      	pmuludq	%xmm1, %xmm3
    13c7:      	pshufd	$0xf5, %xmm1, %xmm1     # xmm1 = xmm1[1,1,3,3]
    13cc:      	pshufd	$0xf5, %xmm0, %xmm2     # xmm2 = xmm0[1,1,3,3]
    13d1:      	pmuludq	%xmm1, %xmm2
    13d5:      	movaps	%xmm3, %xmm1
    13d8:      	punpckldq	%xmm2, %xmm1    # xmm1 = xmm1[0],xmm2[0],xmm1[1],xmm2[1]
    13dc:      	movaps	0xc4d(%rip), %xmm4      # 0x2030 <_IO_stdin_used+0x30>
    13e3:      	pmuludq	%xmm4, %xmm3
    13e7:      	pshufd	$0xed, %xmm3, %xmm3     # xmm3 = xmm3[1,3,2,3]
    13ec:      	pmuludq	%xmm4, %xmm2
    13f0:      	pshufd	$0xed, %xmm2, %xmm2     # xmm2 = xmm2[1,3,2,3]
    13f5:      	punpckldq	%xmm2, %xmm3    # xmm3 = xmm3[0],xmm2[0],xmm3[1],xmm2[1]
    13f9:      	psrld	$0x7, %xmm3
    13fe:      	movaps	0xc3b(%rip), %xmm4      # 0x2040 <_IO_stdin_used+0x40>
    1405:      	movaps	%xmm3, %xmm2
    1408:      	pmuludq	%xmm4, %xmm2
    140c:      	pshufd	$0xf5, %xmm3, %xmm3     # xmm3 = xmm3[1,1,3,3]
    1411:      	pmuludq	%xmm4, %xmm3
    1415:      	punpckldq	%xmm3, %xmm2    # xmm2 = xmm2[0],xmm3[0],xmm2[1],xmm3[1]
    1419:      	psubd	%xmm2, %xmm1
    141d:      	cvtdq2pd	%xmm1, %xmm1
    1421:      	movapd	0xc27(%rip), %xmm2      # 0x2050 <_IO_stdin_used+0x50>
    1429:      	divpd	%xmm2, %xmm1
    142d:      	movl	%eax, %edx
    142f:      	imulq	$0x3e80, %rsi, %rsi     # imm = 0x3E80
    1436:      	addq	%rsi, %rcx
    1439:      	movupd	%xmm1, (%rcx,%rdx,8)
    143e:      	addl	$0x2, %eax
    1441:      	movaps	0xc18(%rip), %xmm1      # 0x2060 <_IO_stdin_used+0x60>
    1448:      	paddd	%xmm1, %xmm0
    144c:      	movl	%eax, %ecx
    144e:      	subl	$0x7d0, %ecx            # imm = 0x7D0
    1454:      	movl	%eax, -0x44(%rbp)
    1457:      	movaps	%xmm0, -0x40(%rbp)
    145b:      	jne	0x13ad <init_array+0xed>
    1461:      	jmp	0x1463 <init_array+0x1a3>
    1463:      	movl	-0x64(%rbp), %eax
    1466:      	movl	-0x74(%rbp), %ecx
    1469:      	cmpl	$0x7cf, %ecx            # imm = 0x7CF
    146f:      	movl	%eax, -0x4(%rbp)
    1472:      	jb	0x12df <init_array+0x1f>
    1478:      	popq	%rbp
    1479:      	retq
    147a:      	nopw	(%rax,%rax)




0000000000001480 <kernel_mvt>:
    1480:      	pushq	%rbp
    1481:      	movq	%rsp, %rbp
    1484:      	movq	%r8, -0x30(%rbp)
    1488:      	movq	%rcx, -0x28(%rbp)
    148c:      	movq	%rdx, -0x20(%rbp)
    1490:      	movq	%rsi, -0x18(%rbp)
    1494:      	movq	%rdi, -0x10(%rbp)
    1498:      	xorl	%eax, %eax
    149a:      	movl	%eax, -0x4(%rbp)
    149d:      	jmp	0x149f <kernel_mvt+0x1f>
    149f:      	movl	-0x4(%rbp), %eax
    14a2:      	movl	%eax, -0x38(%rbp)
    14a5:      	xorl	%eax, %eax
    14a7:      	movl	%eax, -0x34(%rbp)
    14aa:      	movl	-0x34(%rbp), %ecx
    14ad:      	movq	-0x10(%rbp), %rax
    14b1:      	movq	-0x20(%rbp), %rsi
    14b5:      	movq	-0x30(%rbp), %r8
    14b9:      	movl	-0x38(%rbp), %edx
    14bc:      	movl	%edx, %edx
    14be:      	movsd	(%rax,%rdx,8), %xmm1
    14c3:      	movl	%ecx, %edi
    14c5:      	imulq	$0x3e80, %rdx, %r9      # imm = 0x3E80
    14cc:      	addq	%r9, %r8
    14cf:      	movq	%rdi, %r9
    14d2:      	shlq	$0x3, %r9
    14d6:      	addq	%r9, %r8
    14d9:      	movsd	(%r8), %xmm0
    14de:      	movsd	(%rsi,%rdi,8), %xmm2
    14e3:      	mulsd	%xmm2, %xmm0
    14e7:      	addsd	%xmm1, %xmm0
    14eb:      	movsd	%xmm0, (%rax,%rdx,8)
    14f0:      	movl	%ecx, %eax
    14f2:      	addl	$0x1, %eax
    14f5:      	cmpl	$0x7cf, %ecx            # imm = 0x7CF
    14fb:      	movl	%eax, -0x34(%rbp)
    14fe:      	jb	0x14aa <kernel_mvt+0x2a>
    1500:      	movl	-0x38(%rbp), %edx
    1503:      	movl	%edx, %ecx
    1505:      	addl	$0x1, %ecx
    1508:      	xorl	%eax, %eax
    150a:      	cmpl	$0x7cf, %edx            # imm = 0x7CF
    1510:      	movl	%ecx, -0x4(%rbp)
    1513:      	movl	%eax, -0x3c(%rbp)
    1516:      	jb	0x149f <kernel_mvt+0x1f>
    1518:      	movl	-0x3c(%rbp), %eax
    151b:      	movl	%eax, -0x44(%rbp)
    151e:      	xorl	%eax, %eax
    1520:      	movl	%eax, -0x40(%rbp)
    1523:      	movl	-0x40(%rbp), %ecx
    1526:      	movq	-0x18(%rbp), %rax
    152a:      	movq	-0x28(%rbp), %rsi
    152e:      	movq	-0x30(%rbp), %r8
    1532:      	movl	-0x44(%rbp), %edx
    1535:      	movl	%edx, %edx
    1537:      	movsd	(%rax,%rdx,8), %xmm1
    153c:      	movl	%ecx, %edi
    153e:      	imulq	$0x3e80, %rdi, %r9      # imm = 0x3E80
    1545:      	addq	%r9, %r8
    1548:      	movq	%rdx, %r9
    154b:      	shlq	$0x3, %r9
    154f:      	addq	%r9, %r8
    1552:      	movsd	(%r8), %xmm0
    1557:      	movsd	(%rsi,%rdi,8), %xmm2
    155c:      	mulsd	%xmm2, %xmm0
    1560:      	addsd	%xmm1, %xmm0
    1564:      	movsd	%xmm0, (%rax,%rdx,8)
    1569:      	movl	%ecx, %eax
    156b:      	addl	$0x1, %eax
    156e:      	cmpl	$0x7cf, %ecx            # imm = 0x7CF
    1574:      	movl	%eax, -0x40(%rbp)
    1577:      	jb	0x1523 <kernel_mvt+0xa3>
    1579:      	movl	-0x44(%rbp), %ecx
    157c:      	movl	%ecx, %eax
    157e:      	addl	$0x1, %eax
    1581:      	cmpl	$0x7cf, %ecx            # imm = 0x7CF
    1587:      	movl	%eax, -0x3c(%rbp)
    158a:      	jb	0x1518 <kernel_mvt+0x98>
    158c:      	popq	%rbp
    158d:      	retq
    158e:      	nop
