0000000000018000 <_ZN12polybench_rs14linear_algebra7kernels4_2mm10kernel_2mm17hac9d8cd5472b7615E>:
   18000:      	pushq	%rbp
   18001:      	pushq	%r15
   18003:      	pushq	%r14
   18005:      	pushq	%r13
   18007:      	pushq	%r12
   18009:      	pushq	%rbx
   1800a:      	movq	%r9, -0x10(%rsp)
   1800f:      	movq	%r8, -0x28(%rsp)
   18014:      	movq	%rdx, %r8
   18017:      	movq	%rsi, %rax
   1801a:      	xorl	%edx, %edx
   1801c:      	movq	%rdi, -0x18(%rsp)
   18021:      	testq	%rdi, %rdi
   18024:      	setne	%sil
   18028:      	je	0x18179 <_ZN12polybench_rs14linear_algebra7kernels4_2mm10kernel_2mm17hac9d8cd5472b7615E+0x179>
   1802e:      	movq	0x38(%rsp), %rbx
   18033:      	movb	%sil, %dl
   18036:      	leaq	-0x1(%r8), %r10
   1803a:      	movq	-0x10(%rsp), %rsi
   1803f:      	addq	$0x8, %rsi
   18043:      	movq	%rsi, -0x8(%rsp)
   18048:      	xorl	%edi, %edi
   1804a:      	jmp	0x1806d <_ZN12polybench_rs14linear_algebra7kernels4_2mm10kernel_2mm17hac9d8cd5472b7615E+0x6d>
   1804c:      	nopl	(%rax)
   18050:      	movq	-0x18(%rsp), %rsi
   18055:      	movq	-0x20(%rsp), %rdi
   1805a:      	cmpq	%rsi, %rdi
   1805d:      	movq	%rdi, %rdx
   18060:      	adcq	$0x0, %rdx
   18064:      	cmpq	%rsi, %rdi
   18067:      	jae	0x18179 <_ZN12polybench_rs14linear_algebra7kernels4_2mm10kernel_2mm17hac9d8cd5472b7615E+0x179>
   1806d:      	movq	%rdi, %rsi
   18070:      	movq	%rdx, -0x20(%rsp)
   18075:      	xorl	%edx, %edx
   18077:      	testq	%rax, %rax
   1807a:      	setne	%dil
   1807e:      	je	0x18050 <_ZN12polybench_rs14linear_algebra7kernels4_2mm10kernel_2mm17hac9d8cd5472b7615E+0x50>
   18080:      	imulq	$0x1c20, %rsi, %r14     # imm = 0x1C20
   18087:      	addq	-0x28(%rsp), %r14
   1808c:      	imulq	$0x2260, %rsi, %r15     # imm = 0x2260
   18093:      	movq	-0x10(%rsp), %rsi
   18098:      	leaq	(%rsi,%r15), %r12
   1809c:      	movb	%dil, %dl
   1809f:      	addq	-0x8(%rsp), %r15
   180a4:      	xorl	%r13d, %r13d
   180a7:      	jmp	0x180bf <_ZN12polybench_rs14linear_algebra7kernels4_2mm10kernel_2mm17hac9d8cd5472b7615E+0xbf>
   180a9:      	nopl	(%rax)
   180b0:      	cmpq	%rax, %r13
   180b3:      	movq	%r13, %rdx
   180b6:      	adcq	$0x0, %rdx
   180ba:      	cmpq	%rax, %r13
   180bd:      	jae	0x18050 <_ZN12polybench_rs14linear_algebra7kernels4_2mm10kernel_2mm17hac9d8cd5472b7615E+0x50>
   180bf:      	movq	%r13, %rbp
   180c2:      	movq	%rdx, %r13
   180c5:      	movq	$0x0, (%r14,%rbp,8)
   180cd:      	testq	%r8, %r8
   180d0:      	je	0x180b0 <_ZN12polybench_rs14linear_algebra7kernels4_2mm10kernel_2mm17hac9d8cd5472b7615E+0xb0>
   180d2:      	leaq	(%rbx,%rbp,8), %rdi
   180d6:      	movl	%r8d, %edx
   180d9:      	andl	$0x1, %edx
   180dc:      	testq	%r10, %r10
   180df:      	jne	0x180f0 <_ZN12polybench_rs14linear_algebra7kernels4_2mm10kernel_2mm17hac9d8cd5472b7615E+0xf0>
   180e1:      	xorl	%esi, %esi
   180e3:      	jmp	0x18149 <_ZN12polybench_rs14linear_algebra7kernels4_2mm10kernel_2mm17hac9d8cd5472b7615E+0x149>
   180e5:      	nopw	%cs:(%rax,%rax)
   180f0:      	movq	%r8, %r9
   180f3:      	subq	%rdx, %r9
   180f6:      	movq	%rdi, %r11
   180f9:      	xorl	%esi, %esi
   180fb:      	nopl	(%rax,%rax)
   18100:      	movsd	-0x8(%r15,%rsi,8), %xmm2
   18107:      	mulsd	%xmm0, %xmm2
   1810b:      	mulsd	(%r11), %xmm2
   18110:      	addsd	(%r14,%rbp,8), %xmm2
   18116:      	movsd	%xmm2, (%r14,%rbp,8)
   1811c:      	movsd	(%r15,%rsi,8), %xmm3
   18122:      	mulsd	%xmm0, %xmm3
   18126:      	addq	$0x2, %rsi
   1812a:      	mulsd	0x1c20(%r11), %xmm3
   18133:      	addsd	%xmm2, %xmm3
   18137:      	movsd	%xmm3, (%r14,%rbp,8)
   1813d:      	addq	$0x3840, %r11           # imm = 0x3840
   18144:      	cmpq	%r9, %rsi
   18147:      	jne	0x18100 <_ZN12polybench_rs14linear_algebra7kernels4_2mm10kernel_2mm17hac9d8cd5472b7615E+0x100>
   18149:      	testq	%rdx, %rdx
   1814c:      	je	0x180b0 <_ZN12polybench_rs14linear_algebra7kernels4_2mm10kernel_2mm17hac9d8cd5472b7615E+0xb0>
   18152:      	movsd	(%r12,%rsi,8), %xmm2
   18158:      	mulsd	%xmm0, %xmm2
   1815c:      	imulq	$0x1c20, %rsi, %rdx     # imm = 0x1C20
   18163:      	mulsd	(%rdi,%rdx), %xmm2
   18168:      	addsd	(%r14,%rbp,8), %xmm2
   1816e:      	movsd	%xmm2, (%r14,%rbp,8)
   18174:      	jmp	0x180b0 <_ZN12polybench_rs14linear_algebra7kernels4_2mm10kernel_2mm17hac9d8cd5472b7615E+0xb0>
   18179:      	xorl	%esi, %esi
   1817b:      	cmpq	$0x0, -0x18(%rsp)
   18181:      	setne	%dil
   18185:      	je	0x182cd <_ZN12polybench_rs14linear_algebra7kernels4_2mm10kernel_2mm17hac9d8cd5472b7615E+0x2cd>
   1818b:      	movq	0x40(%rsp), %rdx
   18190:      	movb	%dil, %sil
   18193:      	leaq	-0x1(%rax), %r9
   18197:      	movq	-0x28(%rsp), %rdi
   1819c:      	addq	$0x8, %rdi
   181a0:      	movq	%rdi, -0x20(%rsp)
   181a5:      	xorl	%r11d, %r11d
   181a8:      	jmp	0x181c8 <_ZN12polybench_rs14linear_algebra7kernels4_2mm10kernel_2mm17hac9d8cd5472b7615E+0x1c8>
   181aa:      	nopw	(%rax,%rax)
   181b0:      	movq	-0x18(%rsp), %rdi
   181b5:      	cmpq	%rdi, %r11
   181b8:      	movq	%r11, %rsi
   181bb:      	adcq	$0x0, %rsi
   181bf:      	cmpq	%rdi, %r11
   181c2:      	jae	0x182cd <_ZN12polybench_rs14linear_algebra7kernels4_2mm10kernel_2mm17hac9d8cd5472b7615E+0x2cd>
   181c8:      	movq	%r11, %rdi
   181cb:      	movq	%rsi, %r11
   181ce:      	xorl	%esi, %esi
   181d0:      	testq	%rcx, %rcx
   181d3:      	setne	%r8b
   181d7:      	je	0x181b0 <_ZN12polybench_rs14linear_algebra7kernels4_2mm10kernel_2mm17hac9d8cd5472b7615E+0x1b0>
   181d9:      	imulq	$0x2580, %rdi, %rbx     # imm = 0x2580
   181e0:      	addq	0x48(%rsp), %rbx
   181e5:      	imulq	$0x1c20, %rdi, %r14     # imm = 0x1C20
   181ec:      	movq	-0x28(%rsp), %rdi
   181f1:      	leaq	(%rdi,%r14), %r15
   181f5:      	movb	%r8b, %sil
   181f8:      	addq	-0x20(%rsp), %r14
   181fd:      	xorl	%r12d, %r12d
   18200:      	jmp	0x1821f <_ZN12polybench_rs14linear_algebra7kernels4_2mm10kernel_2mm17hac9d8cd5472b7615E+0x21f>
   18202:      	nopw	%cs:(%rax,%rax)
   18210:      	cmpq	%rcx, %r12
   18213:      	movq	%r12, %rsi
   18216:      	adcq	$0x0, %rsi
   1821a:      	cmpq	%rcx, %r12
   1821d:      	jae	0x181b0 <_ZN12polybench_rs14linear_algebra7kernels4_2mm10kernel_2mm17hac9d8cd5472b7615E+0x1b0>
   1821f:      	movq	%r12, %r13
   18222:      	movq	%rsi, %r12
   18225:      	movsd	(%rbx,%r13,8), %xmm0
   1822b:      	mulsd	%xmm1, %xmm0
   1822f:      	movsd	%xmm0, (%rbx,%r13,8)
   18235:      	testq	%rax, %rax
   18238:      	je	0x18210 <_ZN12polybench_rs14linear_algebra7kernels4_2mm10kernel_2mm17hac9d8cd5472b7615E+0x210>
   1823a:      	leaq	(%rdx,%r13,8), %r10
   1823e:      	movl	%eax, %esi
   18240:      	andl	$0x1, %esi
   18243:      	testq	%r9, %r9
   18246:      	jne	0x18250 <_ZN12polybench_rs14linear_algebra7kernels4_2mm10kernel_2mm17hac9d8cd5472b7615E+0x250>
   18248:      	xorl	%r8d, %r8d
   1824b:      	jmp	0x182a0 <_ZN12polybench_rs14linear_algebra7kernels4_2mm10kernel_2mm17hac9d8cd5472b7615E+0x2a0>
   1824d:      	nopl	(%rax)
   18250:      	movq	%rax, %rdi
   18253:      	subq	%rsi, %rdi
   18256:      	movq	%r10, %rbp
   18259:      	xorl	%r8d, %r8d
   1825c:      	nopl	(%rax)
   18260:      	movsd	-0x8(%r14,%r8,8), %xmm0
   18267:      	mulsd	(%rbp), %xmm0
   1826c:      	addsd	(%rbx,%r13,8), %xmm0
   18272:      	movsd	%xmm0, (%rbx,%r13,8)
   18278:      	movsd	(%r14,%r8,8), %xmm2
   1827e:      	addq	$0x2, %r8
   18282:      	mulsd	0x2580(%rbp), %xmm2
   1828a:      	addsd	%xmm0, %xmm2
   1828e:      	movsd	%xmm2, (%rbx,%r13,8)
   18294:      	addq	$0x4b00, %rbp           # imm = 0x4B00
   1829b:      	cmpq	%rdi, %r8
   1829e:      	jne	0x18260 <_ZN12polybench_rs14linear_algebra7kernels4_2mm10kernel_2mm17hac9d8cd5472b7615E+0x260>
   182a0:      	testq	%rsi, %rsi
   182a3:      	je	0x18210 <_ZN12polybench_rs14linear_algebra7kernels4_2mm10kernel_2mm17hac9d8cd5472b7615E+0x210>
   182a9:      	movsd	(%r15,%r8,8), %xmm0
   182af:      	imulq	$0x2580, %r8, %rsi      # imm = 0x2580
   182b6:      	mulsd	(%r10,%rsi), %xmm0
   182bc:      	addsd	(%rbx,%r13,8), %xmm0
   182c2:      	movsd	%xmm0, (%rbx,%r13,8)
   182c8:      	jmp	0x18210 <_ZN12polybench_rs14linear_algebra7kernels4_2mm10kernel_2mm17hac9d8cd5472b7615E+0x210>
   182cd:      	popq	%rbx
   182ce:      	popq	%r12
   182d0:      	popq	%r13
   182d2:      	popq	%r14
   182d4:      	popq	%r15
   182d6:      	popq	%rbp
   182d7:      	retq
   182d8:      	int3
   182d9:      	int3
   182da:      	int3
   182db:      	int3
   182dc:      	int3
   182dd:      	int3
   182de:      	int3
   182df:      	int3
