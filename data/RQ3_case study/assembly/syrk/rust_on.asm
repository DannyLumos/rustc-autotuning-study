0000000000017170 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E>:
   17170:      	pushq	%rbp
   17171:      	pushq	%r15
   17173:      	pushq	%r14
   17175:      	pushq	%r13
   17177:      	pushq	%r12
   17179:      	pushq	%rbx
   1717a:      	movq	%rdx, -0x20(%rsp)
   1717f:      	movq	%rdi, -0x18(%rsp)
   17184:      	testq	%rdi, %rdi
   17187:      	je	0x17403 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x293>
   1718d:      	testq	%rsi, %rsi
   17190:      	je	0x17315 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x1a5>
   17196:      	movapd	%xmm1, %xmm2
   1719a:      	unpcklpd	%xmm1, %xmm2            # xmm2 = xmm2[0],xmm1[0]
   1719e:      	movq	-0x20(%rsp), %r11
   171a3:      	leaq	0x10(%r11), %rax
   171a7:      	movl	$0x1, %edx
   171ac:      	xorl	%ebx, %ebx
   171ae:      	movl	$0x1, %r9d
   171b4:      	jmp	0x171e8 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x78>
   171b6:      	nopw	%cs:(%rax,%rax)
   171c0:      	addq	$0x1f40, %rax           # imm = 0x1F40
   171c6:      	movq	-0x8(%rsp), %rdx
   171cb:      	incq	%rdx
   171ce:      	addq	$0x1f40, %r11           # imm = 0x1F40
   171d5:      	movq	-0x10(%rsp), %rdi
   171da:      	movq	%rdi, %rbx
   171dd:      	cmpq	-0x18(%rsp), %rdi
   171e2:      	jae	0x17403 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x293>
   171e8:      	leaq	0x1(%rbx), %r12
   171ec:      	cmpq	$0x5, %r12
   171f0:      	movq	%rdx, -0x8(%rsp)
   171f5:      	movq	%r12, -0x10(%rsp)
   171fa:      	jae	0x17210 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0xa0>
   171fc:      	xorl	%r12d, %r12d
   171ff:      	jmp	0x1725b <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0xeb>
   17201:      	nopw	%cs:(%rax,%rax)
   17210:      	movl	%r12d, %edi
   17213:      	andl	$0x3, %edi
   17216:      	movl	$0x4, %r8d
   1721c:      	cmoveq	%r8, %rdi
   17220:      	subq	%rdi, %r12
   17223:      	subq	%rdi, %rdx
   17226:      	xorl	%r10d, %r10d
   17229:      	nopl	(%rax)
   17230:      	movapd	-0x10(%rax,%r10,8), %xmm3
   17237:      	mulpd	%xmm2, %xmm3
   1723b:      	movapd	(%rax,%r10,8), %xmm4
   17241:      	mulpd	%xmm2, %xmm4
   17245:      	movapd	%xmm3, -0x10(%rax,%r10,8)
   1724c:      	movapd	%xmm4, (%rax,%r10,8)
   17252:      	addq	$0x4, %r10
   17256:      	cmpq	%r10, %rdx
   17259:      	jne	0x17230 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0xc0>
   1725b:      	imulq	$0x1f40, %rbx, %r15     # imm = 0x1F40
   17262:      	addq	-0x20(%rsp), %r15
   17267:      	cmpq	%rbx, %r12
   1726a:      	ja	0x172a0 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x130>
   1726c:      	nopl	(%rax)
   17270:      	jae	0x17290 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x120>
   17272:      	movsd	(%r11,%r12,8), %xmm3
   17278:      	mulsd	%xmm1, %xmm3
   1727c:      	movsd	%xmm3, (%r11,%r12,8)
   17282:      	incq	%r12
   17285:      	cmpq	%rbx, %r12
   17288:      	jbe	0x17270 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x100>
   1728a:      	jmp	0x172a0 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x130>
   1728c:      	nopl	(%rax)
   17290:      	movsd	(%r15,%r12,8), %xmm3
   17296:      	mulsd	%xmm1, %xmm3
   1729a:      	movsd	%xmm3, (%r15,%r12,8)
   172a0:      	imulq	$0x2580, %rbx, %r12     # imm = 0x2580
   172a7:      	addq	%rcx, %r12
   172aa:      	xorl	%r13d, %r13d
   172ad:      	jmp	0x172b9 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x149>
   172af:      	nop
   172b0:      	cmpq	%rsi, %r13
   172b3:      	jae	0x171c0 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x50>
   172b9:      	movq	%r13, %rbp
   172bc:      	incq	%r13
   172bf:      	leaq	(%rcx,%rbp,8), %r10
   172c3:      	xorl	%r14d, %r14d
   172c6:      	xorl	%edx, %edx
   172c8:      	nopl	(%rax,%rax)
   172d0:      	cmpq	%rbx, %rdx
   172d3:      	ja	0x172b0 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x140>
   172d5:      	movq	%rdx, %rdi
   172d8:      	adcq	$0x0, %rdi
   172dc:      	cmpq	%rbx, %rdx
   172df:      	movzbl	%r14b, %r14d
   172e3:      	cmovael	%r9d, %r14d
   172e7:      	movsd	(%r12,%rbp,8), %xmm3
   172ed:      	mulsd	%xmm0, %xmm3
   172f1:      	imulq	$0x2580, %rdx, %r8      # imm = 0x2580
   172f8:      	mulsd	(%r10,%r8), %xmm3
   172fe:      	addsd	(%r15,%rdx,8), %xmm3
   17304:      	movsd	%xmm3, (%r15,%rdx,8)
   1730a:      	movq	%rdi, %rdx
   1730d:      	testb	$0x1, %r14b
   17311:      	je	0x172d0 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x160>
   17313:      	jmp	0x172b0 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x140>
   17315:      	movapd	%xmm1, %xmm0
   17319:      	unpcklpd	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
   1731d:      	movq	-0x20(%rsp), %r8
   17322:      	leaq	0x10(%r8), %rax
   17326:      	movl	$0x1, %ecx
   1732b:      	xorl	%r10d, %r10d
   1732e:      	movl	$0x4, %esi
   17333:      	jmp	0x1736e <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x1fe>
   17335:      	nopw	%cs:(%rax,%rax)
   17340:      	movsd	(%rdx,%r11,8), %xmm2
   17346:      	mulsd	%xmm1, %xmm2
   1734a:      	movsd	%xmm2, (%rdx,%r11,8)
   17350:      	addq	$0x1f40, %rax           # imm = 0x1F40
   17356:      	incq	%rcx
   17359:      	addq	$0x1f40, %r8            # imm = 0x1F40
   17360:      	movq	%r9, %r10
   17363:      	cmpq	-0x18(%rsp), %r9
   17368:      	jae	0x17403 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x293>
   1736e:      	leaq	0x1(%r10), %r9
   17372:      	cmpq	$0x5, %r9
   17376:      	jae	0x17380 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x210>
   17378:      	xorl	%r11d, %r11d
   1737b:      	jmp	0x173c7 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x257>
   1737d:      	nopl	(%rax)
   17380:      	movl	%r9d, %edi
   17383:      	andl	$0x3, %edi
   17386:      	cmoveq	%rsi, %rdi
   1738a:      	movq	%r9, %r11
   1738d:      	subq	%rdi, %r11
   17390:      	movq	%rcx, %rdx
   17393:      	subq	%rdi, %rdx
   17396:      	xorl	%edi, %edi
   17398:      	nopl	(%rax,%rax)
   173a0:      	movapd	-0x10(%rax,%rdi,8), %xmm2
   173a6:      	mulpd	%xmm0, %xmm2
   173aa:      	movapd	(%rax,%rdi,8), %xmm3
   173af:      	mulpd	%xmm0, %xmm3
   173b3:      	movapd	%xmm2, -0x10(%rax,%rdi,8)
   173b9:      	movapd	%xmm3, (%rax,%rdi,8)
   173be:      	addq	$0x4, %rdi
   173c2:      	cmpq	%rdi, %rdx
   173c5:      	jne	0x173a0 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x230>
   173c7:      	imulq	$0x1f40, %r10, %rdx     # imm = 0x1F40
   173ce:      	addq	-0x20(%rsp), %rdx
   173d3:      	cmpq	%r10, %r11
   173d6:      	ja	0x17350 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x1e0>
   173dc:      	nopl	(%rax)
   173e0:      	jae	0x17340 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x1d0>
   173e6:      	movsd	(%r8,%r11,8), %xmm2
   173ec:      	mulsd	%xmm1, %xmm2
   173f0:      	movsd	%xmm2, (%r8,%r11,8)
   173f6:      	incq	%r11
   173f9:      	cmpq	%r10, %r11
   173fc:      	jbe	0x173e0 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x270>
   173fe:      	jmp	0x17350 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x1e0>
   17403:      	popq	%rbx
   17404:      	popq	%r12
   17406:      	popq	%r13
   17408:      	popq	%r14
   1740a:      	popq	%r15
   1740c:      	popq	%rbp
   1740d:      	retq
   1740e:      	int3
   1740f:      	int3
