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
    12dd:      	jmp	0x12f4 <init_array+0x34>
    12df:      	movl	-0x34(%rbp), %eax
    12e2:      	movl	-0x38(%rbp), %ecx
    12e5:      	cmpl	$0x7cf, %ecx            # imm = 0x7CF
    12eb:      	movl	%eax, -0x4(%rbp)
    12ee:      	jae	0x140d <init_array+0x14d>
    12f4:      	movq	-0x28(%rbp), %rax
    12f8:      	movq	-0x20(%rbp), %rdx
    12fc:      	movq	-0x18(%rbp), %rsi
    1300:      	movq	-0x10(%rbp), %r8
    1304:      	movl	-0x4(%rbp), %edi
    1307:      	movl	%edi, -0x38(%rbp)
    130a:      	cvtsi2sd	%edi, %xmm0
    130e:      	movsd	0xcf2(%rip), %xmm1      # 0x2008 <_IO_stdin_used+0x8>
    1316:      	divsd	%xmm1, %xmm0
    131a:      	movl	%edi, %ecx
    131c:      	movq	%rcx, -0x48(%rbp)
    1320:      	movsd	%xmm0, (%r8,%rcx,8)
    1326:      	movl	%edi, %r8d
    1329:      	incl	%r8d
    132c:      	movl	%r8d, -0x34(%rbp)
    1330:      	xorl	%r9d, %r9d
    1333:      	movl	%r8d, %r10d
    1336:      	subl	$0x7d0, %r10d           # imm = 0x7D0
    133d:      	cmovel	%r9d, %r8d
    1341:      	cvtsi2sd	%r8d, %xmm0
    1346:      	divsd	%xmm1, %xmm0
    134a:      	movsd	%xmm0, (%rsi,%rcx,8)
    134f:      	movl	%edi, %esi
    1351:      	addl	$0xfffff833, %esi       # imm = 0xFFFFF833
    1357:      	movl	%edi, %r8d
    135a:      	addl	$0x3, %r8d
    135e:      	movl	%edi, %r9d
    1361:      	subl	$0x7cd, %r9d            # imm = 0x7CD
    1368:      	cmovbl	%r8d, %esi
    136c:      	cvtsi2sd	%esi, %xmm0
    1370:      	divsd	%xmm1, %xmm0
    1374:      	movsd	%xmm0, (%rdx,%rcx,8)
    1379:      	movl	%edi, %edx
    137b:      	addl	$0xfffff834, %edx       # imm = 0xFFFFF834
    1381:      	movl	%edi, %esi
    1383:      	addl	$0x4, %esi
    1386:      	subl	$0x7cc, %edi            # imm = 0x7CC
    138c:      	cmovbl	%esi, %edx
    138f:      	cvtsi2sd	%edx, %xmm0
    1393:      	movsd	0xc6d(%rip), %xmm1      # 0x2008 <_IO_stdin_used+0x8>
    139b:      	divsd	%xmm1, %xmm0
    139f:      	movsd	%xmm0, (%rax,%rcx,8)
    13a4:      	xorl	%eax, %eax
    13a6:      	movl	%eax, -0x3c(%rbp)
    13a9:      	movl	-0x3c(%rbp), %ecx
    13ac:      	movq	-0x30(%rbp), %rax
    13b0:      	movq	-0x48(%rbp), %rsi
    13b4:      	movl	-0x38(%rbp), %edi
    13b7:      	movl	%ecx, %edx
    13b9:      	imull	%edi, %edx
    13bc:      	movl	%edx, %edi
    13be:      	imulq	$0x10624dd3, %rdi, %rdi # imm = 0x10624DD3
    13c5:      	shrq	$0x27, %rdi
    13c9:      	imull	$0x7d0, %edi, %edi      # imm = 0x7D0
    13cf:      	subl	%edi, %edx
    13d1:      	cvtsi2sd	%edx, %xmm0
    13d5:      	movsd	0xc2b(%rip), %xmm1      # 0x2008 <_IO_stdin_used+0x8>
    13dd:      	divsd	%xmm1, %xmm0
    13e1:      	movl	%ecx, %edx
    13e3:      	imulq	$0x3e80, %rsi, %rsi     # imm = 0x3E80
    13ea:      	addq	%rsi, %rax
    13ed:      	shlq	$0x3, %rdx
    13f1:      	addq	%rdx, %rax
    13f4:      	movsd	%xmm0, (%rax)
    13f8:      	movl	%ecx, %eax
    13fa:      	addl	$0x1, %eax
    13fd:      	cmpl	$0x7cf, %ecx            # imm = 0x7CF
    1403:      	movl	%eax, -0x3c(%rbp)
    1406:      	jb	0x13a9 <init_array+0xe9>
    1408:      	jmp	0x12df <init_array+0x1f>
    140d:      	popq	%rbp
    140e:      	retq
    140f:      	nop




0000000000001410 <kernel_mvt>:
    1410:      	pushq	%rbp
    1411:      	movq	%rsp, %rbp
    1414:      	movq	%r8, -0x30(%rbp)
    1418:      	movq	%rcx, -0x28(%rbp)
    141c:      	movq	%rdx, -0x20(%rbp)
    1420:      	movq	%rsi, -0x18(%rbp)
    1424:      	movq	%rdi, -0x10(%rbp)
    1428:      	xorl	%eax, %eax
    142a:      	movl	%eax, -0x4(%rbp)
    142d:      	jmp	0x142f <kernel_mvt+0x1f>
    142f:      	movl	-0x4(%rbp), %eax
    1432:      	movl	%eax, -0x38(%rbp)
    1435:      	xorl	%eax, %eax
    1437:      	movl	%eax, -0x34(%rbp)
    143a:      	movl	-0x34(%rbp), %ecx
    143d:      	movq	-0x10(%rbp), %rax
    1441:      	movq	-0x20(%rbp), %rsi
    1445:      	movq	-0x30(%rbp), %r8
    1449:      	movl	-0x38(%rbp), %edx
    144c:      	movl	%edx, %edx
    144e:      	movsd	(%rax,%rdx,8), %xmm1
    1453:      	movl	%ecx, %edi
    1455:      	imulq	$0x3e80, %rdx, %r9      # imm = 0x3E80
    145c:      	addq	%r9, %r8
    145f:      	movq	%rdi, %r9
    1462:      	shlq	$0x3, %r9
    1466:      	addq	%r9, %r8
    1469:      	movsd	(%r8), %xmm0
    146e:      	movsd	(%rsi,%rdi,8), %xmm2
    1473:      	mulsd	%xmm2, %xmm0
    1477:      	addsd	%xmm1, %xmm0
    147b:      	movsd	%xmm0, (%rax,%rdx,8)
    1480:      	movl	%ecx, %eax
    1482:      	addl	$0x1, %eax
    1485:      	cmpl	$0x7cf, %ecx            # imm = 0x7CF
    148b:      	movl	%eax, -0x34(%rbp)
    148e:      	jb	0x143a <kernel_mvt+0x2a>
    1490:      	movl	-0x38(%rbp), %edx
    1493:      	movl	%edx, %ecx
    1495:      	addl	$0x1, %ecx
    1498:      	xorl	%eax, %eax
    149a:      	cmpl	$0x7cf, %edx            # imm = 0x7CF
    14a0:      	movl	%ecx, -0x4(%rbp)
    14a3:      	movl	%eax, -0x3c(%rbp)
    14a6:      	jb	0x142f <kernel_mvt+0x1f>
    14a8:      	movl	-0x3c(%rbp), %eax
    14ab:      	movl	%eax, -0x44(%rbp)
    14ae:      	xorl	%eax, %eax
    14b0:      	movl	%eax, -0x40(%rbp)
    14b3:      	movl	-0x40(%rbp), %ecx
    14b6:      	movq	-0x18(%rbp), %rax
    14ba:      	movq	-0x28(%rbp), %rsi
    14be:      	movq	-0x30(%rbp), %r8
    14c2:      	movl	-0x44(%rbp), %edx
    14c5:      	movl	%edx, %edx
    14c7:      	movsd	(%rax,%rdx,8), %xmm1
    14cc:      	movl	%ecx, %edi
    14ce:      	imulq	$0x3e80, %rdi, %r9      # imm = 0x3E80
    14d5:      	addq	%r9, %r8
    14d8:      	movq	%rdx, %r9
    14db:      	shlq	$0x3, %r9
    14df:      	addq	%r9, %r8
    14e2:      	movsd	(%r8), %xmm0
    14e7:      	movsd	(%rsi,%rdi,8), %xmm2
    14ec:      	mulsd	%xmm2, %xmm0
    14f0:      	addsd	%xmm1, %xmm0
    14f4:      	movsd	%xmm0, (%rax,%rdx,8)
    14f9:      	movl	%ecx, %eax
    14fb:      	addl	$0x1, %eax
    14fe:      	cmpl	$0x7cf, %ecx            # imm = 0x7CF
    1504:      	movl	%eax, -0x40(%rbp)
    1507:      	jb	0x14b3 <kernel_mvt+0xa3>
    1509:      	movl	-0x44(%rbp), %ecx
    150c:      	movl	%ecx, %eax
    150e:      	addl	$0x1, %eax
    1511:      	cmpl	$0x7cf, %ecx            # imm = 0x7CF
    1517:      	movl	%eax, -0x3c(%rbp)
    151a:      	jb	0x14a8 <kernel_mvt+0x98>
    151c:      	popq	%rbp
    151d:      	retq
    151e:      	nop
