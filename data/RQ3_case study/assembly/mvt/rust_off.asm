00000000000170e0 <_ZN12polybench_rs14linear_algebra7kernels3mvt10kernel_mvt17h37c6deaa084fcd8dE>:
   170e0:      	testq	%rdi, %rdi
   170e3:      	je	0x1717f <_ZN12polybench_rs14linear_algebra7kernels3mvt10kernel_mvt17h37c6deaa084fcd8dE+0x9f>
   170e9:      	pushq	%r14
   170eb:      	pushq	%rbx
   170ec:      	xorl	%r10d, %r10d
   170ef:      	movq	%r9, %rax
   170f2:      	nopw	%cs:(%rax,%rax)
   17100:      	movq	%r10, %r11
   17103:      	incq	%r10
   17106:      	xorl	%ebx, %ebx
   17108:      	nopl	(%rax,%rax)
   17110:      	movsd	(%rax,%rbx,8), %xmm0
   17115:      	mulsd	(%rcx,%rbx,8), %xmm0
   1711a:      	addsd	(%rsi,%r11,8), %xmm0
   17120:      	leaq	0x1(%rbx), %r14
   17124:      	movsd	%xmm0, (%rsi,%r11,8)
   1712a:      	movq	%r14, %rbx
   1712d:      	cmpq	%rdi, %r14
   17130:      	jb	0x17110 <_ZN12polybench_rs14linear_algebra7kernels3mvt10kernel_mvt17h37c6deaa084fcd8dE+0x30>
   17132:      	addq	$0x3e80, %rax           # imm = 0x3E80
   17138:      	cmpq	%rdi, %r10
   1713b:      	jb	0x17100 <_ZN12polybench_rs14linear_algebra7kernels3mvt10kernel_mvt17h37c6deaa084fcd8dE+0x20>
   1713d:      	xorl	%eax, %eax
   1713f:      	nop
   17140:      	movq	%rax, %rcx
   17143:      	incq	%rax
   17146:      	movq	%r9, %rsi
   17149:      	xorl	%r10d, %r10d
   1714c:      	nopl	(%rax)
   17150:      	movsd	(%rsi), %xmm0
   17154:      	mulsd	(%r8,%r10,8), %xmm0
   1715a:      	addsd	(%rdx,%rcx,8), %xmm0
   1715f:      	incq	%r10
   17162:      	movsd	%xmm0, (%rdx,%rcx,8)
   17167:      	addq	$0x3e80, %rsi           # imm = 0x3E80
   1716e:      	cmpq	%rdi, %r10
   17171:      	jb	0x17150 <_ZN12polybench_rs14linear_algebra7kernels3mvt10kernel_mvt17h37c6deaa084fcd8dE+0x70>
   17173:      	addq	$0x8, %r9
   17177:      	cmpq	%rdi, %rax
   1717a:      	jb	0x17140 <_ZN12polybench_rs14linear_algebra7kernels3mvt10kernel_mvt17h37c6deaa084fcd8dE+0x60>
   1717c:      	popq	%rbx
   1717d:      	popq	%r14
   1717f:      	retq
