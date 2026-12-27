0000000000017b80 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E>:
   17b80:      	pushq	%rbp
   17b81:      	pushq	%r15
   17b83:      	pushq	%r14
   17b85:      	pushq	%r13
   17b87:      	pushq	%r12
   17b89:      	pushq	%rbx
   17b8a:      	subq	$0x68, %rsp
   17b8e:      	movq	%rcx, 0x40(%rsp)
   17b93:      	movq	%rdx, 0x30(%rsp)
   17b98:      	movsd	%xmm1, 0x10(%rsp)
   17b9e:      	movsd	%xmm0, 0x58(%rsp)
   17ba4:      	movq	%rsi, 0x48(%rsp)
   17ba9:      	movq	%rdi, 0x38(%rsp)
   17bae:      	testq	%rdi, %rdi
   17bb1:      	je	0x17d94 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x214>
   17bb7:      	cmpq	$0x0, 0x48(%rsp)
   17bbd:      	je	0x17d10 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x190>
   17bc3:      	xorl	%r14d, %r14d
   17bc6:      	leaq	0x18(%rsp), %r13
   17bcb:      	jmp	0x17be3 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x63>
   17bcd:      	nopl	(%rax)
   17bd0:      	movq	0x50(%rsp), %rax
   17bd5:      	movq	%rax, %r14
   17bd8:      	cmpq	0x38(%rsp), %rax
   17bdd:      	jae	0x17d94 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x214>
   17be3:      	movq	$0x0, 0x18(%rsp)
   17bec:      	movq	%r14, 0x20(%rsp)
   17bf1:      	movb	$0x0, 0x28(%rsp)
   17bf6:      	movl	0x9(%rsp), %eax
   17bfa:      	movl	0xc(%rsp), %ecx
   17bfe:      	leaq	0x29(%rsp), %rdx
   17c03:      	movl	%ecx, 0x3(%rdx)
   17c06:      	movl	%eax, (%rdx)
   17c08:      	movq	%r13, %rdi
   17c0b:      	callq	0x177c0 <_ZN107_$LT$core..ops..range..RangeInclusive$LT$T$GT$$u20$as$u20$core..iter..range..RangeInclusiveIteratorImpl$GT$9spec_next17h1f6fe732eb682a40E>
   17c10:      	testb	$0x1, %al
   17c12:      	movsd	0x10(%rsp), %xmm1
   17c18:      	je	0x17c50 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0xd0>
   17c1a:      	imulq	$0x1f40, %r14, %rbx     # imm = 0x1F40
   17c21:      	addq	0x30(%rsp), %rbx
   17c26:      	nopw	%cs:(%rax,%rax)
   17c30:      	movsd	(%rbx,%rdx,8), %xmm0
   17c35:      	mulsd	%xmm1, %xmm0
   17c39:      	movsd	%xmm0, (%rbx,%rdx,8)
   17c3e:      	movq	%r13, %rdi
   17c41:      	callq	0x177c0 <_ZN107_$LT$core..ops..range..RangeInclusive$LT$T$GT$$u20$as$u20$core..iter..range..RangeInclusiveIteratorImpl$GT$9spec_next17h1f6fe732eb682a40E>
   17c46:      	movsd	0x10(%rsp), %xmm1
   17c4c:      	testb	$0x1, %al
   17c4e:      	jne	0x17c30 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0xb0>
   17c50:      	leaq	0x1(%r14), %rax
   17c54:      	movq	%rax, 0x50(%rsp)
   17c59:      	imulq	$0x2580, %r14, %rbx     # imm = 0x2580
   17c60:      	addq	0x40(%rsp), %rbx
   17c65:      	imulq	$0x1f40, %r14, %r15     # imm = 0x1F40
   17c6c:      	addq	0x30(%rsp), %r15
   17c71:      	xorl	%ebp, %ebp
   17c73:      	jmp	0x17c8e <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x10e>
   17c75:      	nopw	%cs:(%rax,%rax)
   17c80:      	incq	%rbp
   17c83:      	cmpq	0x48(%rsp), %rbp
   17c88:      	jae	0x17bd0 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x50>
   17c8e:      	movq	$0x0, 0x18(%rsp)
   17c97:      	movq	%r14, 0x20(%rsp)
   17c9c:      	movb	$0x0, 0x28(%rsp)
   17ca1:      	movl	0x9(%rsp), %eax
   17ca5:      	movl	0xc(%rsp), %ecx
   17ca9:      	leaq	0x29(%rsp), %rdx
   17cae:      	movl	%ecx, 0x3(%rdx)
   17cb1:      	movl	%eax, (%rdx)
   17cb3:      	movq	%r13, %rdi
   17cb6:      	callq	0x177c0 <_ZN107_$LT$core..ops..range..RangeInclusive$LT$T$GT$$u20$as$u20$core..iter..range..RangeInclusiveIteratorImpl$GT$9spec_next17h1f6fe732eb682a40E>
   17cbb:      	testb	$0x1, %al
   17cbd:      	je	0x17c80 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x100>
   17cbf:      	movq	0x40(%rsp), %rax
   17cc4:      	leaq	(%rax,%rbp,8), %r12
   17cc8:      	movsd	(%rbx,%rbp,8), %xmm0
   17ccd:      	mulsd	0x58(%rsp), %xmm0
   17cd3:      	movsd	%xmm0, 0x60(%rsp)
   17cd9:      	nopl	(%rax)
   17ce0:      	imulq	$0x2580, %rdx, %rax     # imm = 0x2580
   17ce7:      	movsd	(%r12,%rax), %xmm0
   17ced:      	mulsd	0x60(%rsp), %xmm0
   17cf3:      	addsd	(%r15,%rdx,8), %xmm0
   17cf9:      	movsd	%xmm0, (%r15,%rdx,8)
   17cff:      	movq	%r13, %rdi
   17d02:      	callq	0x177c0 <_ZN107_$LT$core..ops..range..RangeInclusive$LT$T$GT$$u20$as$u20$core..iter..range..RangeInclusiveIteratorImpl$GT$9spec_next17h1f6fe732eb682a40E>
   17d07:      	testb	$0x1, %al
   17d09:      	jne	0x17ce0 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x160>
   17d0b:      	jmp	0x17c80 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x100>
   17d10:      	xorl	%ebx, %ebx
   17d12:      	leaq	0x18(%rsp), %r15
   17d17:      	jmp	0x17d2a <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x1aa>
   17d19:      	nopl	(%rax)
   17d20:      	incq	%rbx
   17d23:      	cmpq	0x38(%rsp), %rbx
   17d28:      	jae	0x17d94 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x214>
   17d2a:      	movq	$0x0, 0x18(%rsp)
   17d33:      	movq	%rbx, 0x20(%rsp)
   17d38:      	movb	$0x0, 0x28(%rsp)
   17d3d:      	movl	0x9(%rsp), %eax
   17d41:      	movl	0xc(%rsp), %ecx
   17d45:      	leaq	0x29(%rsp), %rdx
   17d4a:      	movl	%ecx, 0x3(%rdx)
   17d4d:      	movl	%eax, (%rdx)
   17d4f:      	movq	%r15, %rdi
   17d52:      	callq	0x177c0 <_ZN107_$LT$core..ops..range..RangeInclusive$LT$T$GT$$u20$as$u20$core..iter..range..RangeInclusiveIteratorImpl$GT$9spec_next17h1f6fe732eb682a40E>
   17d57:      	testb	$0x1, %al
   17d59:      	movsd	0x10(%rsp), %xmm1
   17d5f:      	je	0x17d20 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x1a0>
   17d61:      	imulq	$0x1f40, %rbx, %r14     # imm = 0x1F40
   17d68:      	addq	0x30(%rsp), %r14
   17d6d:      	nopl	(%rax)
   17d70:      	movsd	(%r14,%rdx,8), %xmm0
   17d76:      	mulsd	%xmm1, %xmm0
   17d7a:      	movsd	%xmm0, (%r14,%rdx,8)
   17d80:      	movq	%r15, %rdi
   17d83:      	callq	0x177c0 <_ZN107_$LT$core..ops..range..RangeInclusive$LT$T$GT$$u20$as$u20$core..iter..range..RangeInclusiveIteratorImpl$GT$9spec_next17h1f6fe732eb682a40E>
   17d88:      	movsd	0x10(%rsp), %xmm1
   17d8e:      	testb	$0x1, %al
   17d90:      	jne	0x17d70 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x1f0>
   17d92:      	jmp	0x17d20 <_ZN12polybench_rs14linear_algebra4blas4syrk11kernel_syrk17h4d7a51b94801dd28E+0x1a0>
   17d94:      	addq	$0x68, %rsp
   17d98:      	popq	%rbx
   17d99:      	popq	%r12
   17d9b:      	popq	%r13
   17d9d:      	popq	%r14
   17d9f:      	popq	%r15
   17da1:      	popq	%rbp
   17da2:      	retq
   17da3:      	int3
   17da4:      	int3
   17da5:      	int3
   17da6:      	int3
   17da7:      	int3
   17da8:      	int3
   17da9:      	int3
   17daa:      	int3
   17dab:      	int3
   17dac:      	int3
   17dad:      	int3
   17dae:      	int3
   17daf:      	int3
