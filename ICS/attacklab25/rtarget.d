
rtarget：     文件格式 elf64-x86-64


Disassembly of section .init:

0000000000401000 <_init>:
  401000:	f3 0f 1e fa          	endbr64 
  401004:	48 83 ec 08          	sub    $0x8,%rsp
  401008:	48 8b 05 d1 5f 00 00 	mov    0x5fd1(%rip),%rax        # 406fe0 <__gmon_start__@Base>
  40100f:	48 85 c0             	test   %rax,%rax
  401012:	74 02                	je     401016 <_init+0x16>
  401014:	ff d0                	call   *%rax
  401016:	48 83 c4 08          	add    $0x8,%rsp
  40101a:	c3                   	ret    

Disassembly of section .plt:

0000000000401020 <.plt>:
  401020:	ff 35 ca 5f 00 00    	push   0x5fca(%rip)        # 406ff0 <_GLOBAL_OFFSET_TABLE_+0x8>
  401026:	ff 25 cc 5f 00 00    	jmp    *0x5fcc(%rip)        # 406ff8 <_GLOBAL_OFFSET_TABLE_+0x10>
  40102c:	0f 1f 40 00          	nopl   0x0(%rax)
  401030:	f3 0f 1e fa          	endbr64 
  401034:	68 00 00 00 00       	push   $0x0
  401039:	e9 e2 ff ff ff       	jmp    401020 <_init+0x20>
  40103e:	66 90                	xchg   %ax,%ax
  401040:	f3 0f 1e fa          	endbr64 
  401044:	68 01 00 00 00       	push   $0x1
  401049:	e9 d2 ff ff ff       	jmp    401020 <_init+0x20>
  40104e:	66 90                	xchg   %ax,%ax
  401050:	f3 0f 1e fa          	endbr64 
  401054:	68 02 00 00 00       	push   $0x2
  401059:	e9 c2 ff ff ff       	jmp    401020 <_init+0x20>
  40105e:	66 90                	xchg   %ax,%ax
  401060:	f3 0f 1e fa          	endbr64 
  401064:	68 03 00 00 00       	push   $0x3
  401069:	e9 b2 ff ff ff       	jmp    401020 <_init+0x20>
  40106e:	66 90                	xchg   %ax,%ax
  401070:	f3 0f 1e fa          	endbr64 
  401074:	68 04 00 00 00       	push   $0x4
  401079:	e9 a2 ff ff ff       	jmp    401020 <_init+0x20>
  40107e:	66 90                	xchg   %ax,%ax
  401080:	f3 0f 1e fa          	endbr64 
  401084:	68 05 00 00 00       	push   $0x5
  401089:	e9 92 ff ff ff       	jmp    401020 <_init+0x20>
  40108e:	66 90                	xchg   %ax,%ax
  401090:	f3 0f 1e fa          	endbr64 
  401094:	68 06 00 00 00       	push   $0x6
  401099:	e9 82 ff ff ff       	jmp    401020 <_init+0x20>
  40109e:	66 90                	xchg   %ax,%ax
  4010a0:	f3 0f 1e fa          	endbr64 
  4010a4:	68 07 00 00 00       	push   $0x7
  4010a9:	e9 72 ff ff ff       	jmp    401020 <_init+0x20>
  4010ae:	66 90                	xchg   %ax,%ax
  4010b0:	f3 0f 1e fa          	endbr64 
  4010b4:	68 08 00 00 00       	push   $0x8
  4010b9:	e9 62 ff ff ff       	jmp    401020 <_init+0x20>
  4010be:	66 90                	xchg   %ax,%ax
  4010c0:	f3 0f 1e fa          	endbr64 
  4010c4:	68 09 00 00 00       	push   $0x9
  4010c9:	e9 52 ff ff ff       	jmp    401020 <_init+0x20>
  4010ce:	66 90                	xchg   %ax,%ax
  4010d0:	f3 0f 1e fa          	endbr64 
  4010d4:	68 0a 00 00 00       	push   $0xa
  4010d9:	e9 42 ff ff ff       	jmp    401020 <_init+0x20>
  4010de:	66 90                	xchg   %ax,%ax
  4010e0:	f3 0f 1e fa          	endbr64 
  4010e4:	68 0b 00 00 00       	push   $0xb
  4010e9:	e9 32 ff ff ff       	jmp    401020 <_init+0x20>
  4010ee:	66 90                	xchg   %ax,%ax
  4010f0:	f3 0f 1e fa          	endbr64 
  4010f4:	68 0c 00 00 00       	push   $0xc
  4010f9:	e9 22 ff ff ff       	jmp    401020 <_init+0x20>
  4010fe:	66 90                	xchg   %ax,%ax
  401100:	f3 0f 1e fa          	endbr64 
  401104:	68 0d 00 00 00       	push   $0xd
  401109:	e9 12 ff ff ff       	jmp    401020 <_init+0x20>
  40110e:	66 90                	xchg   %ax,%ax
  401110:	f3 0f 1e fa          	endbr64 
  401114:	68 0e 00 00 00       	push   $0xe
  401119:	e9 02 ff ff ff       	jmp    401020 <_init+0x20>
  40111e:	66 90                	xchg   %ax,%ax
  401120:	f3 0f 1e fa          	endbr64 
  401124:	68 0f 00 00 00       	push   $0xf
  401129:	e9 f2 fe ff ff       	jmp    401020 <_init+0x20>
  40112e:	66 90                	xchg   %ax,%ax
  401130:	f3 0f 1e fa          	endbr64 
  401134:	68 10 00 00 00       	push   $0x10
  401139:	e9 e2 fe ff ff       	jmp    401020 <_init+0x20>
  40113e:	66 90                	xchg   %ax,%ax
  401140:	f3 0f 1e fa          	endbr64 
  401144:	68 11 00 00 00       	push   $0x11
  401149:	e9 d2 fe ff ff       	jmp    401020 <_init+0x20>
  40114e:	66 90                	xchg   %ax,%ax
  401150:	f3 0f 1e fa          	endbr64 
  401154:	68 12 00 00 00       	push   $0x12
  401159:	e9 c2 fe ff ff       	jmp    401020 <_init+0x20>
  40115e:	66 90                	xchg   %ax,%ax
  401160:	f3 0f 1e fa          	endbr64 
  401164:	68 13 00 00 00       	push   $0x13
  401169:	e9 b2 fe ff ff       	jmp    401020 <_init+0x20>
  40116e:	66 90                	xchg   %ax,%ax
  401170:	f3 0f 1e fa          	endbr64 
  401174:	68 14 00 00 00       	push   $0x14
  401179:	e9 a2 fe ff ff       	jmp    401020 <_init+0x20>
  40117e:	66 90                	xchg   %ax,%ax
  401180:	f3 0f 1e fa          	endbr64 
  401184:	68 15 00 00 00       	push   $0x15
  401189:	e9 92 fe ff ff       	jmp    401020 <_init+0x20>
  40118e:	66 90                	xchg   %ax,%ax
  401190:	f3 0f 1e fa          	endbr64 
  401194:	68 16 00 00 00       	push   $0x16
  401199:	e9 82 fe ff ff       	jmp    401020 <_init+0x20>
  40119e:	66 90                	xchg   %ax,%ax
  4011a0:	f3 0f 1e fa          	endbr64 
  4011a4:	68 17 00 00 00       	push   $0x17
  4011a9:	e9 72 fe ff ff       	jmp    401020 <_init+0x20>
  4011ae:	66 90                	xchg   %ax,%ax
  4011b0:	f3 0f 1e fa          	endbr64 
  4011b4:	68 18 00 00 00       	push   $0x18
  4011b9:	e9 62 fe ff ff       	jmp    401020 <_init+0x20>
  4011be:	66 90                	xchg   %ax,%ax
  4011c0:	f3 0f 1e fa          	endbr64 
  4011c4:	68 19 00 00 00       	push   $0x19
  4011c9:	e9 52 fe ff ff       	jmp    401020 <_init+0x20>
  4011ce:	66 90                	xchg   %ax,%ax
  4011d0:	f3 0f 1e fa          	endbr64 
  4011d4:	68 1a 00 00 00       	push   $0x1a
  4011d9:	e9 42 fe ff ff       	jmp    401020 <_init+0x20>
  4011de:	66 90                	xchg   %ax,%ax
  4011e0:	f3 0f 1e fa          	endbr64 
  4011e4:	68 1b 00 00 00       	push   $0x1b
  4011e9:	e9 32 fe ff ff       	jmp    401020 <_init+0x20>
  4011ee:	66 90                	xchg   %ax,%ax
  4011f0:	f3 0f 1e fa          	endbr64 
  4011f4:	68 1c 00 00 00       	push   $0x1c
  4011f9:	e9 22 fe ff ff       	jmp    401020 <_init+0x20>
  4011fe:	66 90                	xchg   %ax,%ax
  401200:	f3 0f 1e fa          	endbr64 
  401204:	68 1d 00 00 00       	push   $0x1d
  401209:	e9 12 fe ff ff       	jmp    401020 <_init+0x20>
  40120e:	66 90                	xchg   %ax,%ax
  401210:	f3 0f 1e fa          	endbr64 
  401214:	68 1e 00 00 00       	push   $0x1e
  401219:	e9 02 fe ff ff       	jmp    401020 <_init+0x20>
  40121e:	66 90                	xchg   %ax,%ax
  401220:	f3 0f 1e fa          	endbr64 
  401224:	68 1f 00 00 00       	push   $0x1f
  401229:	e9 f2 fd ff ff       	jmp    401020 <_init+0x20>
  40122e:	66 90                	xchg   %ax,%ax
  401230:	f3 0f 1e fa          	endbr64 
  401234:	68 20 00 00 00       	push   $0x20
  401239:	e9 e2 fd ff ff       	jmp    401020 <_init+0x20>
  40123e:	66 90                	xchg   %ax,%ax
  401240:	f3 0f 1e fa          	endbr64 
  401244:	68 21 00 00 00       	push   $0x21
  401249:	e9 d2 fd ff ff       	jmp    401020 <_init+0x20>
  40124e:	66 90                	xchg   %ax,%ax
  401250:	f3 0f 1e fa          	endbr64 
  401254:	68 22 00 00 00       	push   $0x22
  401259:	e9 c2 fd ff ff       	jmp    401020 <_init+0x20>
  40125e:	66 90                	xchg   %ax,%ax

Disassembly of section .plt.sec:

0000000000401260 <.plt.sec>:
  401260:	f3 0f 1e fa          	endbr64 
  401264:	ff 25 96 5d 00 00    	jmp    *0x5d96(%rip)        # 407000 <strcasecmp@GLIBC_2.2.5>
  40126a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401270:	f3 0f 1e fa          	endbr64 
  401274:	ff 25 8e 5d 00 00    	jmp    *0x5d8e(%rip)        # 407008 <__errno_location@GLIBC_2.2.5>
  40127a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401280:	f3 0f 1e fa          	endbr64 
  401284:	ff 25 86 5d 00 00    	jmp    *0x5d86(%rip)        # 407010 <srandom@GLIBC_2.2.5>
  40128a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401290:	f3 0f 1e fa          	endbr64 
  401294:	ff 25 7e 5d 00 00    	jmp    *0x5d7e(%rip)        # 407018 <strncmp@GLIBC_2.2.5>
  40129a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4012a0:	f3 0f 1e fa          	endbr64 
  4012a4:	ff 25 76 5d 00 00    	jmp    *0x5d76(%rip)        # 407020 <strcpy@GLIBC_2.2.5>
  4012aa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4012b0:	f3 0f 1e fa          	endbr64 
  4012b4:	ff 25 6e 5d 00 00    	jmp    *0x5d6e(%rip)        # 407028 <puts@GLIBC_2.2.5>
  4012ba:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4012c0:	f3 0f 1e fa          	endbr64 
  4012c4:	ff 25 66 5d 00 00    	jmp    *0x5d66(%rip)        # 407030 <write@GLIBC_2.2.5>
  4012ca:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4012d0:	f3 0f 1e fa          	endbr64 
  4012d4:	ff 25 5e 5d 00 00    	jmp    *0x5d5e(%rip)        # 407038 <strlen@GLIBC_2.2.5>
  4012da:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4012e0:	f3 0f 1e fa          	endbr64 
  4012e4:	ff 25 56 5d 00 00    	jmp    *0x5d56(%rip)        # 407040 <__stack_chk_fail@GLIBC_2.4>
  4012ea:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4012f0:	f3 0f 1e fa          	endbr64 
  4012f4:	ff 25 4e 5d 00 00    	jmp    *0x5d4e(%rip)        # 407048 <mmap@GLIBC_2.2.5>
  4012fa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401300:	f3 0f 1e fa          	endbr64 
  401304:	ff 25 46 5d 00 00    	jmp    *0x5d46(%rip)        # 407050 <alarm@GLIBC_2.2.5>
  40130a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401310:	f3 0f 1e fa          	endbr64 
  401314:	ff 25 3e 5d 00 00    	jmp    *0x5d3e(%rip)        # 407058 <close@GLIBC_2.2.5>
  40131a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401320:	f3 0f 1e fa          	endbr64 
  401324:	ff 25 36 5d 00 00    	jmp    *0x5d36(%rip)        # 407060 <read@GLIBC_2.2.5>
  40132a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401330:	f3 0f 1e fa          	endbr64 
  401334:	ff 25 2e 5d 00 00    	jmp    *0x5d2e(%rip)        # 407068 <strcmp@GLIBC_2.2.5>
  40133a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401340:	f3 0f 1e fa          	endbr64 
  401344:	ff 25 26 5d 00 00    	jmp    *0x5d26(%rip)        # 407070 <signal@GLIBC_2.2.5>
  40134a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401350:	f3 0f 1e fa          	endbr64 
  401354:	ff 25 1e 5d 00 00    	jmp    *0x5d1e(%rip)        # 407078 <gethostbyname@GLIBC_2.2.5>
  40135a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401360:	f3 0f 1e fa          	endbr64 
  401364:	ff 25 16 5d 00 00    	jmp    *0x5d16(%rip)        # 407080 <__memmove_chk@GLIBC_2.3.4>
  40136a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401370:	f3 0f 1e fa          	endbr64 
  401374:	ff 25 0e 5d 00 00    	jmp    *0x5d0e(%rip)        # 407088 <strtol@GLIBC_2.2.5>
  40137a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401380:	f3 0f 1e fa          	endbr64 
  401384:	ff 25 06 5d 00 00    	jmp    *0x5d06(%rip)        # 407090 <memcpy@GLIBC_2.14>
  40138a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401390:	f3 0f 1e fa          	endbr64 
  401394:	ff 25 fe 5c 00 00    	jmp    *0x5cfe(%rip)        # 407098 <time@GLIBC_2.2.5>
  40139a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4013a0:	f3 0f 1e fa          	endbr64 
  4013a4:	ff 25 f6 5c 00 00    	jmp    *0x5cf6(%rip)        # 4070a0 <random@GLIBC_2.2.5>
  4013aa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4013b0:	f3 0f 1e fa          	endbr64 
  4013b4:	ff 25 ee 5c 00 00    	jmp    *0x5cee(%rip)        # 4070a8 <__isoc99_sscanf@GLIBC_2.7>
  4013ba:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4013c0:	f3 0f 1e fa          	endbr64 
  4013c4:	ff 25 e6 5c 00 00    	jmp    *0x5ce6(%rip)        # 4070b0 <munmap@GLIBC_2.2.5>
  4013ca:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4013d0:	f3 0f 1e fa          	endbr64 
  4013d4:	ff 25 de 5c 00 00    	jmp    *0x5cde(%rip)        # 4070b8 <__printf_chk@GLIBC_2.3.4>
  4013da:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4013e0:	f3 0f 1e fa          	endbr64 
  4013e4:	ff 25 d6 5c 00 00    	jmp    *0x5cd6(%rip)        # 4070c0 <fopen@GLIBC_2.2.5>
  4013ea:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4013f0:	f3 0f 1e fa          	endbr64 
  4013f4:	ff 25 ce 5c 00 00    	jmp    *0x5cce(%rip)        # 4070c8 <getopt@GLIBC_2.2.5>
  4013fa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401400:	f3 0f 1e fa          	endbr64 
  401404:	ff 25 c6 5c 00 00    	jmp    *0x5cc6(%rip)        # 4070d0 <strtoul@GLIBC_2.2.5>
  40140a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401410:	f3 0f 1e fa          	endbr64 
  401414:	ff 25 be 5c 00 00    	jmp    *0x5cbe(%rip)        # 4070d8 <gethostname@GLIBC_2.2.5>
  40141a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401420:	f3 0f 1e fa          	endbr64 
  401424:	ff 25 b6 5c 00 00    	jmp    *0x5cb6(%rip)        # 4070e0 <__memset_chk@GLIBC_2.3.4>
  40142a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401430:	f3 0f 1e fa          	endbr64 
  401434:	ff 25 ae 5c 00 00    	jmp    *0x5cae(%rip)        # 4070e8 <exit@GLIBC_2.2.5>
  40143a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401440:	f3 0f 1e fa          	endbr64 
  401444:	ff 25 a6 5c 00 00    	jmp    *0x5ca6(%rip)        # 4070f0 <connect@GLIBC_2.2.5>
  40144a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401450:	f3 0f 1e fa          	endbr64 
  401454:	ff 25 9e 5c 00 00    	jmp    *0x5c9e(%rip)        # 4070f8 <__fprintf_chk@GLIBC_2.3.4>
  40145a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401460:	f3 0f 1e fa          	endbr64 
  401464:	ff 25 96 5c 00 00    	jmp    *0x5c96(%rip)        # 407100 <getc@GLIBC_2.2.5>
  40146a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401470:	f3 0f 1e fa          	endbr64 
  401474:	ff 25 8e 5c 00 00    	jmp    *0x5c8e(%rip)        # 407108 <__sprintf_chk@GLIBC_2.3.4>
  40147a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401480:	f3 0f 1e fa          	endbr64 
  401484:	ff 25 86 5c 00 00    	jmp    *0x5c86(%rip)        # 407110 <socket@GLIBC_2.2.5>
  40148a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

Disassembly of section .text:

0000000000401490 <_start>:
  401490:	f3 0f 1e fa          	endbr64 
  401494:	31 ed                	xor    %ebp,%ebp
  401496:	49 89 d1             	mov    %rdx,%r9
  401499:	5e                   	pop    %rsi
  40149a:	48 89 e2             	mov    %rsp,%rdx
  40149d:	48 83 e4 f0          	and    $0xfffffffffffffff0,%rsp
  4014a1:	50                   	push   %rax
  4014a2:	54                   	push   %rsp
  4014a3:	45 31 c0             	xor    %r8d,%r8d
  4014a6:	31 c9                	xor    %ecx,%ecx
  4014a8:	48 c7 c7 b7 17 40 00 	mov    $0x4017b7,%rdi
  4014af:	ff 15 23 5b 00 00    	call   *0x5b23(%rip)        # 406fd8 <__libc_start_main@GLIBC_2.34>
  4014b5:	f4                   	hlt    
  4014b6:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  4014bd:	00 00 00 

00000000004014c0 <_dl_relocate_static_pie>:
  4014c0:	f3 0f 1e fa          	endbr64 
  4014c4:	c3                   	ret    
  4014c5:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  4014cc:	00 00 00 
  4014cf:	90                   	nop

00000000004014d0 <deregister_tm_clones>:
  4014d0:	b8 98 74 40 00       	mov    $0x407498,%eax
  4014d5:	48 3d 98 74 40 00    	cmp    $0x407498,%rax
  4014db:	74 13                	je     4014f0 <deregister_tm_clones+0x20>
  4014dd:	b8 00 00 00 00       	mov    $0x0,%eax
  4014e2:	48 85 c0             	test   %rax,%rax
  4014e5:	74 09                	je     4014f0 <deregister_tm_clones+0x20>
  4014e7:	bf 98 74 40 00       	mov    $0x407498,%edi
  4014ec:	ff e0                	jmp    *%rax
  4014ee:	66 90                	xchg   %ax,%ax
  4014f0:	c3                   	ret    
  4014f1:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  4014f8:	00 00 00 00 
  4014fc:	0f 1f 40 00          	nopl   0x0(%rax)

0000000000401500 <register_tm_clones>:
  401500:	be 98 74 40 00       	mov    $0x407498,%esi
  401505:	48 81 ee 98 74 40 00 	sub    $0x407498,%rsi
  40150c:	48 89 f0             	mov    %rsi,%rax
  40150f:	48 c1 ee 3f          	shr    $0x3f,%rsi
  401513:	48 c1 f8 03          	sar    $0x3,%rax
  401517:	48 01 c6             	add    %rax,%rsi
  40151a:	48 d1 fe             	sar    %rsi
  40151d:	74 11                	je     401530 <register_tm_clones+0x30>
  40151f:	b8 00 00 00 00       	mov    $0x0,%eax
  401524:	48 85 c0             	test   %rax,%rax
  401527:	74 07                	je     401530 <register_tm_clones+0x30>
  401529:	bf 98 74 40 00       	mov    $0x407498,%edi
  40152e:	ff e0                	jmp    *%rax
  401530:	c3                   	ret    
  401531:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  401538:	00 00 00 00 
  40153c:	0f 1f 40 00          	nopl   0x0(%rax)

0000000000401540 <__do_global_dtors_aux>:
  401540:	f3 0f 1e fa          	endbr64 
  401544:	80 3d 9d 5f 00 00 00 	cmpb   $0x0,0x5f9d(%rip)        # 4074e8 <completed.0>
  40154b:	75 13                	jne    401560 <__do_global_dtors_aux+0x20>
  40154d:	55                   	push   %rbp
  40154e:	48 89 e5             	mov    %rsp,%rbp
  401551:	e8 7a ff ff ff       	call   4014d0 <deregister_tm_clones>
  401556:	c6 05 8b 5f 00 00 01 	movb   $0x1,0x5f8b(%rip)        # 4074e8 <completed.0>
  40155d:	5d                   	pop    %rbp
  40155e:	c3                   	ret    
  40155f:	90                   	nop
  401560:	c3                   	ret    
  401561:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  401568:	00 00 00 00 
  40156c:	0f 1f 40 00          	nopl   0x0(%rax)

0000000000401570 <frame_dummy>:
  401570:	f3 0f 1e fa          	endbr64 
  401574:	eb 8a                	jmp    401500 <register_tm_clones>

0000000000401576 <usage>:
  401576:	50                   	push   %rax
  401577:	58                   	pop    %rax
  401578:	48 83 ec 08          	sub    $0x8,%rsp
  40157c:	48 89 fa             	mov    %rdi,%rdx
  40157f:	83 3d ae 5f 00 00 00 	cmpl   $0x0,0x5fae(%rip)        # 407534 <is_checker>
  401586:	74 50                	je     4015d8 <usage+0x62>
  401588:	48 8d 35 79 2a 00 00 	lea    0x2a79(%rip),%rsi        # 404008 <_IO_stdin_used+0x8>
  40158f:	bf 02 00 00 00       	mov    $0x2,%edi
  401594:	b8 00 00 00 00       	mov    $0x0,%eax
  401599:	e8 32 fe ff ff       	call   4013d0 <_init+0x3d0>
  40159e:	48 8d 3d 9b 2a 00 00 	lea    0x2a9b(%rip),%rdi        # 404040 <_IO_stdin_used+0x40>
  4015a5:	e8 06 fd ff ff       	call   4012b0 <_init+0x2b0>
  4015aa:	48 8d 3d 2c 2f 00 00 	lea    0x2f2c(%rip),%rdi        # 4044dd <_IO_stdin_used+0x4dd>
  4015b1:	e8 fa fc ff ff       	call   4012b0 <_init+0x2b0>
  4015b6:	48 8d 3d ab 2a 00 00 	lea    0x2aab(%rip),%rdi        # 404068 <_IO_stdin_used+0x68>
  4015bd:	e8 ee fc ff ff       	call   4012b0 <_init+0x2b0>
  4015c2:	48 8d 3d 2e 2f 00 00 	lea    0x2f2e(%rip),%rdi        # 4044f7 <_IO_stdin_used+0x4f7>
  4015c9:	e8 e2 fc ff ff       	call   4012b0 <_init+0x2b0>
  4015ce:	bf 00 00 00 00       	mov    $0x0,%edi
  4015d3:	e8 58 fe ff ff       	call   401430 <_init+0x430>
  4015d8:	48 8d 35 34 2f 00 00 	lea    0x2f34(%rip),%rsi        # 404513 <_IO_stdin_used+0x513>
  4015df:	bf 02 00 00 00       	mov    $0x2,%edi
  4015e4:	b8 00 00 00 00       	mov    $0x0,%eax
  4015e9:	e8 e2 fd ff ff       	call   4013d0 <_init+0x3d0>
  4015ee:	48 8d 3d 9b 2a 00 00 	lea    0x2a9b(%rip),%rdi        # 404090 <_IO_stdin_used+0x90>
  4015f5:	e8 b6 fc ff ff       	call   4012b0 <_init+0x2b0>
  4015fa:	48 8d 3d b7 2a 00 00 	lea    0x2ab7(%rip),%rdi        # 4040b8 <_IO_stdin_used+0xb8>
  401601:	e8 aa fc ff ff       	call   4012b0 <_init+0x2b0>
  401606:	48 8d 3d 24 2f 00 00 	lea    0x2f24(%rip),%rdi        # 404531 <_IO_stdin_used+0x531>
  40160d:	e8 9e fc ff ff       	call   4012b0 <_init+0x2b0>
  401612:	eb ba                	jmp    4015ce <usage+0x58>

0000000000401614 <initialize_target>:
  401614:	55                   	push   %rbp
  401615:	53                   	push   %rbx
  401616:	48 81 ec 00 10 00 00 	sub    $0x1000,%rsp
  40161d:	48 83 0c 24 00       	orq    $0x0,(%rsp)
  401622:	48 81 ec 00 10 00 00 	sub    $0x1000,%rsp
  401629:	48 83 0c 24 00       	orq    $0x0,(%rsp)
  40162e:	48 81 ec 18 01 00 00 	sub    $0x118,%rsp
  401635:	89 f5                	mov    %esi,%ebp
  401637:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  40163e:	00 00 
  401640:	48 89 84 24 08 21 00 	mov    %rax,0x2108(%rsp)
  401647:	00 
  401648:	31 c0                	xor    %eax,%eax
  40164a:	89 3d d4 5e 00 00    	mov    %edi,0x5ed4(%rip)        # 407524 <check_level>
  401650:	8b 3d da 5a 00 00    	mov    0x5ada(%rip),%edi        # 407130 <target_id>
  401656:	e8 dd 20 00 00       	call   403738 <gencookie>
  40165b:	89 c7                	mov    %eax,%edi
  40165d:	89 05 cd 5e 00 00    	mov    %eax,0x5ecd(%rip)        # 407530 <cookie>
  401663:	e8 d0 20 00 00       	call   403738 <gencookie>
  401668:	89 05 be 5e 00 00    	mov    %eax,0x5ebe(%rip)        # 40752c <authkey>
  40166e:	8b 05 bc 5a 00 00    	mov    0x5abc(%rip),%eax        # 407130 <target_id>
  401674:	8d 78 01             	lea    0x1(%rax),%edi
  401677:	e8 04 fc ff ff       	call   401280 <_init+0x280>
  40167c:	e8 1f fd ff ff       	call   4013a0 <_init+0x3a0>
  401681:	89 c7                	mov    %eax,%edi
  401683:	e8 1e 03 00 00       	call   4019a6 <scramble>
  401688:	89 c3                	mov    %eax,%ebx
  40168a:	85 ed                	test   %ebp,%ebp
  40168c:	75 54                	jne    4016e2 <initialize_target+0xce>
  40168e:	b8 00 00 00 00       	mov    $0x0,%eax
  401693:	01 d8                	add    %ebx,%eax
  401695:	0f b7 c0             	movzwl %ax,%eax
  401698:	8d 04 c5 00 01 00 00 	lea    0x100(,%rax,8),%eax
  40169f:	89 c0                	mov    %eax,%eax
  4016a1:	48 89 05 e8 5d 00 00 	mov    %rax,0x5de8(%rip)        # 407490 <buf_offset>
  4016a8:	c6 05 71 5e 00 00 72 	movb   $0x72,0x5e71(%rip)        # 407520 <target_prefix>
  4016af:	83 3d d2 5d 00 00 00 	cmpl   $0x0,0x5dd2(%rip)        # 407488 <notify>
  4016b6:	74 09                	je     4016c1 <initialize_target+0xad>
  4016b8:	83 3d 75 5e 00 00 00 	cmpl   $0x0,0x5e75(%rip)        # 407534 <is_checker>
  4016bf:	74 39                	je     4016fa <initialize_target+0xe6>
  4016c1:	48 8b 84 24 08 21 00 	mov    0x2108(%rsp),%rax
  4016c8:	00 
  4016c9:	64 48 2b 04 25 28 00 	sub    %fs:0x28,%rax
  4016d0:	00 00 
  4016d2:	0f 85 da 00 00 00    	jne    4017b2 <initialize_target+0x19e>
  4016d8:	48 81 c4 18 21 00 00 	add    $0x2118,%rsp
  4016df:	5b                   	pop    %rbx
  4016e0:	5d                   	pop    %rbp
  4016e1:	c3                   	ret    
  4016e2:	bf 00 00 00 00       	mov    $0x0,%edi
  4016e7:	e8 a4 fc ff ff       	call   401390 <_init+0x390>
  4016ec:	89 c7                	mov    %eax,%edi
  4016ee:	e8 8d fb ff ff       	call   401280 <_init+0x280>
  4016f3:	e8 a8 fc ff ff       	call   4013a0 <_init+0x3a0>
  4016f8:	eb 99                	jmp    401693 <initialize_target+0x7f>
  4016fa:	48 89 e7             	mov    %rsp,%rdi
  4016fd:	be 00 01 00 00       	mov    $0x100,%esi
  401702:	e8 09 fd ff ff       	call   401410 <_init+0x410>
  401707:	89 c5                	mov    %eax,%ebp
  401709:	85 c0                	test   %eax,%eax
  40170b:	75 26                	jne    401733 <initialize_target+0x11f>
  40170d:	89 c3                	mov    %eax,%ebx
  40170f:	48 63 c3             	movslq %ebx,%rax
  401712:	48 8d 15 47 5a 00 00 	lea    0x5a47(%rip),%rdx        # 407160 <host_table>
  401719:	48 8b 3c c2          	mov    (%rdx,%rax,8),%rdi
  40171d:	48 85 ff             	test   %rdi,%rdi
  401720:	74 2c                	je     40174e <initialize_target+0x13a>
  401722:	48 89 e6             	mov    %rsp,%rsi
  401725:	e8 36 fb ff ff       	call   401260 <_init+0x260>
  40172a:	85 c0                	test   %eax,%eax
  40172c:	74 1b                	je     401749 <initialize_target+0x135>
  40172e:	83 c3 01             	add    $0x1,%ebx
  401731:	eb dc                	jmp    40170f <initialize_target+0xfb>
  401733:	48 8d 3d ae 29 00 00 	lea    0x29ae(%rip),%rdi        # 4040e8 <_IO_stdin_used+0xe8>
  40173a:	e8 71 fb ff ff       	call   4012b0 <_init+0x2b0>
  40173f:	bf 08 00 00 00       	mov    $0x8,%edi
  401744:	e8 e7 fc ff ff       	call   401430 <_init+0x430>
  401749:	bd 01 00 00 00       	mov    $0x1,%ebp
  40174e:	85 ed                	test   %ebp,%ebp
  401750:	74 3d                	je     40178f <initialize_target+0x17b>
  401752:	48 8d bc 24 00 01 00 	lea    0x100(%rsp),%rdi
  401759:	00 
  40175a:	e8 02 1d 00 00       	call   403461 <init_driver>
  40175f:	85 c0                	test   %eax,%eax
  401761:	0f 89 5a ff ff ff    	jns    4016c1 <initialize_target+0xad>
  401767:	48 8d 94 24 00 01 00 	lea    0x100(%rsp),%rdx
  40176e:	00 
  40176f:	48 8d 35 ea 29 00 00 	lea    0x29ea(%rip),%rsi        # 404160 <_IO_stdin_used+0x160>
  401776:	bf 02 00 00 00       	mov    $0x2,%edi
  40177b:	b8 00 00 00 00       	mov    $0x0,%eax
  401780:	e8 4b fc ff ff       	call   4013d0 <_init+0x3d0>
  401785:	bf 08 00 00 00       	mov    $0x8,%edi
  40178a:	e8 a1 fc ff ff       	call   401430 <_init+0x430>
  40178f:	48 89 e2             	mov    %rsp,%rdx
  401792:	48 8d 35 87 29 00 00 	lea    0x2987(%rip),%rsi        # 404120 <_IO_stdin_used+0x120>
  401799:	bf 02 00 00 00       	mov    $0x2,%edi
  40179e:	b8 00 00 00 00       	mov    $0x0,%eax
  4017a3:	e8 28 fc ff ff       	call   4013d0 <_init+0x3d0>
  4017a8:	bf 08 00 00 00       	mov    $0x8,%edi
  4017ad:	e8 7e fc ff ff       	call   401430 <_init+0x430>
  4017b2:	e8 29 fb ff ff       	call   4012e0 <_init+0x2e0>

00000000004017b7 <main>:
  4017b7:	f3 0f 1e fa          	endbr64 
  4017bb:	41 56                	push   %r14
  4017bd:	41 55                	push   %r13
  4017bf:	41 54                	push   %r12
  4017c1:	55                   	push   %rbp
  4017c2:	53                   	push   %rbx
  4017c3:	89 fd                	mov    %edi,%ebp
  4017c5:	48 89 f3             	mov    %rsi,%rbx
  4017c8:	48 c7 c6 6c 27 40 00 	mov    $0x40276c,%rsi
  4017cf:	bf 0b 00 00 00       	mov    $0xb,%edi
  4017d4:	e8 67 fb ff ff       	call   401340 <_init+0x340>
  4017d9:	48 c7 c6 12 27 40 00 	mov    $0x402712,%rsi
  4017e0:	bf 07 00 00 00       	mov    $0x7,%edi
  4017e5:	e8 56 fb ff ff       	call   401340 <_init+0x340>
  4017ea:	48 c7 c6 c6 27 40 00 	mov    $0x4027c6,%rsi
  4017f1:	bf 04 00 00 00       	mov    $0x4,%edi
  4017f6:	e8 45 fb ff ff       	call   401340 <_init+0x340>
  4017fb:	83 3d 32 5d 00 00 00 	cmpl   $0x0,0x5d32(%rip)        # 407534 <is_checker>
  401802:	75 26                	jne    40182a <main+0x73>
  401804:	4c 8d 25 3f 2d 00 00 	lea    0x2d3f(%rip),%r12        # 40454a <_IO_stdin_used+0x54a>
  40180b:	48 8b 05 8e 5c 00 00 	mov    0x5c8e(%rip),%rax        # 4074a0 <stdin@GLIBC_2.2.5>
  401812:	48 89 05 ff 5c 00 00 	mov    %rax,0x5cff(%rip)        # 407518 <infile>
  401819:	41 bd 00 00 00 00    	mov    $0x0,%r13d
  40181f:	41 be 00 00 00 00    	mov    $0x0,%r14d
  401825:	e9 8d 00 00 00       	jmp    4018b7 <main+0x100>
  40182a:	48 c7 c6 20 28 40 00 	mov    $0x402820,%rsi
  401831:	bf 0e 00 00 00       	mov    $0xe,%edi
  401836:	e8 05 fb ff ff       	call   401340 <_init+0x340>
  40183b:	bf 05 00 00 00       	mov    $0x5,%edi
  401840:	e8 bb fa ff ff       	call   401300 <_init+0x300>
  401845:	4c 8d 25 03 2d 00 00 	lea    0x2d03(%rip),%r12        # 40454f <_IO_stdin_used+0x54f>
  40184c:	eb bd                	jmp    40180b <main+0x54>
  40184e:	48 8b 3b             	mov    (%rbx),%rdi
  401851:	e8 20 fd ff ff       	call   401576 <usage>
  401856:	48 8d 35 69 2e 00 00 	lea    0x2e69(%rip),%rsi        # 4046c6 <_IO_stdin_used+0x6c6>
  40185d:	48 8b 3d 5c 5c 00 00 	mov    0x5c5c(%rip),%rdi        # 4074c0 <optarg@GLIBC_2.2.5>
  401864:	e8 77 fb ff ff       	call   4013e0 <_init+0x3e0>
  401869:	48 89 05 a8 5c 00 00 	mov    %rax,0x5ca8(%rip)        # 407518 <infile>
  401870:	48 85 c0             	test   %rax,%rax
  401873:	75 42                	jne    4018b7 <main+0x100>
  401875:	48 8b 0d 44 5c 00 00 	mov    0x5c44(%rip),%rcx        # 4074c0 <optarg@GLIBC_2.2.5>
  40187c:	48 8d 15 d4 2c 00 00 	lea    0x2cd4(%rip),%rdx        # 404557 <_IO_stdin_used+0x557>
  401883:	be 02 00 00 00       	mov    $0x2,%esi
  401888:	48 8b 3d 51 5c 00 00 	mov    0x5c51(%rip),%rdi        # 4074e0 <stderr@GLIBC_2.2.5>
  40188f:	e8 bc fb ff ff       	call   401450 <_init+0x450>
  401894:	b8 01 00 00 00       	mov    $0x1,%eax
  401899:	e9 da 00 00 00       	jmp    401978 <main+0x1c1>
  40189e:	ba 10 00 00 00       	mov    $0x10,%edx
  4018a3:	be 00 00 00 00       	mov    $0x0,%esi
  4018a8:	48 8b 3d 11 5c 00 00 	mov    0x5c11(%rip),%rdi        # 4074c0 <optarg@GLIBC_2.2.5>
  4018af:	e8 4c fb ff ff       	call   401400 <_init+0x400>
  4018b4:	41 89 c6             	mov    %eax,%r14d
  4018b7:	4c 89 e2             	mov    %r12,%rdx
  4018ba:	48 89 de             	mov    %rbx,%rsi
  4018bd:	89 ef                	mov    %ebp,%edi
  4018bf:	e8 2c fb ff ff       	call   4013f0 <_init+0x3f0>
  4018c4:	3c ff                	cmp    $0xff,%al
  4018c6:	74 64                	je     40192c <main+0x175>
  4018c8:	8d 50 9f             	lea    -0x61(%rax),%edx
  4018cb:	80 fa 10             	cmp    $0x10,%dl
  4018ce:	77 3b                	ja     40190b <main+0x154>
  4018d0:	0f b6 d2             	movzbl %dl,%edx
  4018d3:	48 8d 0d ae 2e 00 00 	lea    0x2eae(%rip),%rcx        # 404788 <_IO_stdin_used+0x788>
  4018da:	48 63 14 91          	movslq (%rcx,%rdx,4),%rdx
  4018de:	48 01 ca             	add    %rcx,%rdx
  4018e1:	3e ff e2             	notrack jmp *%rdx
  4018e4:	ba 0a 00 00 00       	mov    $0xa,%edx
  4018e9:	be 00 00 00 00       	mov    $0x0,%esi
  4018ee:	48 8b 3d cb 5b 00 00 	mov    0x5bcb(%rip),%rdi        # 4074c0 <optarg@GLIBC_2.2.5>
  4018f5:	e8 76 fa ff ff       	call   401370 <_init+0x370>
  4018fa:	41 89 c5             	mov    %eax,%r13d
  4018fd:	eb b8                	jmp    4018b7 <main+0x100>
  4018ff:	c7 05 7f 5b 00 00 00 	movl   $0x0,0x5b7f(%rip)        # 407488 <notify>
  401906:	00 00 00 
  401909:	eb ac                	jmp    4018b7 <main+0x100>
  40190b:	0f be d0             	movsbl %al,%edx
  40190e:	48 8d 35 5f 2c 00 00 	lea    0x2c5f(%rip),%rsi        # 404574 <_IO_stdin_used+0x574>
  401915:	bf 02 00 00 00       	mov    $0x2,%edi
  40191a:	b8 00 00 00 00       	mov    $0x0,%eax
  40191f:	e8 ac fa ff ff       	call   4013d0 <_init+0x3d0>
  401924:	48 8b 3b             	mov    (%rbx),%rdi
  401927:	e8 4a fc ff ff       	call   401576 <usage>
  40192c:	be 01 00 00 00       	mov    $0x1,%esi
  401931:	44 89 ef             	mov    %r13d,%edi
  401934:	e8 db fc ff ff       	call   401614 <initialize_target>
  401939:	83 3d f4 5b 00 00 00 	cmpl   $0x0,0x5bf4(%rip)        # 407534 <is_checker>
  401940:	74 09                	je     40194b <main+0x194>
  401942:	44 39 35 e3 5b 00 00 	cmp    %r14d,0x5be3(%rip)        # 40752c <authkey>
  401949:	75 36                	jne    401981 <main+0x1ca>
  40194b:	8b 15 df 5b 00 00    	mov    0x5bdf(%rip),%edx        # 407530 <cookie>
  401951:	48 8d 35 2f 2c 00 00 	lea    0x2c2f(%rip),%rsi        # 404587 <_IO_stdin_used+0x587>
  401958:	bf 02 00 00 00       	mov    $0x2,%edi
  40195d:	b8 00 00 00 00       	mov    $0x0,%eax
  401962:	e8 69 fa ff ff       	call   4013d0 <_init+0x3d0>
  401967:	48 8b 3d 22 5b 00 00 	mov    0x5b22(%rip),%rdi        # 407490 <buf_offset>
  40196e:	e8 0a 0f 00 00       	call   40287d <launch>
  401973:	b8 00 00 00 00       	mov    $0x0,%eax
  401978:	5b                   	pop    %rbx
  401979:	5d                   	pop    %rbp
  40197a:	41 5c                	pop    %r12
  40197c:	41 5d                	pop    %r13
  40197e:	41 5e                	pop    %r14
  401980:	c3                   	ret    
  401981:	44 89 f2             	mov    %r14d,%edx
  401984:	48 8d 35 fd 27 00 00 	lea    0x27fd(%rip),%rsi        # 404188 <_IO_stdin_used+0x188>
  40198b:	bf 02 00 00 00       	mov    $0x2,%edi
  401990:	b8 00 00 00 00       	mov    $0x0,%eax
  401995:	e8 36 fa ff ff       	call   4013d0 <_init+0x3d0>
  40199a:	b8 00 00 00 00       	mov    $0x0,%eax
  40199f:	e8 ae 09 00 00       	call   402352 <check_fail>
  4019a4:	eb a5                	jmp    40194b <main+0x194>

00000000004019a6 <scramble>:
  4019a6:	f3 0f 1e fa          	endbr64 
  4019aa:	48 83 ec 38          	sub    $0x38,%rsp
  4019ae:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  4019b5:	00 00 
  4019b7:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
  4019bc:	31 c0                	xor    %eax,%eax
  4019be:	eb 10                	jmp    4019d0 <scramble+0x2a>
  4019c0:	69 d0 dc b8 00 00    	imul   $0xb8dc,%eax,%edx
  4019c6:	01 fa                	add    %edi,%edx
  4019c8:	89 c1                	mov    %eax,%ecx
  4019ca:	89 14 8c             	mov    %edx,(%rsp,%rcx,4)
  4019cd:	83 c0 01             	add    $0x1,%eax
  4019d0:	83 f8 09             	cmp    $0x9,%eax
  4019d3:	76 eb                	jbe    4019c0 <scramble+0x1a>
  4019d5:	8b 04 24             	mov    (%rsp),%eax
  4019d8:	69 c0 50 db 00 00    	imul   $0xdb50,%eax,%eax
  4019de:	89 04 24             	mov    %eax,(%rsp)
  4019e1:	8b 44 24 10          	mov    0x10(%rsp),%eax
  4019e5:	69 c0 4a d5 00 00    	imul   $0xd54a,%eax,%eax
  4019eb:	89 44 24 10          	mov    %eax,0x10(%rsp)
  4019ef:	8b 44 24 18          	mov    0x18(%rsp),%eax
  4019f3:	69 c0 9c 09 00 00    	imul   $0x99c,%eax,%eax
  4019f9:	89 44 24 18          	mov    %eax,0x18(%rsp)
  4019fd:	8b 44 24 14          	mov    0x14(%rsp),%eax
  401a01:	69 c0 40 91 00 00    	imul   $0x9140,%eax,%eax
  401a07:	89 44 24 14          	mov    %eax,0x14(%rsp)
  401a0b:	8b 44 24 18          	mov    0x18(%rsp),%eax
  401a0f:	69 c0 6e 4c 00 00    	imul   $0x4c6e,%eax,%eax
  401a15:	89 44 24 18          	mov    %eax,0x18(%rsp)
  401a19:	8b 04 24             	mov    (%rsp),%eax
  401a1c:	69 c0 12 15 00 00    	imul   $0x1512,%eax,%eax
  401a22:	89 04 24             	mov    %eax,(%rsp)
  401a25:	8b 44 24 24          	mov    0x24(%rsp),%eax
  401a29:	69 c0 07 b5 00 00    	imul   $0xb507,%eax,%eax
  401a2f:	89 44 24 24          	mov    %eax,0x24(%rsp)
  401a33:	8b 44 24 08          	mov    0x8(%rsp),%eax
  401a37:	69 c0 dd 5d 00 00    	imul   $0x5ddd,%eax,%eax
  401a3d:	89 44 24 08          	mov    %eax,0x8(%rsp)
  401a41:	8b 44 24 24          	mov    0x24(%rsp),%eax
  401a45:	69 c0 34 1b 00 00    	imul   $0x1b34,%eax,%eax
  401a4b:	89 44 24 24          	mov    %eax,0x24(%rsp)
  401a4f:	8b 44 24 14          	mov    0x14(%rsp),%eax
  401a53:	69 c0 d3 e1 00 00    	imul   $0xe1d3,%eax,%eax
  401a59:	89 44 24 14          	mov    %eax,0x14(%rsp)
  401a5d:	8b 44 24 0c          	mov    0xc(%rsp),%eax
  401a61:	69 c0 38 2d 00 00    	imul   $0x2d38,%eax,%eax
  401a67:	89 44 24 0c          	mov    %eax,0xc(%rsp)
  401a6b:	8b 44 24 04          	mov    0x4(%rsp),%eax
  401a6f:	69 c0 f0 7b 00 00    	imul   $0x7bf0,%eax,%eax
  401a75:	89 44 24 04          	mov    %eax,0x4(%rsp)
  401a79:	8b 44 24 04          	mov    0x4(%rsp),%eax
  401a7d:	69 c0 99 7b 00 00    	imul   $0x7b99,%eax,%eax
  401a83:	89 44 24 04          	mov    %eax,0x4(%rsp)
  401a87:	8b 04 24             	mov    (%rsp),%eax
  401a8a:	69 c0 6e c5 00 00    	imul   $0xc56e,%eax,%eax
  401a90:	89 04 24             	mov    %eax,(%rsp)
  401a93:	8b 44 24 24          	mov    0x24(%rsp),%eax
  401a97:	69 c0 5f 8b 00 00    	imul   $0x8b5f,%eax,%eax
  401a9d:	89 44 24 24          	mov    %eax,0x24(%rsp)
  401aa1:	8b 44 24 24          	mov    0x24(%rsp),%eax
  401aa5:	69 c0 9c 1d 00 00    	imul   $0x1d9c,%eax,%eax
  401aab:	89 44 24 24          	mov    %eax,0x24(%rsp)
  401aaf:	8b 44 24 14          	mov    0x14(%rsp),%eax
  401ab3:	69 c0 bb c6 00 00    	imul   $0xc6bb,%eax,%eax
  401ab9:	89 44 24 14          	mov    %eax,0x14(%rsp)
  401abd:	8b 44 24 08          	mov    0x8(%rsp),%eax
  401ac1:	69 c0 2c 09 00 00    	imul   $0x92c,%eax,%eax
  401ac7:	89 44 24 08          	mov    %eax,0x8(%rsp)
  401acb:	8b 44 24 18          	mov    0x18(%rsp),%eax
  401acf:	69 c0 81 bd 00 00    	imul   $0xbd81,%eax,%eax
  401ad5:	89 44 24 18          	mov    %eax,0x18(%rsp)
  401ad9:	8b 44 24 20          	mov    0x20(%rsp),%eax
  401add:	69 c0 67 b4 00 00    	imul   $0xb467,%eax,%eax
  401ae3:	89 44 24 20          	mov    %eax,0x20(%rsp)
  401ae7:	8b 44 24 24          	mov    0x24(%rsp),%eax
  401aeb:	69 c0 93 33 00 00    	imul   $0x3393,%eax,%eax
  401af1:	89 44 24 24          	mov    %eax,0x24(%rsp)
  401af5:	8b 44 24 08          	mov    0x8(%rsp),%eax
  401af9:	69 c0 70 f7 00 00    	imul   $0xf770,%eax,%eax
  401aff:	89 44 24 08          	mov    %eax,0x8(%rsp)
  401b03:	8b 44 24 0c          	mov    0xc(%rsp),%eax
  401b07:	69 c0 d4 73 00 00    	imul   $0x73d4,%eax,%eax
  401b0d:	89 44 24 0c          	mov    %eax,0xc(%rsp)
  401b11:	8b 44 24 04          	mov    0x4(%rsp),%eax
  401b15:	69 c0 8c b3 00 00    	imul   $0xb38c,%eax,%eax
  401b1b:	89 44 24 04          	mov    %eax,0x4(%rsp)
  401b1f:	8b 44 24 1c          	mov    0x1c(%rsp),%eax
  401b23:	69 c0 ae 22 00 00    	imul   $0x22ae,%eax,%eax
  401b29:	89 44 24 1c          	mov    %eax,0x1c(%rsp)
  401b2d:	8b 44 24 04          	mov    0x4(%rsp),%eax
  401b31:	69 c0 ae a5 00 00    	imul   $0xa5ae,%eax,%eax
  401b37:	89 44 24 04          	mov    %eax,0x4(%rsp)
  401b3b:	8b 44 24 0c          	mov    0xc(%rsp),%eax
  401b3f:	69 c0 32 f3 00 00    	imul   $0xf332,%eax,%eax
  401b45:	89 44 24 0c          	mov    %eax,0xc(%rsp)
  401b49:	8b 44 24 14          	mov    0x14(%rsp),%eax
  401b4d:	69 c0 68 37 00 00    	imul   $0x3768,%eax,%eax
  401b53:	89 44 24 14          	mov    %eax,0x14(%rsp)
  401b57:	8b 04 24             	mov    (%rsp),%eax
  401b5a:	69 c0 a2 53 00 00    	imul   $0x53a2,%eax,%eax
  401b60:	89 04 24             	mov    %eax,(%rsp)
  401b63:	8b 44 24 0c          	mov    0xc(%rsp),%eax
  401b67:	69 c0 8c d3 00 00    	imul   $0xd38c,%eax,%eax
  401b6d:	89 44 24 0c          	mov    %eax,0xc(%rsp)
  401b71:	8b 04 24             	mov    (%rsp),%eax
  401b74:	69 c0 4b 4a 00 00    	imul   $0x4a4b,%eax,%eax
  401b7a:	89 04 24             	mov    %eax,(%rsp)
  401b7d:	8b 44 24 14          	mov    0x14(%rsp),%eax
  401b81:	69 c0 b0 45 00 00    	imul   $0x45b0,%eax,%eax
  401b87:	89 44 24 14          	mov    %eax,0x14(%rsp)
  401b8b:	8b 04 24             	mov    (%rsp),%eax
  401b8e:	69 c0 0f e4 00 00    	imul   $0xe40f,%eax,%eax
  401b94:	89 04 24             	mov    %eax,(%rsp)
  401b97:	8b 44 24 04          	mov    0x4(%rsp),%eax
  401b9b:	69 c0 5f e1 00 00    	imul   $0xe15f,%eax,%eax
  401ba1:	89 44 24 04          	mov    %eax,0x4(%rsp)
  401ba5:	8b 44 24 18          	mov    0x18(%rsp),%eax
  401ba9:	69 c0 49 e9 00 00    	imul   $0xe949,%eax,%eax
  401baf:	89 44 24 18          	mov    %eax,0x18(%rsp)
  401bb3:	8b 44 24 10          	mov    0x10(%rsp),%eax
  401bb7:	69 c0 81 ab 00 00    	imul   $0xab81,%eax,%eax
  401bbd:	89 44 24 10          	mov    %eax,0x10(%rsp)
  401bc1:	8b 44 24 04          	mov    0x4(%rsp),%eax
  401bc5:	69 c0 40 5f 00 00    	imul   $0x5f40,%eax,%eax
  401bcb:	89 44 24 04          	mov    %eax,0x4(%rsp)
  401bcf:	8b 44 24 20          	mov    0x20(%rsp),%eax
  401bd3:	69 c0 76 05 00 00    	imul   $0x576,%eax,%eax
  401bd9:	89 44 24 20          	mov    %eax,0x20(%rsp)
  401bdd:	8b 44 24 08          	mov    0x8(%rsp),%eax
  401be1:	69 c0 3e f8 00 00    	imul   $0xf83e,%eax,%eax
  401be7:	89 44 24 08          	mov    %eax,0x8(%rsp)
  401beb:	8b 44 24 24          	mov    0x24(%rsp),%eax
  401bef:	69 c0 1d 62 00 00    	imul   $0x621d,%eax,%eax
  401bf5:	89 44 24 24          	mov    %eax,0x24(%rsp)
  401bf9:	8b 44 24 20          	mov    0x20(%rsp),%eax
  401bfd:	69 c0 61 4e 00 00    	imul   $0x4e61,%eax,%eax
  401c03:	89 44 24 20          	mov    %eax,0x20(%rsp)
  401c07:	8b 44 24 0c          	mov    0xc(%rsp),%eax
  401c0b:	69 c0 d4 6a 00 00    	imul   $0x6ad4,%eax,%eax
  401c11:	89 44 24 0c          	mov    %eax,0xc(%rsp)
  401c15:	8b 44 24 10          	mov    0x10(%rsp),%eax
  401c19:	69 c0 6b 29 00 00    	imul   $0x296b,%eax,%eax
  401c1f:	89 44 24 10          	mov    %eax,0x10(%rsp)
  401c23:	8b 44 24 1c          	mov    0x1c(%rsp),%eax
  401c27:	69 c0 5e b0 00 00    	imul   $0xb05e,%eax,%eax
  401c2d:	89 44 24 1c          	mov    %eax,0x1c(%rsp)
  401c31:	8b 44 24 18          	mov    0x18(%rsp),%eax
  401c35:	69 c0 12 9f 00 00    	imul   $0x9f12,%eax,%eax
  401c3b:	89 44 24 18          	mov    %eax,0x18(%rsp)
  401c3f:	8b 44 24 24          	mov    0x24(%rsp),%eax
  401c43:	69 c0 0e 5c 00 00    	imul   $0x5c0e,%eax,%eax
  401c49:	89 44 24 24          	mov    %eax,0x24(%rsp)
  401c4d:	8b 44 24 18          	mov    0x18(%rsp),%eax
  401c51:	69 c0 13 75 00 00    	imul   $0x7513,%eax,%eax
  401c57:	89 44 24 18          	mov    %eax,0x18(%rsp)
  401c5b:	8b 44 24 18          	mov    0x18(%rsp),%eax
  401c5f:	69 c0 64 fa 00 00    	imul   $0xfa64,%eax,%eax
  401c65:	89 44 24 18          	mov    %eax,0x18(%rsp)
  401c69:	8b 44 24 0c          	mov    0xc(%rsp),%eax
  401c6d:	69 c0 9b f0 00 00    	imul   $0xf09b,%eax,%eax
  401c73:	89 44 24 0c          	mov    %eax,0xc(%rsp)
  401c77:	8b 04 24             	mov    (%rsp),%eax
  401c7a:	69 c0 b3 fa 00 00    	imul   $0xfab3,%eax,%eax
  401c80:	89 04 24             	mov    %eax,(%rsp)
  401c83:	8b 44 24 20          	mov    0x20(%rsp),%eax
  401c87:	69 c0 8a 71 00 00    	imul   $0x718a,%eax,%eax
  401c8d:	89 44 24 20          	mov    %eax,0x20(%rsp)
  401c91:	8b 44 24 20          	mov    0x20(%rsp),%eax
  401c95:	69 c0 c0 f6 00 00    	imul   $0xf6c0,%eax,%eax
  401c9b:	89 44 24 20          	mov    %eax,0x20(%rsp)
  401c9f:	8b 04 24             	mov    (%rsp),%eax
  401ca2:	69 c0 25 49 00 00    	imul   $0x4925,%eax,%eax
  401ca8:	89 04 24             	mov    %eax,(%rsp)
  401cab:	8b 44 24 18          	mov    0x18(%rsp),%eax
  401caf:	69 c0 de a3 00 00    	imul   $0xa3de,%eax,%eax
  401cb5:	89 44 24 18          	mov    %eax,0x18(%rsp)
  401cb9:	8b 44 24 20          	mov    0x20(%rsp),%eax
  401cbd:	69 c0 38 b5 00 00    	imul   $0xb538,%eax,%eax
  401cc3:	89 44 24 20          	mov    %eax,0x20(%rsp)
  401cc7:	8b 44 24 14          	mov    0x14(%rsp),%eax
  401ccb:	69 c0 51 5c 00 00    	imul   $0x5c51,%eax,%eax
  401cd1:	89 44 24 14          	mov    %eax,0x14(%rsp)
  401cd5:	8b 44 24 24          	mov    0x24(%rsp),%eax
  401cd9:	69 c0 c8 0d 00 00    	imul   $0xdc8,%eax,%eax
  401cdf:	89 44 24 24          	mov    %eax,0x24(%rsp)
  401ce3:	8b 44 24 24          	mov    0x24(%rsp),%eax
  401ce7:	69 c0 2c 45 00 00    	imul   $0x452c,%eax,%eax
  401ced:	89 44 24 24          	mov    %eax,0x24(%rsp)
  401cf1:	8b 44 24 18          	mov    0x18(%rsp),%eax
  401cf5:	69 c0 61 69 00 00    	imul   $0x6961,%eax,%eax
  401cfb:	89 44 24 18          	mov    %eax,0x18(%rsp)
  401cff:	8b 44 24 04          	mov    0x4(%rsp),%eax
  401d03:	69 c0 40 b4 00 00    	imul   $0xb440,%eax,%eax
  401d09:	89 44 24 04          	mov    %eax,0x4(%rsp)
  401d0d:	8b 04 24             	mov    (%rsp),%eax
  401d10:	69 c0 75 79 00 00    	imul   $0x7975,%eax,%eax
  401d16:	89 04 24             	mov    %eax,(%rsp)
  401d19:	8b 44 24 10          	mov    0x10(%rsp),%eax
  401d1d:	69 c0 d0 f1 00 00    	imul   $0xf1d0,%eax,%eax
  401d23:	89 44 24 10          	mov    %eax,0x10(%rsp)
  401d27:	8b 44 24 1c          	mov    0x1c(%rsp),%eax
  401d2b:	69 c0 0c b2 00 00    	imul   $0xb20c,%eax,%eax
  401d31:	89 44 24 1c          	mov    %eax,0x1c(%rsp)
  401d35:	8b 44 24 24          	mov    0x24(%rsp),%eax
  401d39:	69 c0 aa 47 00 00    	imul   $0x47aa,%eax,%eax
  401d3f:	89 44 24 24          	mov    %eax,0x24(%rsp)
  401d43:	8b 04 24             	mov    (%rsp),%eax
  401d46:	69 c0 f8 c7 00 00    	imul   $0xc7f8,%eax,%eax
  401d4c:	89 04 24             	mov    %eax,(%rsp)
  401d4f:	8b 04 24             	mov    (%rsp),%eax
  401d52:	69 c0 8b 7c 00 00    	imul   $0x7c8b,%eax,%eax
  401d58:	89 04 24             	mov    %eax,(%rsp)
  401d5b:	8b 44 24 0c          	mov    0xc(%rsp),%eax
  401d5f:	69 c0 92 e8 00 00    	imul   $0xe892,%eax,%eax
  401d65:	89 44 24 0c          	mov    %eax,0xc(%rsp)
  401d69:	8b 44 24 08          	mov    0x8(%rsp),%eax
  401d6d:	69 c0 4c 0a 00 00    	imul   $0xa4c,%eax,%eax
  401d73:	89 44 24 08          	mov    %eax,0x8(%rsp)
  401d77:	8b 44 24 24          	mov    0x24(%rsp),%eax
  401d7b:	69 c0 81 6f 00 00    	imul   $0x6f81,%eax,%eax
  401d81:	89 44 24 24          	mov    %eax,0x24(%rsp)
  401d85:	8b 44 24 24          	mov    0x24(%rsp),%eax
  401d89:	69 c0 1c 73 00 00    	imul   $0x731c,%eax,%eax
  401d8f:	89 44 24 24          	mov    %eax,0x24(%rsp)
  401d93:	8b 44 24 1c          	mov    0x1c(%rsp),%eax
  401d97:	69 c0 27 b4 00 00    	imul   $0xb427,%eax,%eax
  401d9d:	89 44 24 1c          	mov    %eax,0x1c(%rsp)
  401da1:	8b 44 24 1c          	mov    0x1c(%rsp),%eax
  401da5:	69 c0 52 28 00 00    	imul   $0x2852,%eax,%eax
  401dab:	89 44 24 1c          	mov    %eax,0x1c(%rsp)
  401daf:	8b 44 24 10          	mov    0x10(%rsp),%eax
  401db3:	69 c0 92 96 00 00    	imul   $0x9692,%eax,%eax
  401db9:	89 44 24 10          	mov    %eax,0x10(%rsp)
  401dbd:	8b 44 24 04          	mov    0x4(%rsp),%eax
  401dc1:	69 c0 22 f9 00 00    	imul   $0xf922,%eax,%eax
  401dc7:	89 44 24 04          	mov    %eax,0x4(%rsp)
  401dcb:	8b 44 24 18          	mov    0x18(%rsp),%eax
  401dcf:	69 c0 09 63 00 00    	imul   $0x6309,%eax,%eax
  401dd5:	89 44 24 18          	mov    %eax,0x18(%rsp)
  401dd9:	8b 44 24 18          	mov    0x18(%rsp),%eax
  401ddd:	69 c0 66 08 00 00    	imul   $0x866,%eax,%eax
  401de3:	89 44 24 18          	mov    %eax,0x18(%rsp)
  401de7:	8b 44 24 10          	mov    0x10(%rsp),%eax
  401deb:	69 c0 b0 bd 00 00    	imul   $0xbdb0,%eax,%eax
  401df1:	89 44 24 10          	mov    %eax,0x10(%rsp)
  401df5:	8b 44 24 18          	mov    0x18(%rsp),%eax
  401df9:	69 c0 06 cb 00 00    	imul   $0xcb06,%eax,%eax
  401dff:	89 44 24 18          	mov    %eax,0x18(%rsp)
  401e03:	8b 44 24 10          	mov    0x10(%rsp),%eax
  401e07:	69 c0 6b e6 00 00    	imul   $0xe66b,%eax,%eax
  401e0d:	89 44 24 10          	mov    %eax,0x10(%rsp)
  401e11:	8b 44 24 08          	mov    0x8(%rsp),%eax
  401e15:	69 c0 64 12 00 00    	imul   $0x1264,%eax,%eax
  401e1b:	89 44 24 08          	mov    %eax,0x8(%rsp)
  401e1f:	8b 44 24 1c          	mov    0x1c(%rsp),%eax
  401e23:	69 c0 0e 55 00 00    	imul   $0x550e,%eax,%eax
  401e29:	89 44 24 1c          	mov    %eax,0x1c(%rsp)
  401e2d:	8b 44 24 1c          	mov    0x1c(%rsp),%eax
  401e31:	69 c0 e6 e7 00 00    	imul   $0xe7e6,%eax,%eax
  401e37:	89 44 24 1c          	mov    %eax,0x1c(%rsp)
  401e3b:	8b 44 24 14          	mov    0x14(%rsp),%eax
  401e3f:	69 c0 3b 02 00 00    	imul   $0x23b,%eax,%eax
  401e45:	89 44 24 14          	mov    %eax,0x14(%rsp)
  401e49:	8b 44 24 18          	mov    0x18(%rsp),%eax
  401e4d:	69 c0 59 6f 00 00    	imul   $0x6f59,%eax,%eax
  401e53:	89 44 24 18          	mov    %eax,0x18(%rsp)
  401e57:	8b 44 24 04          	mov    0x4(%rsp),%eax
  401e5b:	69 c0 5e a0 00 00    	imul   $0xa05e,%eax,%eax
  401e61:	89 44 24 04          	mov    %eax,0x4(%rsp)
  401e65:	8b 44 24 1c          	mov    0x1c(%rsp),%eax
  401e69:	69 c0 76 96 00 00    	imul   $0x9676,%eax,%eax
  401e6f:	89 44 24 1c          	mov    %eax,0x1c(%rsp)
  401e73:	8b 44 24 08          	mov    0x8(%rsp),%eax
  401e77:	69 c0 e2 b1 00 00    	imul   $0xb1e2,%eax,%eax
  401e7d:	89 44 24 08          	mov    %eax,0x8(%rsp)
  401e81:	8b 44 24 20          	mov    0x20(%rsp),%eax
  401e85:	69 c0 74 16 00 00    	imul   $0x1674,%eax,%eax
  401e8b:	89 44 24 20          	mov    %eax,0x20(%rsp)
  401e8f:	8b 44 24 10          	mov    0x10(%rsp),%eax
  401e93:	69 c0 47 2c 00 00    	imul   $0x2c47,%eax,%eax
  401e99:	89 44 24 10          	mov    %eax,0x10(%rsp)
  401e9d:	8b 04 24             	mov    (%rsp),%eax
  401ea0:	69 c0 67 48 00 00    	imul   $0x4867,%eax,%eax
  401ea6:	89 04 24             	mov    %eax,(%rsp)
  401ea9:	8b 44 24 14          	mov    0x14(%rsp),%eax
  401ead:	69 c0 f8 bc 00 00    	imul   $0xbcf8,%eax,%eax
  401eb3:	89 44 24 14          	mov    %eax,0x14(%rsp)
  401eb7:	8b 04 24             	mov    (%rsp),%eax
  401eba:	69 c0 ce 6b 00 00    	imul   $0x6bce,%eax,%eax
  401ec0:	89 04 24             	mov    %eax,(%rsp)
  401ec3:	b8 00 00 00 00       	mov    $0x0,%eax
  401ec8:	ba 00 00 00 00       	mov    $0x0,%edx
  401ecd:	eb 0a                	jmp    401ed9 <scramble+0x533>
  401ecf:	89 c1                	mov    %eax,%ecx
  401ed1:	8b 0c 8c             	mov    (%rsp,%rcx,4),%ecx
  401ed4:	01 ca                	add    %ecx,%edx
  401ed6:	83 c0 01             	add    $0x1,%eax
  401ed9:	83 f8 09             	cmp    $0x9,%eax
  401edc:	76 f1                	jbe    401ecf <scramble+0x529>
  401ede:	48 8b 44 24 28       	mov    0x28(%rsp),%rax
  401ee3:	64 48 2b 04 25 28 00 	sub    %fs:0x28,%rax
  401eea:	00 00 
  401eec:	75 07                	jne    401ef5 <scramble+0x54f>
  401eee:	89 d0                	mov    %edx,%eax
  401ef0:	48 83 c4 38          	add    $0x38,%rsp
  401ef4:	c3                   	ret    
  401ef5:	e8 e6 f3 ff ff       	call   4012e0 <_init+0x2e0>

0000000000401efa <getbuf>:
  401efa:	f3 0f 1e fa          	endbr64 
  401efe:	48 83 ec 38          	sub    $0x38,%rsp
  401f02:	48 89 e7             	mov    %rsp,%rdi
  401f05:	e8 86 04 00 00       	call   402390 <Gets>
  401f0a:	b8 01 00 00 00       	mov    $0x1,%eax
  401f0f:	48 83 c4 38          	add    $0x38,%rsp
  401f13:	c3                   	ret    

0000000000401f14 <touch1>:
  401f14:	f3 0f 1e fa          	endbr64 
  401f18:	50                   	push   %rax
  401f19:	58                   	pop    %rax
  401f1a:	48 83 ec 08          	sub    $0x8,%rsp
  401f1e:	c7 05 00 56 00 00 01 	movl   $0x1,0x5600(%rip)        # 407528 <vlevel>
  401f25:	00 00 00 
  401f28:	48 8d 3d b3 26 00 00 	lea    0x26b3(%rip),%rdi        # 4045e2 <_IO_stdin_used+0x5e2>
  401f2f:	e8 7c f3 ff ff       	call   4012b0 <_init+0x2b0>
  401f34:	bf 01 00 00 00       	mov    $0x1,%edi
  401f39:	e8 d4 06 00 00       	call   402612 <validate>
  401f3e:	bf 00 00 00 00       	mov    $0x0,%edi
  401f43:	e8 e8 f4 ff ff       	call   401430 <_init+0x430>

0000000000401f48 <touch2>:
  401f48:	f3 0f 1e fa          	endbr64 
  401f4c:	50                   	push   %rax
  401f4d:	58                   	pop    %rax
  401f4e:	48 83 ec 08          	sub    $0x8,%rsp
  401f52:	89 fa                	mov    %edi,%edx
  401f54:	c7 05 ca 55 00 00 02 	movl   $0x2,0x55ca(%rip)        # 407528 <vlevel>
  401f5b:	00 00 00 
  401f5e:	39 3d cc 55 00 00    	cmp    %edi,0x55cc(%rip)        # 407530 <cookie>
  401f64:	74 2a                	je     401f90 <touch2+0x48>
  401f66:	48 8d 35 73 22 00 00 	lea    0x2273(%rip),%rsi        # 4041e0 <_IO_stdin_used+0x1e0>
  401f6d:	bf 02 00 00 00       	mov    $0x2,%edi
  401f72:	b8 00 00 00 00       	mov    $0x0,%eax
  401f77:	e8 54 f4 ff ff       	call   4013d0 <_init+0x3d0>
  401f7c:	bf 02 00 00 00       	mov    $0x2,%edi
  401f81:	e8 60 07 00 00       	call   4026e6 <fail>
  401f86:	bf 00 00 00 00       	mov    $0x0,%edi
  401f8b:	e8 a0 f4 ff ff       	call   401430 <_init+0x430>
  401f90:	48 8d 35 21 22 00 00 	lea    0x2221(%rip),%rsi        # 4041b8 <_IO_stdin_used+0x1b8>
  401f97:	bf 02 00 00 00       	mov    $0x2,%edi
  401f9c:	b8 00 00 00 00       	mov    $0x0,%eax
  401fa1:	e8 2a f4 ff ff       	call   4013d0 <_init+0x3d0>
  401fa6:	bf 02 00 00 00       	mov    $0x2,%edi
  401fab:	e8 62 06 00 00       	call   402612 <validate>
  401fb0:	eb d4                	jmp    401f86 <touch2+0x3e>

0000000000401fb2 <hexmatch>:
  401fb2:	f3 0f 1e fa          	endbr64 
  401fb6:	41 54                	push   %r12
  401fb8:	55                   	push   %rbp
  401fb9:	53                   	push   %rbx
  401fba:	48 83 c4 80          	add    $0xffffffffffffff80,%rsp
  401fbe:	89 fd                	mov    %edi,%ebp
  401fc0:	48 89 f3             	mov    %rsi,%rbx
  401fc3:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  401fca:	00 00 
  401fcc:	48 89 44 24 78       	mov    %rax,0x78(%rsp)
  401fd1:	31 c0                	xor    %eax,%eax
  401fd3:	e8 c8 f3 ff ff       	call   4013a0 <_init+0x3a0>
  401fd8:	48 89 c6             	mov    %rax,%rsi
  401fdb:	48 ba 0b d7 a3 70 3d 	movabs $0xa3d70a3d70a3d70b,%rdx
  401fe2:	0a d7 a3 
  401fe5:	48 f7 ea             	imul   %rdx
  401fe8:	48 8d 0c 32          	lea    (%rdx,%rsi,1),%rcx
  401fec:	48 c1 f9 06          	sar    $0x6,%rcx
  401ff0:	48 89 f0             	mov    %rsi,%rax
  401ff3:	48 c1 f8 3f          	sar    $0x3f,%rax
  401ff7:	48 29 c1             	sub    %rax,%rcx
  401ffa:	48 8d 04 89          	lea    (%rcx,%rcx,4),%rax
  401ffe:	48 8d 04 80          	lea    (%rax,%rax,4),%rax
  402002:	48 c1 e0 02          	shl    $0x2,%rax
  402006:	48 29 c6             	sub    %rax,%rsi
  402009:	4c 8d 24 34          	lea    (%rsp,%rsi,1),%r12
  40200d:	ba 6e 00 00 00       	mov    $0x6e,%edx
  402012:	48 39 d6             	cmp    %rdx,%rsi
  402015:	48 0f 43 d6          	cmovae %rsi,%rdx
  402019:	48 29 f2             	sub    %rsi,%rdx
  40201c:	41 89 e8             	mov    %ebp,%r8d
  40201f:	48 8d 0d d9 25 00 00 	lea    0x25d9(%rip),%rcx        # 4045ff <_IO_stdin_used+0x5ff>
  402026:	be 02 00 00 00       	mov    $0x2,%esi
  40202b:	4c 89 e7             	mov    %r12,%rdi
  40202e:	b8 00 00 00 00       	mov    $0x0,%eax
  402033:	e8 38 f4 ff ff       	call   401470 <_init+0x470>
  402038:	ba 09 00 00 00       	mov    $0x9,%edx
  40203d:	4c 89 e6             	mov    %r12,%rsi
  402040:	48 89 df             	mov    %rbx,%rdi
  402043:	e8 48 f2 ff ff       	call   401290 <_init+0x290>
  402048:	85 c0                	test   %eax,%eax
  40204a:	0f 94 c0             	sete   %al
  40204d:	48 8b 54 24 78       	mov    0x78(%rsp),%rdx
  402052:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
  402059:	00 00 
  40205b:	75 0c                	jne    402069 <hexmatch+0xb7>
  40205d:	0f b6 c0             	movzbl %al,%eax
  402060:	48 83 ec 80          	sub    $0xffffffffffffff80,%rsp
  402064:	5b                   	pop    %rbx
  402065:	5d                   	pop    %rbp
  402066:	41 5c                	pop    %r12
  402068:	c3                   	ret    
  402069:	e8 72 f2 ff ff       	call   4012e0 <_init+0x2e0>

000000000040206e <touch3>:
  40206e:	f3 0f 1e fa          	endbr64 
  402072:	53                   	push   %rbx
  402073:	48 89 fb             	mov    %rdi,%rbx
  402076:	c7 05 a8 54 00 00 03 	movl   $0x3,0x54a8(%rip)        # 407528 <vlevel>
  40207d:	00 00 00 
  402080:	48 89 fe             	mov    %rdi,%rsi
  402083:	8b 3d a7 54 00 00    	mov    0x54a7(%rip),%edi        # 407530 <cookie>
  402089:	e8 24 ff ff ff       	call   401fb2 <hexmatch>
  40208e:	85 c0                	test   %eax,%eax
  402090:	74 2d                	je     4020bf <touch3+0x51>
  402092:	48 89 da             	mov    %rbx,%rdx
  402095:	48 8d 35 6c 21 00 00 	lea    0x216c(%rip),%rsi        # 404208 <_IO_stdin_used+0x208>
  40209c:	bf 02 00 00 00       	mov    $0x2,%edi
  4020a1:	b8 00 00 00 00       	mov    $0x0,%eax
  4020a6:	e8 25 f3 ff ff       	call   4013d0 <_init+0x3d0>
  4020ab:	bf 03 00 00 00       	mov    $0x3,%edi
  4020b0:	e8 5d 05 00 00       	call   402612 <validate>
  4020b5:	bf 00 00 00 00       	mov    $0x0,%edi
  4020ba:	e8 71 f3 ff ff       	call   401430 <_init+0x430>
  4020bf:	48 89 da             	mov    %rbx,%rdx
  4020c2:	48 8d 35 67 21 00 00 	lea    0x2167(%rip),%rsi        # 404230 <_IO_stdin_used+0x230>
  4020c9:	bf 02 00 00 00       	mov    $0x2,%edi
  4020ce:	b8 00 00 00 00       	mov    $0x0,%eax
  4020d3:	e8 f8 f2 ff ff       	call   4013d0 <_init+0x3d0>
  4020d8:	bf 03 00 00 00       	mov    $0x3,%edi
  4020dd:	e8 04 06 00 00       	call   4026e6 <fail>
  4020e2:	eb d1                	jmp    4020b5 <touch3+0x47>

00000000004020e4 <test>:
  4020e4:	f3 0f 1e fa          	endbr64 
  4020e8:	48 83 ec 08          	sub    $0x8,%rsp
  4020ec:	b8 00 00 00 00       	mov    $0x0,%eax
  4020f1:	e8 04 fe ff ff       	call   401efa <getbuf>
  4020f6:	89 c2                	mov    %eax,%edx
  4020f8:	48 8d 35 59 21 00 00 	lea    0x2159(%rip),%rsi        # 404258 <_IO_stdin_used+0x258>
  4020ff:	bf 02 00 00 00       	mov    $0x2,%edi
  402104:	b8 00 00 00 00       	mov    $0x0,%eax
  402109:	e8 c2 f2 ff ff       	call   4013d0 <_init+0x3d0>
  40210e:	48 83 c4 08          	add    $0x8,%rsp
  402112:	c3                   	ret    

0000000000402113 <start_farm>:
  402113:	f3 0f 1e fa          	endbr64 
  402117:	b8 01 00 00 00       	mov    $0x1,%eax
  40211c:	c3                   	ret    

000000000040211d <addval_429>:
  40211d:	f3 0f 1e fa          	endbr64 
  402121:	8d 87 58 90 90 c3    	lea    -0x3c6f6fa8(%rdi),%eax
  402127:	c3                   	ret    

0000000000402128 <getval_200>:
  402128:	f3 0f 1e fa          	endbr64 
  40212c:	b8 1d 48 89 c7       	mov    $0xc789481d,%eax
  402131:	c3                   	ret    

0000000000402132 <addval_489>:
  402132:	f3 0f 1e fa          	endbr64 
  402136:	8d 87 d1 55 58 c3    	lea    -0x3ca7aa2f(%rdi),%eax
  40213c:	c3                   	ret    

000000000040213d <getval_152>:
  40213d:	f3 0f 1e fa          	endbr64 
  402141:	b8 48 89 c7 c2       	mov    $0xc2c78948,%eax
  402146:	c3                   	ret    

0000000000402147 <addval_113>:
  402147:	f3 0f 1e fa          	endbr64 
  40214b:	8d 87 3f 48 81 c7    	lea    -0x387eb7c1(%rdi),%eax
  402151:	c3                   	ret    

0000000000402152 <setval_193>:
  402152:	f3 0f 1e fa          	endbr64 
  402156:	c7 07 48 89 c7 c3    	movl   $0xc3c78948,(%rdi)
  40215c:	c3                   	ret    

000000000040215d <getval_154>:
  40215d:	f3 0f 1e fa          	endbr64 
  402161:	b8 cd 50 90 90       	mov    $0x909050cd,%eax
  402166:	c3                   	ret    

0000000000402167 <addval_458>:
  402167:	f3 0f 1e fa          	endbr64 
  40216b:	8d 87 8b 77 2d d8    	lea    -0x27d28875(%rdi),%eax
  402171:	c3                   	ret    

0000000000402172 <mid_farm>:
  402172:	f3 0f 1e fa          	endbr64 
  402176:	b8 01 00 00 00       	mov    $0x1,%eax
  40217b:	c3                   	ret    

000000000040217c <add_xy>:
  40217c:	f3 0f 1e fa          	endbr64 
  402180:	48 8d 04 37          	lea    (%rdi,%rsi,1),%rax
  402184:	c3                   	ret    

0000000000402185 <getval_126>:
  402185:	f3 0f 1e fa          	endbr64 
  402189:	b8 48 89 e0 c3       	mov    $0xc3e08948,%eax
  40218e:	c3                   	ret    

000000000040218f <getval_445>:
  40218f:	f3 0f 1e fa          	endbr64 
  402193:	b8 89 c1 90 c2       	mov    $0xc290c189,%eax
  402198:	c3                   	ret    

0000000000402199 <getval_365>:
  402199:	f3 0f 1e fa          	endbr64 
  40219d:	b8 48 89 e0 c7       	mov    $0xc7e08948,%eax
  4021a2:	c3                   	ret    

00000000004021a3 <setval_229>:
  4021a3:	f3 0f 1e fa          	endbr64 
  4021a7:	c7 07 89 c1 94 90    	movl   $0x9094c189,(%rdi)
  4021ad:	c3                   	ret    

00000000004021ae <setval_170>:
  4021ae:	f3 0f 1e fa          	endbr64 
  4021b2:	c7 07 89 ca 08 d2    	movl   $0xd208ca89,(%rdi)
  4021b8:	c3                   	ret    

00000000004021b9 <setval_266>:
  4021b9:	f3 0f 1e fa          	endbr64 
  4021bd:	c7 07 86 89 d6 c2    	movl   $0xc2d68986,(%rdi)
  4021c3:	c3                   	ret    

00000000004021c4 <getval_355>:
  4021c4:	f3 0f 1e fa          	endbr64 
  4021c8:	b8 89 c1 c1 a3       	mov    $0xa3c1c189,%eax
  4021cd:	c3                   	ret    

00000000004021ce <getval_498>:
  4021ce:	f3 0f 1e fa          	endbr64 
  4021d2:	b8 89 ca 84 c0       	mov    $0xc084ca89,%eax
  4021d7:	c3                   	ret    

00000000004021d8 <setval_454>:
  4021d8:	f3 0f 1e fa          	endbr64 
  4021dc:	c7 07 ac 48 a9 e0    	movl   $0xe0a948ac,(%rdi)
  4021e2:	c3                   	ret    

00000000004021e3 <getval_383>:
  4021e3:	f3 0f 1e fa          	endbr64 
  4021e7:	b8 81 c1 84 d2       	mov    $0xd284c181,%eax
  4021ec:	c3                   	ret    

00000000004021ed <addval_356>:
  4021ed:	f3 0f 1e fa          	endbr64 
  4021f1:	8d 87 39 89 d6 91    	lea    -0x6e2976c7(%rdi),%eax
  4021f7:	c3                   	ret    

00000000004021f8 <addval_136>:
  4021f8:	f3 0f 1e fa          	endbr64 
  4021fc:	8d 87 a1 89 c1 90    	lea    -0x6f3e765f(%rdi),%eax
  402202:	c3                   	ret    

0000000000402203 <setval_228>:
  402203:	f3 0f 1e fa          	endbr64 
  402207:	c7 07 8b c1 38 d2    	movl   $0xd238c18b,(%rdi)
  40220d:	c3                   	ret    

000000000040220e <addval_280>:
  40220e:	f3 0f 1e fa          	endbr64 
  402212:	8d 87 89 ca 48 d2    	lea    -0x2db73577(%rdi),%eax
  402218:	c3                   	ret    

0000000000402219 <addval_496>:
  402219:	f3 0f 1e fa          	endbr64 
  40221d:	8d 87 89 c1 84 d2    	lea    -0x2d7b3e77(%rdi),%eax
  402223:	c3                   	ret    

0000000000402224 <getval_440>:
  402224:	f3 0f 1e fa          	endbr64 
  402228:	b8 09 ca 08 c0       	mov    $0xc008ca09,%eax
  40222d:	c3                   	ret    

000000000040222e <getval_271>:
  40222e:	f3 0f 1e fa          	endbr64 
  402232:	b8 99 ca 20 db       	mov    $0xdb20ca99,%eax
  402237:	c3                   	ret    

0000000000402238 <getval_196>:
  402238:	f3 0f 1e fa          	endbr64 
  40223c:	b8 89 c1 a4 c9       	mov    $0xc9a4c189,%eax
  402241:	c3                   	ret    

0000000000402242 <getval_309>:
  402242:	f3 0f 1e fa          	endbr64 
  402246:	b8 89 ca c4 c0       	mov    $0xc0c4ca89,%eax
  40224b:	c3                   	ret    

000000000040224c <setval_165>:
  40224c:	f3 0f 1e fa          	endbr64 
  402250:	c7 07 48 89 e0 c2    	movl   $0xc2e08948,(%rdi)
  402256:	c3                   	ret    

0000000000402257 <setval_143>:
  402257:	f3 0f 1e fa          	endbr64 
  40225b:	c7 07 d0 40 89 e0    	movl   $0xe08940d0,(%rdi)
  402261:	c3                   	ret    

0000000000402262 <addval_337>:
  402262:	f3 0f 1e fa          	endbr64 
  402266:	8d 87 09 d6 84 c0    	lea    -0x3f7b29f7(%rdi),%eax
  40226c:	c3                   	ret    

000000000040226d <getval_201>:
  40226d:	f3 0f 1e fa          	endbr64 
  402271:	b8 48 99 e0 90       	mov    $0x90e09948,%eax
  402276:	c3                   	ret    

0000000000402277 <addval_468>:
  402277:	f3 0f 1e fa          	endbr64 
  40227b:	8d 87 c9 d6 90 c3    	lea    -0x3c6f2937(%rdi),%eax
  402281:	c3                   	ret    

0000000000402282 <addval_127>:
  402282:	f3 0f 1e fa          	endbr64 
  402286:	8d 87 48 89 e0 c1    	lea    -0x3e1f76b8(%rdi),%eax
  40228c:	c3                   	ret    

000000000040228d <getval_138>:
  40228d:	f3 0f 1e fa          	endbr64 
  402291:	b8 89 d6 90 90       	mov    $0x9090d689,%eax
  402296:	c3                   	ret    

0000000000402297 <addval_227>:
  402297:	f3 0f 1e fa          	endbr64 
  40229b:	8d 87 8d ca 38 d2    	lea    -0x2dc73573(%rdi),%eax
  4022a1:	c3                   	ret    

00000000004022a2 <addval_217>:
  4022a2:	f3 0f 1e fa          	endbr64 
  4022a6:	8d 87 89 ca 94 90    	lea    -0x6f6b3577(%rdi),%eax
  4022ac:	c3                   	ret    

00000000004022ad <addval_118>:
  4022ad:	f3 0f 1e fa          	endbr64 
  4022b1:	8d 87 67 48 89 e0    	lea    -0x1f76b799(%rdi),%eax
  4022b7:	c3                   	ret    

00000000004022b8 <addval_435>:
  4022b8:	f3 0f 1e fa          	endbr64 
  4022bc:	8d 87 89 d6 38 c9    	lea    -0x36c72977(%rdi),%eax
  4022c2:	c3                   	ret    

00000000004022c3 <addval_119>:
  4022c3:	f3 0f 1e fa          	endbr64 
  4022c7:	8d 87 09 d6 20 d2    	lea    -0x2ddf29f7(%rdi),%eax
  4022cd:	c3                   	ret    

00000000004022ce <setval_419>:
  4022ce:	f3 0f 1e fa          	endbr64 
  4022d2:	c7 07 89 d6 48 c0    	movl   $0xc048d689,(%rdi)
  4022d8:	c3                   	ret    

00000000004022d9 <end_farm>:
  4022d9:	f3 0f 1e fa          	endbr64 
  4022dd:	b8 01 00 00 00       	mov    $0x1,%eax
  4022e2:	c3                   	ret    

00000000004022e3 <save_char>:
  4022e3:	8b 05 5b 5e 00 00    	mov    0x5e5b(%rip),%eax        # 408144 <gets_cnt>
  4022e9:	3d ff 03 00 00       	cmp    $0x3ff,%eax
  4022ee:	7f 4a                	jg     40233a <save_char+0x57>
  4022f0:	89 f9                	mov    %edi,%ecx
  4022f2:	c0 e9 04             	shr    $0x4,%cl
  4022f5:	8d 14 40             	lea    (%rax,%rax,2),%edx
  4022f8:	4c 8d 05 d1 24 00 00 	lea    0x24d1(%rip),%r8        # 4047d0 <trans_char>
  4022ff:	83 e1 0f             	and    $0xf,%ecx
  402302:	45 0f b6 0c 08       	movzbl (%r8,%rcx,1),%r9d
  402307:	48 8d 0d 32 52 00 00 	lea    0x5232(%rip),%rcx        # 407540 <gets_buf>
  40230e:	48 63 f2             	movslq %edx,%rsi
  402311:	44 88 0c 31          	mov    %r9b,(%rcx,%rsi,1)
  402315:	8d 72 01             	lea    0x1(%rdx),%esi
  402318:	83 e7 0f             	and    $0xf,%edi
  40231b:	41 0f b6 3c 38       	movzbl (%r8,%rdi,1),%edi
  402320:	48 63 f6             	movslq %esi,%rsi
  402323:	40 88 3c 31          	mov    %dil,(%rcx,%rsi,1)
  402327:	83 c2 02             	add    $0x2,%edx
  40232a:	48 63 d2             	movslq %edx,%rdx
  40232d:	c6 04 11 20          	movb   $0x20,(%rcx,%rdx,1)
  402331:	83 c0 01             	add    $0x1,%eax
  402334:	89 05 0a 5e 00 00    	mov    %eax,0x5e0a(%rip)        # 408144 <gets_cnt>
  40233a:	c3                   	ret    

000000000040233b <save_term>:
  40233b:	8b 05 03 5e 00 00    	mov    0x5e03(%rip),%eax        # 408144 <gets_cnt>
  402341:	8d 04 40             	lea    (%rax,%rax,2),%eax
  402344:	48 98                	cltq   
  402346:	48 8d 15 f3 51 00 00 	lea    0x51f3(%rip),%rdx        # 407540 <gets_buf>
  40234d:	c6 04 02 00          	movb   $0x0,(%rdx,%rax,1)
  402351:	c3                   	ret    

0000000000402352 <check_fail>:
  402352:	f3 0f 1e fa          	endbr64 
  402356:	50                   	push   %rax
  402357:	58                   	pop    %rax
  402358:	48 83 ec 08          	sub    $0x8,%rsp
  40235c:	0f be 15 bd 51 00 00 	movsbl 0x51bd(%rip),%edx        # 407520 <target_prefix>
  402363:	4c 8d 05 d6 51 00 00 	lea    0x51d6(%rip),%r8        # 407540 <gets_buf>
  40236a:	8b 0d b4 51 00 00    	mov    0x51b4(%rip),%ecx        # 407524 <check_level>
  402370:	48 8d 35 8d 22 00 00 	lea    0x228d(%rip),%rsi        # 404604 <_IO_stdin_used+0x604>
  402377:	bf 02 00 00 00       	mov    $0x2,%edi
  40237c:	b8 00 00 00 00       	mov    $0x0,%eax
  402381:	e8 4a f0 ff ff       	call   4013d0 <_init+0x3d0>
  402386:	bf 01 00 00 00       	mov    $0x1,%edi
  40238b:	e8 a0 f0 ff ff       	call   401430 <_init+0x430>

0000000000402390 <Gets>:
  402390:	f3 0f 1e fa          	endbr64 
  402394:	41 54                	push   %r12
  402396:	55                   	push   %rbp
  402397:	53                   	push   %rbx
  402398:	49 89 fc             	mov    %rdi,%r12
  40239b:	c7 05 9f 5d 00 00 00 	movl   $0x0,0x5d9f(%rip)        # 408144 <gets_cnt>
  4023a2:	00 00 00 
  4023a5:	48 89 fb             	mov    %rdi,%rbx
  4023a8:	eb 11                	jmp    4023bb <Gets+0x2b>
  4023aa:	48 8d 6b 01          	lea    0x1(%rbx),%rbp
  4023ae:	88 03                	mov    %al,(%rbx)
  4023b0:	0f b6 f8             	movzbl %al,%edi
  4023b3:	e8 2b ff ff ff       	call   4022e3 <save_char>
  4023b8:	48 89 eb             	mov    %rbp,%rbx
  4023bb:	48 8b 3d 56 51 00 00 	mov    0x5156(%rip),%rdi        # 407518 <infile>
  4023c2:	e8 99 f0 ff ff       	call   401460 <_init+0x460>
  4023c7:	83 f8 ff             	cmp    $0xffffffff,%eax
  4023ca:	74 05                	je     4023d1 <Gets+0x41>
  4023cc:	83 f8 0a             	cmp    $0xa,%eax
  4023cf:	75 d9                	jne    4023aa <Gets+0x1a>
  4023d1:	c6 03 00             	movb   $0x0,(%rbx)
  4023d4:	b8 00 00 00 00       	mov    $0x0,%eax
  4023d9:	e8 5d ff ff ff       	call   40233b <save_term>
  4023de:	4c 89 e0             	mov    %r12,%rax
  4023e1:	5b                   	pop    %rbx
  4023e2:	5d                   	pop    %rbp
  4023e3:	41 5c                	pop    %r12
  4023e5:	c3                   	ret    

00000000004023e6 <notify_server>:
  4023e6:	f3 0f 1e fa          	endbr64 
  4023ea:	55                   	push   %rbp
  4023eb:	53                   	push   %rbx
  4023ec:	4c 8d 9c 24 00 c0 ff 	lea    -0x4000(%rsp),%r11
  4023f3:	ff 
  4023f4:	48 81 ec 00 10 00 00 	sub    $0x1000,%rsp
  4023fb:	48 83 0c 24 00       	orq    $0x0,(%rsp)
  402400:	4c 39 dc             	cmp    %r11,%rsp
  402403:	75 ef                	jne    4023f4 <notify_server+0xe>
  402405:	48 83 ec 18          	sub    $0x18,%rsp
  402409:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  402410:	00 00 
  402412:	48 89 84 24 08 40 00 	mov    %rax,0x4008(%rsp)
  402419:	00 
  40241a:	31 c0                	xor    %eax,%eax
  40241c:	83 3d 11 51 00 00 00 	cmpl   $0x0,0x5111(%rip)        # 407534 <is_checker>
  402423:	0f 85 35 01 00 00    	jne    40255e <notify_server+0x178>
  402429:	89 fb                	mov    %edi,%ebx
  40242b:	81 3d 0f 5d 00 00 9c 	cmpl   $0x1f9c,0x5d0f(%rip)        # 408144 <gets_cnt>
  402432:	1f 00 00 
  402435:	0f 8f be 00 00 00    	jg     4024f9 <notify_server+0x113>
  40243b:	0f be 05 de 50 00 00 	movsbl 0x50de(%rip),%eax        # 407520 <target_prefix>
  402442:	83 3d 3f 50 00 00 00 	cmpl   $0x0,0x503f(%rip)        # 407488 <notify>
  402449:	0f 84 c5 00 00 00    	je     402514 <notify_server+0x12e>
  40244f:	8b 15 d7 50 00 00    	mov    0x50d7(%rip),%edx        # 40752c <authkey>
  402455:	85 db                	test   %ebx,%ebx
  402457:	0f 84 c1 00 00 00    	je     40251e <notify_server+0x138>
  40245d:	48 8d 2d b6 21 00 00 	lea    0x21b6(%rip),%rbp        # 40461a <_IO_stdin_used+0x61a>
  402464:	48 89 e7             	mov    %rsp,%rdi
  402467:	48 8d 0d d2 50 00 00 	lea    0x50d2(%rip),%rcx        # 407540 <gets_buf>
  40246e:	51                   	push   %rcx
  40246f:	56                   	push   %rsi
  402470:	50                   	push   %rax
  402471:	52                   	push   %rdx
  402472:	49 89 e9             	mov    %rbp,%r9
  402475:	44 8b 05 b4 4c 00 00 	mov    0x4cb4(%rip),%r8d        # 407130 <target_id>
  40247c:	48 8d 0d a1 21 00 00 	lea    0x21a1(%rip),%rcx        # 404624 <_IO_stdin_used+0x624>
  402483:	ba 00 20 00 00       	mov    $0x2000,%edx
  402488:	be 02 00 00 00       	mov    $0x2,%esi
  40248d:	b8 00 00 00 00       	mov    $0x0,%eax
  402492:	e8 d9 ef ff ff       	call   401470 <_init+0x470>
  402497:	48 83 c4 20          	add    $0x20,%rsp
  40249b:	83 3d e6 4f 00 00 00 	cmpl   $0x0,0x4fe6(%rip)        # 407488 <notify>
  4024a2:	0f 84 d7 00 00 00    	je     40257f <notify_server+0x199>
  4024a8:	85 db                	test   %ebx,%ebx
  4024aa:	0f 84 a2 00 00 00    	je     402552 <notify_server+0x16c>
  4024b0:	48 89 e1             	mov    %rsp,%rcx
  4024b3:	4c 8d 8c 24 00 20 00 	lea    0x2000(%rsp),%r9
  4024ba:	00 
  4024bb:	41 b8 00 00 00 00    	mov    $0x0,%r8d
  4024c1:	48 8b 15 80 4c 00 00 	mov    0x4c80(%rip),%rdx        # 407148 <lab>
  4024c8:	48 8b 35 b1 4f 00 00 	mov    0x4fb1(%rip),%rsi        # 407480 <course>
  4024cf:	48 8b 3d 6a 4c 00 00 	mov    0x4c6a(%rip),%rdi        # 407140 <user_id>
  4024d6:	e8 b2 11 00 00       	call   40368d <driver_post>
  4024db:	85 c0                	test   %eax,%eax
  4024dd:	78 4b                	js     40252a <notify_server+0x144>
  4024df:	48 8d 3d ca 1d 00 00 	lea    0x1dca(%rip),%rdi        # 4042b0 <_IO_stdin_used+0x2b0>
  4024e6:	e8 c5 ed ff ff       	call   4012b0 <_init+0x2b0>
  4024eb:	48 8d 3d 5a 21 00 00 	lea    0x215a(%rip),%rdi        # 40464c <_IO_stdin_used+0x64c>
  4024f2:	e8 b9 ed ff ff       	call   4012b0 <_init+0x2b0>
  4024f7:	eb 65                	jmp    40255e <notify_server+0x178>
  4024f9:	48 8d 35 80 1d 00 00 	lea    0x1d80(%rip),%rsi        # 404280 <_IO_stdin_used+0x280>
  402500:	bf 02 00 00 00       	mov    $0x2,%edi
  402505:	e8 c6 ee ff ff       	call   4013d0 <_init+0x3d0>
  40250a:	bf 01 00 00 00       	mov    $0x1,%edi
  40250f:	e8 1c ef ff ff       	call   401430 <_init+0x430>
  402514:	ba ff ff ff ff       	mov    $0xffffffff,%edx
  402519:	e9 37 ff ff ff       	jmp    402455 <notify_server+0x6f>
  40251e:	48 8d 2d fa 20 00 00 	lea    0x20fa(%rip),%rbp        # 40461f <_IO_stdin_used+0x61f>
  402525:	e9 3a ff ff ff       	jmp    402464 <notify_server+0x7e>
  40252a:	48 8d 94 24 00 20 00 	lea    0x2000(%rsp),%rdx
  402531:	00 
  402532:	48 8d 35 07 21 00 00 	lea    0x2107(%rip),%rsi        # 404640 <_IO_stdin_used+0x640>
  402539:	bf 02 00 00 00       	mov    $0x2,%edi
  40253e:	b8 00 00 00 00       	mov    $0x0,%eax
  402543:	e8 88 ee ff ff       	call   4013d0 <_init+0x3d0>
  402548:	bf 01 00 00 00       	mov    $0x1,%edi
  40254d:	e8 de ee ff ff       	call   401430 <_init+0x430>
  402552:	48 8d 3d fd 20 00 00 	lea    0x20fd(%rip),%rdi        # 404656 <_IO_stdin_used+0x656>
  402559:	e8 52 ed ff ff       	call   4012b0 <_init+0x2b0>
  40255e:	48 8b 84 24 08 40 00 	mov    0x4008(%rsp),%rax
  402565:	00 
  402566:	64 48 2b 04 25 28 00 	sub    %fs:0x28,%rax
  40256d:	00 00 
  40256f:	0f 85 98 00 00 00    	jne    40260d <notify_server+0x227>
  402575:	48 81 c4 18 40 00 00 	add    $0x4018,%rsp
  40257c:	5b                   	pop    %rbx
  40257d:	5d                   	pop    %rbp
  40257e:	c3                   	ret    
  40257f:	48 89 ea             	mov    %rbp,%rdx
  402582:	48 8d 35 5f 1d 00 00 	lea    0x1d5f(%rip),%rsi        # 4042e8 <_IO_stdin_used+0x2e8>
  402589:	bf 02 00 00 00       	mov    $0x2,%edi
  40258e:	b8 00 00 00 00       	mov    $0x0,%eax
  402593:	e8 38 ee ff ff       	call   4013d0 <_init+0x3d0>
  402598:	48 8b 15 a1 4b 00 00 	mov    0x4ba1(%rip),%rdx        # 407140 <user_id>
  40259f:	48 8d 35 b7 20 00 00 	lea    0x20b7(%rip),%rsi        # 40465d <_IO_stdin_used+0x65d>
  4025a6:	bf 02 00 00 00       	mov    $0x2,%edi
  4025ab:	b8 00 00 00 00       	mov    $0x0,%eax
  4025b0:	e8 1b ee ff ff       	call   4013d0 <_init+0x3d0>
  4025b5:	48 8b 15 c4 4e 00 00 	mov    0x4ec4(%rip),%rdx        # 407480 <course>
  4025bc:	48 8d 35 a7 20 00 00 	lea    0x20a7(%rip),%rsi        # 40466a <_IO_stdin_used+0x66a>
  4025c3:	bf 02 00 00 00       	mov    $0x2,%edi
  4025c8:	b8 00 00 00 00       	mov    $0x0,%eax
  4025cd:	e8 fe ed ff ff       	call   4013d0 <_init+0x3d0>
  4025d2:	48 8b 15 6f 4b 00 00 	mov    0x4b6f(%rip),%rdx        # 407148 <lab>
  4025d9:	48 8d 35 96 20 00 00 	lea    0x2096(%rip),%rsi        # 404676 <_IO_stdin_used+0x676>
  4025e0:	bf 02 00 00 00       	mov    $0x2,%edi
  4025e5:	b8 00 00 00 00       	mov    $0x0,%eax
  4025ea:	e8 e1 ed ff ff       	call   4013d0 <_init+0x3d0>
  4025ef:	48 89 e2             	mov    %rsp,%rdx
  4025f2:	48 8d 35 86 20 00 00 	lea    0x2086(%rip),%rsi        # 40467f <_IO_stdin_used+0x67f>
  4025f9:	bf 02 00 00 00       	mov    $0x2,%edi
  4025fe:	b8 00 00 00 00       	mov    $0x0,%eax
  402603:	e8 c8 ed ff ff       	call   4013d0 <_init+0x3d0>
  402608:	e9 51 ff ff ff       	jmp    40255e <notify_server+0x178>
  40260d:	e8 ce ec ff ff       	call   4012e0 <_init+0x2e0>

0000000000402612 <validate>:
  402612:	f3 0f 1e fa          	endbr64 
  402616:	53                   	push   %rbx
  402617:	89 fb                	mov    %edi,%ebx
  402619:	83 3d 14 4f 00 00 00 	cmpl   $0x0,0x4f14(%rip)        # 407534 <is_checker>
  402620:	74 72                	je     402694 <validate+0x82>
  402622:	39 3d 00 4f 00 00    	cmp    %edi,0x4f00(%rip)        # 407528 <vlevel>
  402628:	75 32                	jne    40265c <validate+0x4a>
  40262a:	8b 15 f4 4e 00 00    	mov    0x4ef4(%rip),%edx        # 407524 <check_level>
  402630:	39 fa                	cmp    %edi,%edx
  402632:	75 3e                	jne    402672 <validate+0x60>
  402634:	0f be 15 e5 4e 00 00 	movsbl 0x4ee5(%rip),%edx        # 407520 <target_prefix>
  40263b:	4c 8d 05 fe 4e 00 00 	lea    0x4efe(%rip),%r8        # 407540 <gets_buf>
  402642:	89 f9                	mov    %edi,%ecx
  402644:	48 8d 35 5e 20 00 00 	lea    0x205e(%rip),%rsi        # 4046a9 <_IO_stdin_used+0x6a9>
  40264b:	bf 02 00 00 00       	mov    $0x2,%edi
  402650:	b8 00 00 00 00       	mov    $0x0,%eax
  402655:	e8 76 ed ff ff       	call   4013d0 <_init+0x3d0>
  40265a:	5b                   	pop    %rbx
  40265b:	c3                   	ret    
  40265c:	48 8d 3d 28 20 00 00 	lea    0x2028(%rip),%rdi        # 40468b <_IO_stdin_used+0x68b>
  402663:	e8 48 ec ff ff       	call   4012b0 <_init+0x2b0>
  402668:	b8 00 00 00 00       	mov    $0x0,%eax
  40266d:	e8 e0 fc ff ff       	call   402352 <check_fail>
  402672:	89 f9                	mov    %edi,%ecx
  402674:	48 8d 35 95 1c 00 00 	lea    0x1c95(%rip),%rsi        # 404310 <_IO_stdin_used+0x310>
  40267b:	bf 02 00 00 00       	mov    $0x2,%edi
  402680:	b8 00 00 00 00       	mov    $0x0,%eax
  402685:	e8 46 ed ff ff       	call   4013d0 <_init+0x3d0>
  40268a:	b8 00 00 00 00       	mov    $0x0,%eax
  40268f:	e8 be fc ff ff       	call   402352 <check_fail>
  402694:	39 3d 8e 4e 00 00    	cmp    %edi,0x4e8e(%rip)        # 407528 <vlevel>
  40269a:	74 1a                	je     4026b6 <validate+0xa4>
  40269c:	48 8d 3d e8 1f 00 00 	lea    0x1fe8(%rip),%rdi        # 40468b <_IO_stdin_used+0x68b>
  4026a3:	e8 08 ec ff ff       	call   4012b0 <_init+0x2b0>
  4026a8:	89 de                	mov    %ebx,%esi
  4026aa:	bf 00 00 00 00       	mov    $0x0,%edi
  4026af:	e8 32 fd ff ff       	call   4023e6 <notify_server>
  4026b4:	eb a4                	jmp    40265a <validate+0x48>
  4026b6:	0f be 0d 63 4e 00 00 	movsbl 0x4e63(%rip),%ecx        # 407520 <target_prefix>
  4026bd:	89 fa                	mov    %edi,%edx
  4026bf:	48 8d 35 72 1c 00 00 	lea    0x1c72(%rip),%rsi        # 404338 <_IO_stdin_used+0x338>
  4026c6:	bf 02 00 00 00       	mov    $0x2,%edi
  4026cb:	b8 00 00 00 00       	mov    $0x0,%eax
  4026d0:	e8 fb ec ff ff       	call   4013d0 <_init+0x3d0>
  4026d5:	89 de                	mov    %ebx,%esi
  4026d7:	bf 01 00 00 00       	mov    $0x1,%edi
  4026dc:	e8 05 fd ff ff       	call   4023e6 <notify_server>
  4026e1:	e9 74 ff ff ff       	jmp    40265a <validate+0x48>

00000000004026e6 <fail>:
  4026e6:	f3 0f 1e fa          	endbr64 
  4026ea:	48 83 ec 08          	sub    $0x8,%rsp
  4026ee:	83 3d 3f 4e 00 00 00 	cmpl   $0x0,0x4e3f(%rip)        # 407534 <is_checker>
  4026f5:	75 11                	jne    402708 <fail+0x22>
  4026f7:	89 fe                	mov    %edi,%esi
  4026f9:	bf 00 00 00 00       	mov    $0x0,%edi
  4026fe:	e8 e3 fc ff ff       	call   4023e6 <notify_server>
  402703:	48 83 c4 08          	add    $0x8,%rsp
  402707:	c3                   	ret    
  402708:	b8 00 00 00 00       	mov    $0x0,%eax
  40270d:	e8 40 fc ff ff       	call   402352 <check_fail>

0000000000402712 <bushandler>:
  402712:	f3 0f 1e fa          	endbr64 
  402716:	50                   	push   %rax
  402717:	58                   	pop    %rax
  402718:	48 83 ec 08          	sub    $0x8,%rsp
  40271c:	83 3d 11 4e 00 00 00 	cmpl   $0x0,0x4e11(%rip)        # 407534 <is_checker>
  402723:	74 16                	je     40273b <bushandler+0x29>
  402725:	48 8d 3d 92 1f 00 00 	lea    0x1f92(%rip),%rdi        # 4046be <_IO_stdin_used+0x6be>
  40272c:	e8 7f eb ff ff       	call   4012b0 <_init+0x2b0>
  402731:	b8 00 00 00 00       	mov    $0x0,%eax
  402736:	e8 17 fc ff ff       	call   402352 <check_fail>
  40273b:	48 8d 3d 2e 1c 00 00 	lea    0x1c2e(%rip),%rdi        # 404370 <_IO_stdin_used+0x370>
  402742:	e8 69 eb ff ff       	call   4012b0 <_init+0x2b0>
  402747:	48 8d 3d 7a 1f 00 00 	lea    0x1f7a(%rip),%rdi        # 4046c8 <_IO_stdin_used+0x6c8>
  40274e:	e8 5d eb ff ff       	call   4012b0 <_init+0x2b0>
  402753:	be 00 00 00 00       	mov    $0x0,%esi
  402758:	bf 00 00 00 00       	mov    $0x0,%edi
  40275d:	e8 84 fc ff ff       	call   4023e6 <notify_server>
  402762:	bf 01 00 00 00       	mov    $0x1,%edi
  402767:	e8 c4 ec ff ff       	call   401430 <_init+0x430>

000000000040276c <seghandler>:
  40276c:	f3 0f 1e fa          	endbr64 
  402770:	50                   	push   %rax
  402771:	58                   	pop    %rax
  402772:	48 83 ec 08          	sub    $0x8,%rsp
  402776:	83 3d b7 4d 00 00 00 	cmpl   $0x0,0x4db7(%rip)        # 407534 <is_checker>
  40277d:	74 16                	je     402795 <seghandler+0x29>
  40277f:	48 8d 3d 58 1f 00 00 	lea    0x1f58(%rip),%rdi        # 4046de <_IO_stdin_used+0x6de>
  402786:	e8 25 eb ff ff       	call   4012b0 <_init+0x2b0>
  40278b:	b8 00 00 00 00       	mov    $0x0,%eax
  402790:	e8 bd fb ff ff       	call   402352 <check_fail>
  402795:	48 8d 3d f4 1b 00 00 	lea    0x1bf4(%rip),%rdi        # 404390 <_IO_stdin_used+0x390>
  40279c:	e8 0f eb ff ff       	call   4012b0 <_init+0x2b0>
  4027a1:	48 8d 3d 20 1f 00 00 	lea    0x1f20(%rip),%rdi        # 4046c8 <_IO_stdin_used+0x6c8>
  4027a8:	e8 03 eb ff ff       	call   4012b0 <_init+0x2b0>
  4027ad:	be 00 00 00 00       	mov    $0x0,%esi
  4027b2:	bf 00 00 00 00       	mov    $0x0,%edi
  4027b7:	e8 2a fc ff ff       	call   4023e6 <notify_server>
  4027bc:	bf 01 00 00 00       	mov    $0x1,%edi
  4027c1:	e8 6a ec ff ff       	call   401430 <_init+0x430>

00000000004027c6 <illegalhandler>:
  4027c6:	f3 0f 1e fa          	endbr64 
  4027ca:	50                   	push   %rax
  4027cb:	58                   	pop    %rax
  4027cc:	48 83 ec 08          	sub    $0x8,%rsp
  4027d0:	83 3d 5d 4d 00 00 00 	cmpl   $0x0,0x4d5d(%rip)        # 407534 <is_checker>
  4027d7:	74 16                	je     4027ef <illegalhandler+0x29>
  4027d9:	48 8d 3d 11 1f 00 00 	lea    0x1f11(%rip),%rdi        # 4046f1 <_IO_stdin_used+0x6f1>
  4027e0:	e8 cb ea ff ff       	call   4012b0 <_init+0x2b0>
  4027e5:	b8 00 00 00 00       	mov    $0x0,%eax
  4027ea:	e8 63 fb ff ff       	call   402352 <check_fail>
  4027ef:	48 8d 3d c2 1b 00 00 	lea    0x1bc2(%rip),%rdi        # 4043b8 <_IO_stdin_used+0x3b8>
  4027f6:	e8 b5 ea ff ff       	call   4012b0 <_init+0x2b0>
  4027fb:	48 8d 3d c6 1e 00 00 	lea    0x1ec6(%rip),%rdi        # 4046c8 <_IO_stdin_used+0x6c8>
  402802:	e8 a9 ea ff ff       	call   4012b0 <_init+0x2b0>
  402807:	be 00 00 00 00       	mov    $0x0,%esi
  40280c:	bf 00 00 00 00       	mov    $0x0,%edi
  402811:	e8 d0 fb ff ff       	call   4023e6 <notify_server>
  402816:	bf 01 00 00 00       	mov    $0x1,%edi
  40281b:	e8 10 ec ff ff       	call   401430 <_init+0x430>

0000000000402820 <sigalrmhandler>:
  402820:	f3 0f 1e fa          	endbr64 
  402824:	50                   	push   %rax
  402825:	58                   	pop    %rax
  402826:	48 83 ec 08          	sub    $0x8,%rsp
  40282a:	83 3d 03 4d 00 00 00 	cmpl   $0x0,0x4d03(%rip)        # 407534 <is_checker>
  402831:	74 16                	je     402849 <sigalrmhandler+0x29>
  402833:	48 8d 3d cb 1e 00 00 	lea    0x1ecb(%rip),%rdi        # 404705 <_IO_stdin_used+0x705>
  40283a:	e8 71 ea ff ff       	call   4012b0 <_init+0x2b0>
  40283f:	b8 00 00 00 00       	mov    $0x0,%eax
  402844:	e8 09 fb ff ff       	call   402352 <check_fail>
  402849:	ba 05 00 00 00       	mov    $0x5,%edx
  40284e:	48 8d 35 93 1b 00 00 	lea    0x1b93(%rip),%rsi        # 4043e8 <_IO_stdin_used+0x3e8>
  402855:	bf 02 00 00 00       	mov    $0x2,%edi
  40285a:	b8 00 00 00 00       	mov    $0x0,%eax
  40285f:	e8 6c eb ff ff       	call   4013d0 <_init+0x3d0>
  402864:	be 00 00 00 00       	mov    $0x0,%esi
  402869:	bf 00 00 00 00       	mov    $0x0,%edi
  40286e:	e8 73 fb ff ff       	call   4023e6 <notify_server>
  402873:	bf 01 00 00 00       	mov    $0x1,%edi
  402878:	e8 b3 eb ff ff       	call   401430 <_init+0x430>

000000000040287d <launch>:
  40287d:	f3 0f 1e fa          	endbr64 
  402881:	55                   	push   %rbp
  402882:	48 89 e5             	mov    %rsp,%rbp
  402885:	48 83 ec 10          	sub    $0x10,%rsp
  402889:	48 89 fa             	mov    %rdi,%rdx
  40288c:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  402893:	00 00 
  402895:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
  402899:	31 c0                	xor    %eax,%eax
  40289b:	48 8d 47 17          	lea    0x17(%rdi),%rax
  40289f:	48 89 c6             	mov    %rax,%rsi
  4028a2:	48 83 e6 f0          	and    $0xfffffffffffffff0,%rsi
  4028a6:	48 25 00 f0 ff ff    	and    $0xfffffffffffff000,%rax
  4028ac:	48 89 e1             	mov    %rsp,%rcx
  4028af:	48 29 c1             	sub    %rax,%rcx
  4028b2:	48 39 cc             	cmp    %rcx,%rsp
  4028b5:	74 12                	je     4028c9 <launch+0x4c>
  4028b7:	48 81 ec 00 10 00 00 	sub    $0x1000,%rsp
  4028be:	48 83 8c 24 f8 0f 00 	orq    $0x0,0xff8(%rsp)
  4028c5:	00 00 
  4028c7:	eb e9                	jmp    4028b2 <launch+0x35>
  4028c9:	48 89 f0             	mov    %rsi,%rax
  4028cc:	25 ff 0f 00 00       	and    $0xfff,%eax
  4028d1:	48 29 c4             	sub    %rax,%rsp
  4028d4:	48 85 c0             	test   %rax,%rax
  4028d7:	74 06                	je     4028df <launch+0x62>
  4028d9:	48 83 4c 04 f8 00    	orq    $0x0,-0x8(%rsp,%rax,1)
  4028df:	48 8d 7c 24 0f       	lea    0xf(%rsp),%rdi
  4028e4:	48 83 e7 f0          	and    $0xfffffffffffffff0,%rdi
  4028e8:	48 89 d1             	mov    %rdx,%rcx
  4028eb:	be f4 00 00 00       	mov    $0xf4,%esi
  4028f0:	e8 2b eb ff ff       	call   401420 <_init+0x420>
  4028f5:	48 8b 05 a4 4b 00 00 	mov    0x4ba4(%rip),%rax        # 4074a0 <stdin@GLIBC_2.2.5>
  4028fc:	48 39 05 15 4c 00 00 	cmp    %rax,0x4c15(%rip)        # 407518 <infile>
  402903:	74 3a                	je     40293f <launch+0xc2>
  402905:	c7 05 19 4c 00 00 00 	movl   $0x0,0x4c19(%rip)        # 407528 <vlevel>
  40290c:	00 00 00 
  40290f:	b8 00 00 00 00       	mov    $0x0,%eax
  402914:	e8 cb f7 ff ff       	call   4020e4 <test>
  402919:	83 3d 14 4c 00 00 00 	cmpl   $0x0,0x4c14(%rip)        # 407534 <is_checker>
  402920:	75 35                	jne    402957 <launch+0xda>
  402922:	48 8d 3d fc 1d 00 00 	lea    0x1dfc(%rip),%rdi        # 404725 <_IO_stdin_used+0x725>
  402929:	e8 82 e9 ff ff       	call   4012b0 <_init+0x2b0>
  40292e:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  402932:	64 48 2b 04 25 28 00 	sub    %fs:0x28,%rax
  402939:	00 00 
  40293b:	75 30                	jne    40296d <launch+0xf0>
  40293d:	c9                   	leave  
  40293e:	c3                   	ret    
  40293f:	48 8d 35 c7 1d 00 00 	lea    0x1dc7(%rip),%rsi        # 40470d <_IO_stdin_used+0x70d>
  402946:	bf 02 00 00 00       	mov    $0x2,%edi
  40294b:	b8 00 00 00 00       	mov    $0x0,%eax
  402950:	e8 7b ea ff ff       	call   4013d0 <_init+0x3d0>
  402955:	eb ae                	jmp    402905 <launch+0x88>
  402957:	48 8d 3d bc 1d 00 00 	lea    0x1dbc(%rip),%rdi        # 40471a <_IO_stdin_used+0x71a>
  40295e:	e8 4d e9 ff ff       	call   4012b0 <_init+0x2b0>
  402963:	b8 00 00 00 00       	mov    $0x0,%eax
  402968:	e8 e5 f9 ff ff       	call   402352 <check_fail>
  40296d:	e8 6e e9 ff ff       	call   4012e0 <_init+0x2e0>

0000000000402972 <stable_launch>:
  402972:	f3 0f 1e fa          	endbr64 
  402976:	53                   	push   %rbx
  402977:	48 89 3d 92 4b 00 00 	mov    %rdi,0x4b92(%rip)        # 407510 <global_offset>
  40297e:	41 b9 00 00 00 00    	mov    $0x0,%r9d
  402984:	41 b8 00 00 00 00    	mov    $0x0,%r8d
  40298a:	b9 32 01 00 00       	mov    $0x132,%ecx
  40298f:	ba 07 00 00 00       	mov    $0x7,%edx
  402994:	be 00 00 10 00       	mov    $0x100000,%esi
  402999:	bf 00 60 58 55       	mov    $0x55586000,%edi
  40299e:	e8 4d e9 ff ff       	call   4012f0 <_init+0x2f0>
  4029a3:	48 89 c3             	mov    %rax,%rbx
  4029a6:	48 3d 00 60 58 55    	cmp    $0x55586000,%rax
  4029ac:	75 43                	jne    4029f1 <stable_launch+0x7f>
  4029ae:	48 8d 90 00 00 10 00 	lea    0x100000(%rax),%rdx
  4029b5:	48 89 15 4c 4b 00 00 	mov    %rdx,0x4b4c(%rip)        # 407508 <stack_top>
  4029bc:	48 89 e0             	mov    %rsp,%rax
  4029bf:	48 89 d4             	mov    %rdx,%rsp
  4029c2:	48 89 c2             	mov    %rax,%rdx
  4029c5:	48 89 15 34 4b 00 00 	mov    %rdx,0x4b34(%rip)        # 407500 <global_save_stack>
  4029cc:	48 8b 3d 3d 4b 00 00 	mov    0x4b3d(%rip),%rdi        # 407510 <global_offset>
  4029d3:	e8 a5 fe ff ff       	call   40287d <launch>
  4029d8:	48 8b 05 21 4b 00 00 	mov    0x4b21(%rip),%rax        # 407500 <global_save_stack>
  4029df:	48 89 c4             	mov    %rax,%rsp
  4029e2:	be 00 00 10 00       	mov    $0x100000,%esi
  4029e7:	48 89 df             	mov    %rbx,%rdi
  4029ea:	e8 d1 e9 ff ff       	call   4013c0 <_init+0x3c0>
  4029ef:	5b                   	pop    %rbx
  4029f0:	c3                   	ret    
  4029f1:	be 00 00 10 00       	mov    $0x100000,%esi
  4029f6:	48 89 c7             	mov    %rax,%rdi
  4029f9:	e8 c2 e9 ff ff       	call   4013c0 <_init+0x3c0>
  4029fe:	b9 00 60 58 55       	mov    $0x55586000,%ecx
  402a03:	48 8d 15 16 1a 00 00 	lea    0x1a16(%rip),%rdx        # 404420 <_IO_stdin_used+0x420>
  402a0a:	be 02 00 00 00       	mov    $0x2,%esi
  402a0f:	48 8b 3d ca 4a 00 00 	mov    0x4aca(%rip),%rdi        # 4074e0 <stderr@GLIBC_2.2.5>
  402a16:	b8 00 00 00 00       	mov    $0x0,%eax
  402a1b:	e8 30 ea ff ff       	call   401450 <_init+0x450>
  402a20:	bf 01 00 00 00       	mov    $0x1,%edi
  402a25:	e8 06 ea ff ff       	call   401430 <_init+0x430>

0000000000402a2a <rio_readinitb>:
  402a2a:	89 37                	mov    %esi,(%rdi)
  402a2c:	c7 47 04 00 00 00 00 	movl   $0x0,0x4(%rdi)
  402a33:	48 8d 47 10          	lea    0x10(%rdi),%rax
  402a37:	48 89 47 08          	mov    %rax,0x8(%rdi)
  402a3b:	c3                   	ret    

0000000000402a3c <sigalrm_handler>:
  402a3c:	f3 0f 1e fa          	endbr64 
  402a40:	50                   	push   %rax
  402a41:	58                   	pop    %rax
  402a42:	48 83 ec 08          	sub    $0x8,%rsp
  402a46:	b9 00 00 00 00       	mov    $0x0,%ecx
  402a4b:	48 8d 15 f6 19 00 00 	lea    0x19f6(%rip),%rdx        # 404448 <_IO_stdin_used+0x448>
  402a52:	be 02 00 00 00       	mov    $0x2,%esi
  402a57:	48 8b 3d 82 4a 00 00 	mov    0x4a82(%rip),%rdi        # 4074e0 <stderr@GLIBC_2.2.5>
  402a5e:	b8 00 00 00 00       	mov    $0x0,%eax
  402a63:	e8 e8 e9 ff ff       	call   401450 <_init+0x450>
  402a68:	bf 01 00 00 00       	mov    $0x1,%edi
  402a6d:	e8 be e9 ff ff       	call   401430 <_init+0x430>

0000000000402a72 <rio_writen>:
  402a72:	41 55                	push   %r13
  402a74:	41 54                	push   %r12
  402a76:	55                   	push   %rbp
  402a77:	53                   	push   %rbx
  402a78:	48 83 ec 08          	sub    $0x8,%rsp
  402a7c:	41 89 fc             	mov    %edi,%r12d
  402a7f:	48 89 f5             	mov    %rsi,%rbp
  402a82:	49 89 d5             	mov    %rdx,%r13
  402a85:	48 89 d3             	mov    %rdx,%rbx
  402a88:	eb 06                	jmp    402a90 <rio_writen+0x1e>
  402a8a:	48 29 c3             	sub    %rax,%rbx
  402a8d:	48 01 c5             	add    %rax,%rbp
  402a90:	48 85 db             	test   %rbx,%rbx
  402a93:	74 24                	je     402ab9 <rio_writen+0x47>
  402a95:	48 89 da             	mov    %rbx,%rdx
  402a98:	48 89 ee             	mov    %rbp,%rsi
  402a9b:	44 89 e7             	mov    %r12d,%edi
  402a9e:	e8 1d e8 ff ff       	call   4012c0 <_init+0x2c0>
  402aa3:	48 85 c0             	test   %rax,%rax
  402aa6:	7f e2                	jg     402a8a <rio_writen+0x18>
  402aa8:	e8 c3 e7 ff ff       	call   401270 <_init+0x270>
  402aad:	83 38 04             	cmpl   $0x4,(%rax)
  402ab0:	75 15                	jne    402ac7 <rio_writen+0x55>
  402ab2:	b8 00 00 00 00       	mov    $0x0,%eax
  402ab7:	eb d1                	jmp    402a8a <rio_writen+0x18>
  402ab9:	4c 89 e8             	mov    %r13,%rax
  402abc:	48 83 c4 08          	add    $0x8,%rsp
  402ac0:	5b                   	pop    %rbx
  402ac1:	5d                   	pop    %rbp
  402ac2:	41 5c                	pop    %r12
  402ac4:	41 5d                	pop    %r13
  402ac6:	c3                   	ret    
  402ac7:	48 c7 c0 ff ff ff ff 	mov    $0xffffffffffffffff,%rax
  402ace:	eb ec                	jmp    402abc <rio_writen+0x4a>

0000000000402ad0 <rio_read>:
  402ad0:	41 55                	push   %r13
  402ad2:	41 54                	push   %r12
  402ad4:	55                   	push   %rbp
  402ad5:	53                   	push   %rbx
  402ad6:	48 83 ec 08          	sub    $0x8,%rsp
  402ada:	48 89 fb             	mov    %rdi,%rbx
  402add:	49 89 f5             	mov    %rsi,%r13
  402ae0:	49 89 d4             	mov    %rdx,%r12
  402ae3:	eb 0a                	jmp    402aef <rio_read+0x1f>
  402ae5:	e8 86 e7 ff ff       	call   401270 <_init+0x270>
  402aea:	83 38 04             	cmpl   $0x4,(%rax)
  402aed:	75 5f                	jne    402b4e <rio_read+0x7e>
  402aef:	8b 6b 04             	mov    0x4(%rbx),%ebp
  402af2:	85 ed                	test   %ebp,%ebp
  402af4:	7f 22                	jg     402b18 <rio_read+0x48>
  402af6:	48 8d 6b 10          	lea    0x10(%rbx),%rbp
  402afa:	8b 3b                	mov    (%rbx),%edi
  402afc:	ba 00 20 00 00       	mov    $0x2000,%edx
  402b01:	48 89 ee             	mov    %rbp,%rsi
  402b04:	e8 17 e8 ff ff       	call   401320 <_init+0x320>
  402b09:	89 43 04             	mov    %eax,0x4(%rbx)
  402b0c:	85 c0                	test   %eax,%eax
  402b0e:	78 d5                	js     402ae5 <rio_read+0x15>
  402b10:	74 45                	je     402b57 <rio_read+0x87>
  402b12:	48 89 6b 08          	mov    %rbp,0x8(%rbx)
  402b16:	eb d7                	jmp    402aef <rio_read+0x1f>
  402b18:	89 e8                	mov    %ebp,%eax
  402b1a:	4c 39 e0             	cmp    %r12,%rax
  402b1d:	72 03                	jb     402b22 <rio_read+0x52>
  402b1f:	44 89 e5             	mov    %r12d,%ebp
  402b22:	4c 63 e5             	movslq %ebp,%r12
  402b25:	48 8b 73 08          	mov    0x8(%rbx),%rsi
  402b29:	4c 89 e2             	mov    %r12,%rdx
  402b2c:	4c 89 ef             	mov    %r13,%rdi
  402b2f:	e8 4c e8 ff ff       	call   401380 <_init+0x380>
  402b34:	4c 01 63 08          	add    %r12,0x8(%rbx)
  402b38:	8b 43 04             	mov    0x4(%rbx),%eax
  402b3b:	29 e8                	sub    %ebp,%eax
  402b3d:	89 43 04             	mov    %eax,0x4(%rbx)
  402b40:	4c 89 e0             	mov    %r12,%rax
  402b43:	48 83 c4 08          	add    $0x8,%rsp
  402b47:	5b                   	pop    %rbx
  402b48:	5d                   	pop    %rbp
  402b49:	41 5c                	pop    %r12
  402b4b:	41 5d                	pop    %r13
  402b4d:	c3                   	ret    
  402b4e:	48 c7 c0 ff ff ff ff 	mov    $0xffffffffffffffff,%rax
  402b55:	eb ec                	jmp    402b43 <rio_read+0x73>
  402b57:	b8 00 00 00 00       	mov    $0x0,%eax
  402b5c:	eb e5                	jmp    402b43 <rio_read+0x73>

0000000000402b5e <rio_readlineb>:
  402b5e:	41 55                	push   %r13
  402b60:	41 54                	push   %r12
  402b62:	55                   	push   %rbp
  402b63:	53                   	push   %rbx
  402b64:	48 83 ec 18          	sub    $0x18,%rsp
  402b68:	49 89 fd             	mov    %rdi,%r13
  402b6b:	48 89 f5             	mov    %rsi,%rbp
  402b6e:	49 89 d4             	mov    %rdx,%r12
  402b71:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  402b78:	00 00 
  402b7a:	48 89 44 24 08       	mov    %rax,0x8(%rsp)
  402b7f:	31 c0                	xor    %eax,%eax
  402b81:	bb 01 00 00 00       	mov    $0x1,%ebx
  402b86:	eb 18                	jmp    402ba0 <rio_readlineb+0x42>
  402b88:	85 c0                	test   %eax,%eax
  402b8a:	75 65                	jne    402bf1 <rio_readlineb+0x93>
  402b8c:	48 83 fb 01          	cmp    $0x1,%rbx
  402b90:	75 3d                	jne    402bcf <rio_readlineb+0x71>
  402b92:	b8 00 00 00 00       	mov    $0x0,%eax
  402b97:	eb 3d                	jmp    402bd6 <rio_readlineb+0x78>
  402b99:	48 83 c3 01          	add    $0x1,%rbx
  402b9d:	48 89 d5             	mov    %rdx,%rbp
  402ba0:	4c 39 e3             	cmp    %r12,%rbx
  402ba3:	73 2a                	jae    402bcf <rio_readlineb+0x71>
  402ba5:	48 8d 74 24 07       	lea    0x7(%rsp),%rsi
  402baa:	ba 01 00 00 00       	mov    $0x1,%edx
  402baf:	4c 89 ef             	mov    %r13,%rdi
  402bb2:	e8 19 ff ff ff       	call   402ad0 <rio_read>
  402bb7:	83 f8 01             	cmp    $0x1,%eax
  402bba:	75 cc                	jne    402b88 <rio_readlineb+0x2a>
  402bbc:	48 8d 55 01          	lea    0x1(%rbp),%rdx
  402bc0:	0f b6 44 24 07       	movzbl 0x7(%rsp),%eax
  402bc5:	88 45 00             	mov    %al,0x0(%rbp)
  402bc8:	3c 0a                	cmp    $0xa,%al
  402bca:	75 cd                	jne    402b99 <rio_readlineb+0x3b>
  402bcc:	48 89 d5             	mov    %rdx,%rbp
  402bcf:	c6 45 00 00          	movb   $0x0,0x0(%rbp)
  402bd3:	48 89 d8             	mov    %rbx,%rax
  402bd6:	48 8b 54 24 08       	mov    0x8(%rsp),%rdx
  402bdb:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
  402be2:	00 00 
  402be4:	75 14                	jne    402bfa <rio_readlineb+0x9c>
  402be6:	48 83 c4 18          	add    $0x18,%rsp
  402bea:	5b                   	pop    %rbx
  402beb:	5d                   	pop    %rbp
  402bec:	41 5c                	pop    %r12
  402bee:	41 5d                	pop    %r13
  402bf0:	c3                   	ret    
  402bf1:	48 c7 c0 ff ff ff ff 	mov    $0xffffffffffffffff,%rax
  402bf8:	eb dc                	jmp    402bd6 <rio_readlineb+0x78>
  402bfa:	e8 e1 e6 ff ff       	call   4012e0 <_init+0x2e0>

0000000000402bff <urlencode>:
  402bff:	41 54                	push   %r12
  402c01:	55                   	push   %rbp
  402c02:	53                   	push   %rbx
  402c03:	48 83 ec 10          	sub    $0x10,%rsp
  402c07:	48 89 fb             	mov    %rdi,%rbx
  402c0a:	48 89 f5             	mov    %rsi,%rbp
  402c0d:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  402c14:	00 00 
  402c16:	48 89 44 24 08       	mov    %rax,0x8(%rsp)
  402c1b:	31 c0                	xor    %eax,%eax
  402c1d:	e8 ae e6 ff ff       	call   4012d0 <_init+0x2d0>
  402c22:	eb 0f                	jmp    402c33 <urlencode+0x34>
  402c24:	44 88 45 00          	mov    %r8b,0x0(%rbp)
  402c28:	48 8d 6d 01          	lea    0x1(%rbp),%rbp
  402c2c:	48 83 c3 01          	add    $0x1,%rbx
  402c30:	44 89 e0             	mov    %r12d,%eax
  402c33:	44 8d 60 ff          	lea    -0x1(%rax),%r12d
  402c37:	85 c0                	test   %eax,%eax
  402c39:	0f 84 a8 00 00 00    	je     402ce7 <urlencode+0xe8>
  402c3f:	44 0f b6 03          	movzbl (%rbx),%r8d
  402c43:	41 80 f8 2a          	cmp    $0x2a,%r8b
  402c47:	0f 94 c0             	sete   %al
  402c4a:	41 80 f8 2d          	cmp    $0x2d,%r8b
  402c4e:	0f 94 c2             	sete   %dl
  402c51:	08 d0                	or     %dl,%al
  402c53:	75 cf                	jne    402c24 <urlencode+0x25>
  402c55:	41 80 f8 2e          	cmp    $0x2e,%r8b
  402c59:	74 c9                	je     402c24 <urlencode+0x25>
  402c5b:	41 80 f8 5f          	cmp    $0x5f,%r8b
  402c5f:	74 c3                	je     402c24 <urlencode+0x25>
  402c61:	41 8d 40 d0          	lea    -0x30(%r8),%eax
  402c65:	3c 09                	cmp    $0x9,%al
  402c67:	76 bb                	jbe    402c24 <urlencode+0x25>
  402c69:	41 8d 40 bf          	lea    -0x41(%r8),%eax
  402c6d:	3c 19                	cmp    $0x19,%al
  402c6f:	76 b3                	jbe    402c24 <urlencode+0x25>
  402c71:	41 8d 40 9f          	lea    -0x61(%r8),%eax
  402c75:	3c 19                	cmp    $0x19,%al
  402c77:	76 ab                	jbe    402c24 <urlencode+0x25>
  402c79:	41 80 f8 20          	cmp    $0x20,%r8b
  402c7d:	74 56                	je     402cd5 <urlencode+0xd6>
  402c7f:	41 8d 40 e0          	lea    -0x20(%r8),%eax
  402c83:	3c 5f                	cmp    $0x5f,%al
  402c85:	0f 96 c0             	setbe  %al
  402c88:	41 80 f8 09          	cmp    $0x9,%r8b
  402c8c:	0f 94 c2             	sete   %dl
  402c8f:	08 d0                	or     %dl,%al
  402c91:	74 4f                	je     402ce2 <urlencode+0xe3>
  402c93:	48 89 e7             	mov    %rsp,%rdi
  402c96:	45 0f b6 c0          	movzbl %r8b,%r8d
  402c9a:	48 8d 0d 92 1a 00 00 	lea    0x1a92(%rip),%rcx        # 404733 <_IO_stdin_used+0x733>
  402ca1:	ba 08 00 00 00       	mov    $0x8,%edx
  402ca6:	be 02 00 00 00       	mov    $0x2,%esi
  402cab:	b8 00 00 00 00       	mov    $0x0,%eax
  402cb0:	e8 bb e7 ff ff       	call   401470 <_init+0x470>
  402cb5:	0f b6 04 24          	movzbl (%rsp),%eax
  402cb9:	88 45 00             	mov    %al,0x0(%rbp)
  402cbc:	0f b6 44 24 01       	movzbl 0x1(%rsp),%eax
  402cc1:	88 45 01             	mov    %al,0x1(%rbp)
  402cc4:	0f b6 44 24 02       	movzbl 0x2(%rsp),%eax
  402cc9:	88 45 02             	mov    %al,0x2(%rbp)
  402ccc:	48 8d 6d 03          	lea    0x3(%rbp),%rbp
  402cd0:	e9 57 ff ff ff       	jmp    402c2c <urlencode+0x2d>
  402cd5:	c6 45 00 2b          	movb   $0x2b,0x0(%rbp)
  402cd9:	48 8d 6d 01          	lea    0x1(%rbp),%rbp
  402cdd:	e9 4a ff ff ff       	jmp    402c2c <urlencode+0x2d>
  402ce2:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  402ce7:	48 8b 54 24 08       	mov    0x8(%rsp),%rdx
  402cec:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
  402cf3:	00 00 
  402cf5:	75 09                	jne    402d00 <urlencode+0x101>
  402cf7:	48 83 c4 10          	add    $0x10,%rsp
  402cfb:	5b                   	pop    %rbx
  402cfc:	5d                   	pop    %rbp
  402cfd:	41 5c                	pop    %r12
  402cff:	c3                   	ret    
  402d00:	e8 db e5 ff ff       	call   4012e0 <_init+0x2e0>

0000000000402d05 <submitr>:
  402d05:	f3 0f 1e fa          	endbr64 
  402d09:	41 57                	push   %r15
  402d0b:	41 56                	push   %r14
  402d0d:	41 55                	push   %r13
  402d0f:	41 54                	push   %r12
  402d11:	55                   	push   %rbp
  402d12:	53                   	push   %rbx
  402d13:	4c 8d 9c 24 00 60 ff 	lea    -0xa000(%rsp),%r11
  402d1a:	ff 
  402d1b:	48 81 ec 00 10 00 00 	sub    $0x1000,%rsp
  402d22:	48 83 0c 24 00       	orq    $0x0,(%rsp)
  402d27:	4c 39 dc             	cmp    %r11,%rsp
  402d2a:	75 ef                	jne    402d1b <submitr+0x16>
  402d2c:	48 81 ec e8 00 00 00 	sub    $0xe8,%rsp
  402d33:	48 89 fd             	mov    %rdi,%rbp
  402d36:	41 89 f7             	mov    %esi,%r15d
  402d39:	48 89 54 24 08       	mov    %rdx,0x8(%rsp)
  402d3e:	48 89 4c 24 10       	mov    %rcx,0x10(%rsp)
  402d43:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
  402d48:	4d 89 cc             	mov    %r9,%r12
  402d4b:	4c 8b b4 24 20 a1 00 	mov    0xa120(%rsp),%r14
  402d52:	00 
  402d53:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  402d5a:	00 00 
  402d5c:	48 89 84 24 d8 a0 00 	mov    %rax,0xa0d8(%rsp)
  402d63:	00 
  402d64:	31 c0                	xor    %eax,%eax
  402d66:	c7 44 24 2c 00 00 00 	movl   $0x0,0x2c(%rsp)
  402d6d:	00 
  402d6e:	ba 00 00 00 00       	mov    $0x0,%edx
  402d73:	be 01 00 00 00       	mov    $0x1,%esi
  402d78:	bf 02 00 00 00       	mov    $0x2,%edi
  402d7d:	e8 fe e6 ff ff       	call   401480 <_init+0x480>
  402d82:	85 c0                	test   %eax,%eax
  402d84:	0f 88 6a 02 00 00    	js     402ff4 <submitr+0x2ef>
  402d8a:	89 c3                	mov    %eax,%ebx
  402d8c:	48 89 ef             	mov    %rbp,%rdi
  402d8f:	e8 bc e5 ff ff       	call   401350 <_init+0x350>
  402d94:	48 85 c0             	test   %rax,%rax
  402d97:	0f 84 a3 02 00 00    	je     403040 <submitr+0x33b>
  402d9d:	4c 8d 6c 24 30       	lea    0x30(%rsp),%r13
  402da2:	66 0f ef c0          	pxor   %xmm0,%xmm0
  402da6:	0f 29 44 24 30       	movaps %xmm0,0x30(%rsp)
  402dab:	66 c7 44 24 30 02 00 	movw   $0x2,0x30(%rsp)
  402db2:	48 63 50 14          	movslq 0x14(%rax),%rdx
  402db6:	48 8b 40 18          	mov    0x18(%rax),%rax
  402dba:	48 8b 30             	mov    (%rax),%rsi
  402dbd:	48 8d 7c 24 34       	lea    0x34(%rsp),%rdi
  402dc2:	b9 0c 00 00 00       	mov    $0xc,%ecx
  402dc7:	e8 94 e5 ff ff       	call   401360 <_init+0x360>
  402dcc:	66 41 c1 c7 08       	rol    $0x8,%r15w
  402dd1:	66 44 89 7c 24 32    	mov    %r15w,0x32(%rsp)
  402dd7:	ba 10 00 00 00       	mov    $0x10,%edx
  402ddc:	4c 89 ee             	mov    %r13,%rsi
  402ddf:	89 df                	mov    %ebx,%edi
  402de1:	e8 5a e6 ff ff       	call   401440 <_init+0x440>
  402de6:	85 c0                	test   %eax,%eax
  402de8:	0f 88 b6 02 00 00    	js     4030a4 <submitr+0x39f>
  402dee:	4c 89 e7             	mov    %r12,%rdi
  402df1:	e8 da e4 ff ff       	call   4012d0 <_init+0x2d0>
  402df6:	49 89 c5             	mov    %rax,%r13
  402df9:	48 8b 7c 24 08       	mov    0x8(%rsp),%rdi
  402dfe:	e8 cd e4 ff ff       	call   4012d0 <_init+0x2d0>
  402e03:	49 89 c7             	mov    %rax,%r15
  402e06:	48 8b 7c 24 10       	mov    0x10(%rsp),%rdi
  402e0b:	e8 c0 e4 ff ff       	call   4012d0 <_init+0x2d0>
  402e10:	49 01 c7             	add    %rax,%r15
  402e13:	48 8b 7c 24 18       	mov    0x18(%rsp),%rdi
  402e18:	e8 b3 e4 ff ff       	call   4012d0 <_init+0x2d0>
  402e1d:	49 01 c7             	add    %rax,%r15
  402e20:	4b 8d 44 6d 00       	lea    0x0(%r13,%r13,2),%rax
  402e25:	49 8d 84 07 80 00 00 	lea    0x80(%r15,%rax,1),%rax
  402e2c:	00 
  402e2d:	48 3d 00 20 00 00    	cmp    $0x2000,%rax
  402e33:	0f 87 c1 02 00 00    	ja     4030fa <submitr+0x3f5>
  402e39:	48 8d b4 24 50 20 00 	lea    0x2050(%rsp),%rsi
  402e40:	00 
  402e41:	b9 00 04 00 00       	mov    $0x400,%ecx
  402e46:	b8 00 00 00 00       	mov    $0x0,%eax
  402e4b:	48 89 f7             	mov    %rsi,%rdi
  402e4e:	f3 48 ab             	rep stos %rax,%es:(%rdi)
  402e51:	4c 89 e7             	mov    %r12,%rdi
  402e54:	e8 a6 fd ff ff       	call   402bff <urlencode>
  402e59:	85 c0                	test   %eax,%eax
  402e5b:	0f 88 0b 03 00 00    	js     40316c <submitr+0x467>
  402e61:	4c 8d ac 24 50 80 00 	lea    0x8050(%rsp),%r13
  402e68:	00 
  402e69:	55                   	push   %rbp
  402e6a:	48 8d 84 24 58 20 00 	lea    0x2058(%rsp),%rax
  402e71:	00 
  402e72:	50                   	push   %rax
  402e73:	4c 8b 4c 24 18       	mov    0x18(%rsp),%r9
  402e78:	4c 8b 44 24 20       	mov    0x20(%rsp),%r8
  402e7d:	48 8d 0d ec 15 00 00 	lea    0x15ec(%rip),%rcx        # 404470 <_IO_stdin_used+0x470>
  402e84:	ba 80 20 00 00       	mov    $0x2080,%edx
  402e89:	be 02 00 00 00       	mov    $0x2,%esi
  402e8e:	4c 89 ef             	mov    %r13,%rdi
  402e91:	b8 00 00 00 00       	mov    $0x0,%eax
  402e96:	e8 d5 e5 ff ff       	call   401470 <_init+0x470>
  402e9b:	4c 89 ef             	mov    %r13,%rdi
  402e9e:	e8 2d e4 ff ff       	call   4012d0 <_init+0x2d0>
  402ea3:	48 89 c2             	mov    %rax,%rdx
  402ea6:	4c 89 ee             	mov    %r13,%rsi
  402ea9:	89 df                	mov    %ebx,%edi
  402eab:	e8 c2 fb ff ff       	call   402a72 <rio_writen>
  402eb0:	48 83 c4 10          	add    $0x10,%rsp
  402eb4:	48 85 c0             	test   %rax,%rax
  402eb7:	0f 88 37 03 00 00    	js     4031f4 <submitr+0x4ef>
  402ebd:	48 8d 6c 24 40       	lea    0x40(%rsp),%rbp
  402ec2:	89 de                	mov    %ebx,%esi
  402ec4:	48 89 ef             	mov    %rbp,%rdi
  402ec7:	e8 5e fb ff ff       	call   402a2a <rio_readinitb>
  402ecc:	48 8d b4 24 50 80 00 	lea    0x8050(%rsp),%rsi
  402ed3:	00 
  402ed4:	ba 00 20 00 00       	mov    $0x2000,%edx
  402ed9:	48 89 ef             	mov    %rbp,%rdi
  402edc:	e8 7d fc ff ff       	call   402b5e <rio_readlineb>
  402ee1:	48 85 c0             	test   %rax,%rax
  402ee4:	0f 8e 76 03 00 00    	jle    403260 <submitr+0x55b>
  402eea:	48 8d 4c 24 2c       	lea    0x2c(%rsp),%rcx
  402eef:	48 8d 94 24 50 40 00 	lea    0x4050(%rsp),%rdx
  402ef6:	00 
  402ef7:	48 8d bc 24 50 80 00 	lea    0x8050(%rsp),%rdi
  402efe:	00 
  402eff:	4c 8d 84 24 50 60 00 	lea    0x6050(%rsp),%r8
  402f06:	00 
  402f07:	48 8d 35 2c 18 00 00 	lea    0x182c(%rip),%rsi        # 40473a <_IO_stdin_used+0x73a>
  402f0e:	b8 00 00 00 00       	mov    $0x0,%eax
  402f13:	e8 98 e4 ff ff       	call   4013b0 <_init+0x3b0>
  402f18:	48 8d bc 24 50 80 00 	lea    0x8050(%rsp),%rdi
  402f1f:	00 
  402f20:	48 8d 35 2a 18 00 00 	lea    0x182a(%rip),%rsi        # 404751 <_IO_stdin_used+0x751>
  402f27:	e8 04 e4 ff ff       	call   401330 <_init+0x330>
  402f2c:	85 c0                	test   %eax,%eax
  402f2e:	0f 84 ac 03 00 00    	je     4032e0 <submitr+0x5db>
  402f34:	48 8d b4 24 50 80 00 	lea    0x8050(%rsp),%rsi
  402f3b:	00 
  402f3c:	48 8d 7c 24 40       	lea    0x40(%rsp),%rdi
  402f41:	ba 00 20 00 00       	mov    $0x2000,%edx
  402f46:	e8 13 fc ff ff       	call   402b5e <rio_readlineb>
  402f4b:	48 85 c0             	test   %rax,%rax
  402f4e:	7f c8                	jg     402f18 <submitr+0x213>
  402f50:	48 b8 45 72 72 6f 72 	movabs $0x43203a726f727245,%rax
  402f57:	3a 20 43 
  402f5a:	48 ba 6c 69 65 6e 74 	movabs $0x6e7520746e65696c,%rdx
  402f61:	20 75 6e 
  402f64:	49 89 06             	mov    %rax,(%r14)
  402f67:	49 89 56 08          	mov    %rdx,0x8(%r14)
  402f6b:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  402f72:	74 6f 20 
  402f75:	48 ba 72 65 61 64 20 	movabs $0x6165682064616572,%rdx
  402f7c:	68 65 61 
  402f7f:	49 89 46 10          	mov    %rax,0x10(%r14)
  402f83:	49 89 56 18          	mov    %rdx,0x18(%r14)
  402f87:	48 b8 64 65 72 73 20 	movabs $0x6f72662073726564,%rax
  402f8e:	66 72 6f 
  402f91:	48 ba 6d 20 74 68 65 	movabs $0x657220656874206d,%rdx
  402f98:	20 72 65 
  402f9b:	49 89 46 20          	mov    %rax,0x20(%r14)
  402f9f:	49 89 56 28          	mov    %rdx,0x28(%r14)
  402fa3:	48 b8 65 20 72 65 73 	movabs $0x746c757365722065,%rax
  402faa:	75 6c 74 
  402fad:	48 ba 20 73 65 72 76 	movabs $0x72657672657320,%rdx
  402fb4:	65 72 00 
  402fb7:	49 89 46 2c          	mov    %rax,0x2c(%r14)
  402fbb:	49 89 56 34          	mov    %rdx,0x34(%r14)
  402fbf:	89 df                	mov    %ebx,%edi
  402fc1:	e8 4a e3 ff ff       	call   401310 <_init+0x310>
  402fc6:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  402fcb:	48 8b 94 24 d8 a0 00 	mov    0xa0d8(%rsp),%rdx
  402fd2:	00 
  402fd3:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
  402fda:	00 00 
  402fdc:	0f 85 4b 04 00 00    	jne    40342d <submitr+0x728>
  402fe2:	48 81 c4 e8 a0 00 00 	add    $0xa0e8,%rsp
  402fe9:	5b                   	pop    %rbx
  402fea:	5d                   	pop    %rbp
  402feb:	41 5c                	pop    %r12
  402fed:	41 5d                	pop    %r13
  402fef:	41 5e                	pop    %r14
  402ff1:	41 5f                	pop    %r15
  402ff3:	c3                   	ret    
  402ff4:	48 b8 45 72 72 6f 72 	movabs $0x43203a726f727245,%rax
  402ffb:	3a 20 43 
  402ffe:	48 ba 6c 69 65 6e 74 	movabs $0x6e7520746e65696c,%rdx
  403005:	20 75 6e 
  403008:	49 89 06             	mov    %rax,(%r14)
  40300b:	49 89 56 08          	mov    %rdx,0x8(%r14)
  40300f:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  403016:	74 6f 20 
  403019:	48 ba 63 72 65 61 74 	movabs $0x7320657461657263,%rdx
  403020:	65 20 73 
  403023:	49 89 46 10          	mov    %rax,0x10(%r14)
  403027:	49 89 56 18          	mov    %rdx,0x18(%r14)
  40302b:	48 b8 20 73 6f 63 6b 	movabs $0x74656b636f7320,%rax
  403032:	65 74 00 
  403035:	49 89 46 1e          	mov    %rax,0x1e(%r14)
  403039:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  40303e:	eb 8b                	jmp    402fcb <submitr+0x2c6>
  403040:	48 b8 45 72 72 6f 72 	movabs $0x44203a726f727245,%rax
  403047:	3a 20 44 
  40304a:	48 ba 4e 53 20 69 73 	movabs $0x6e7520736920534e,%rdx
  403051:	20 75 6e 
  403054:	49 89 06             	mov    %rax,(%r14)
  403057:	49 89 56 08          	mov    %rdx,0x8(%r14)
  40305b:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  403062:	74 6f 20 
  403065:	48 ba 72 65 73 6f 6c 	movabs $0x2065766c6f736572,%rdx
  40306c:	76 65 20 
  40306f:	49 89 46 10          	mov    %rax,0x10(%r14)
  403073:	49 89 56 18          	mov    %rdx,0x18(%r14)
  403077:	48 b8 20 73 65 72 76 	movabs $0x2072657672657320,%rax
  40307e:	65 72 20 
  403081:	48 ba 61 64 64 72 65 	movabs $0x73736572646461,%rdx
  403088:	73 73 00 
  40308b:	49 89 46 1f          	mov    %rax,0x1f(%r14)
  40308f:	49 89 56 27          	mov    %rdx,0x27(%r14)
  403093:	89 df                	mov    %ebx,%edi
  403095:	e8 76 e2 ff ff       	call   401310 <_init+0x310>
  40309a:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  40309f:	e9 27 ff ff ff       	jmp    402fcb <submitr+0x2c6>
  4030a4:	48 b8 45 72 72 6f 72 	movabs $0x55203a726f727245,%rax
  4030ab:	3a 20 55 
  4030ae:	48 ba 6e 61 62 6c 65 	movabs $0x6f7420656c62616e,%rdx
  4030b5:	20 74 6f 
  4030b8:	49 89 06             	mov    %rax,(%r14)
  4030bb:	49 89 56 08          	mov    %rdx,0x8(%r14)
  4030bf:	48 b8 20 63 6f 6e 6e 	movabs $0x7463656e6e6f6320,%rax
  4030c6:	65 63 74 
  4030c9:	48 ba 20 74 6f 20 74 	movabs $0x20656874206f7420,%rdx
  4030d0:	68 65 20 
  4030d3:	49 89 46 10          	mov    %rax,0x10(%r14)
  4030d7:	49 89 56 18          	mov    %rdx,0x18(%r14)
  4030db:	48 b8 20 73 65 72 76 	movabs $0x72657672657320,%rax
  4030e2:	65 72 00 
  4030e5:	49 89 46 1f          	mov    %rax,0x1f(%r14)
  4030e9:	89 df                	mov    %ebx,%edi
  4030eb:	e8 20 e2 ff ff       	call   401310 <_init+0x310>
  4030f0:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  4030f5:	e9 d1 fe ff ff       	jmp    402fcb <submitr+0x2c6>
  4030fa:	48 b8 45 72 72 6f 72 	movabs $0x52203a726f727245,%rax
  403101:	3a 20 52 
  403104:	48 ba 65 73 75 6c 74 	movabs $0x747320746c757365,%rdx
  40310b:	20 73 74 
  40310e:	49 89 06             	mov    %rax,(%r14)
  403111:	49 89 56 08          	mov    %rdx,0x8(%r14)
  403115:	48 b8 72 69 6e 67 20 	movabs $0x6f6f7420676e6972,%rax
  40311c:	74 6f 6f 
  40311f:	48 ba 20 6c 61 72 67 	movabs $0x202e656772616c20,%rdx
  403126:	65 2e 20 
  403129:	49 89 46 10          	mov    %rax,0x10(%r14)
  40312d:	49 89 56 18          	mov    %rdx,0x18(%r14)
  403131:	48 b8 49 6e 63 72 65 	movabs $0x6573616572636e49,%rax
  403138:	61 73 65 
  40313b:	48 ba 20 53 55 42 4d 	movabs $0x5254494d42555320,%rdx
  403142:	49 54 52 
  403145:	49 89 46 20          	mov    %rax,0x20(%r14)
  403149:	49 89 56 28          	mov    %rdx,0x28(%r14)
  40314d:	48 b8 5f 4d 41 58 42 	movabs $0x46554258414d5f,%rax
  403154:	55 46 00 
  403157:	49 89 46 30          	mov    %rax,0x30(%r14)
  40315b:	89 df                	mov    %ebx,%edi
  40315d:	e8 ae e1 ff ff       	call   401310 <_init+0x310>
  403162:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  403167:	e9 5f fe ff ff       	jmp    402fcb <submitr+0x2c6>
  40316c:	48 b8 45 72 72 6f 72 	movabs $0x52203a726f727245,%rax
  403173:	3a 20 52 
  403176:	48 ba 65 73 75 6c 74 	movabs $0x747320746c757365,%rdx
  40317d:	20 73 74 
  403180:	49 89 06             	mov    %rax,(%r14)
  403183:	49 89 56 08          	mov    %rdx,0x8(%r14)
  403187:	48 b8 72 69 6e 67 20 	movabs $0x6e6f6320676e6972,%rax
  40318e:	63 6f 6e 
  403191:	48 ba 74 61 69 6e 73 	movabs $0x6e6120736e696174,%rdx
  403198:	20 61 6e 
  40319b:	49 89 46 10          	mov    %rax,0x10(%r14)
  40319f:	49 89 56 18          	mov    %rdx,0x18(%r14)
  4031a3:	48 b8 20 69 6c 6c 65 	movabs $0x6c6167656c6c6920,%rax
  4031aa:	67 61 6c 
  4031ad:	48 ba 20 6f 72 20 75 	movabs $0x72706e7520726f20,%rdx
  4031b4:	6e 70 72 
  4031b7:	49 89 46 20          	mov    %rax,0x20(%r14)
  4031bb:	49 89 56 28          	mov    %rdx,0x28(%r14)
  4031bf:	48 b8 69 6e 74 61 62 	movabs $0x20656c6261746e69,%rax
  4031c6:	6c 65 20 
  4031c9:	48 ba 63 68 61 72 61 	movabs $0x6574636172616863,%rdx
  4031d0:	63 74 65 
  4031d3:	49 89 46 30          	mov    %rax,0x30(%r14)
  4031d7:	49 89 56 38          	mov    %rdx,0x38(%r14)
  4031db:	41 c7 46 3f 65 72 2e 	movl   $0x2e7265,0x3f(%r14)
  4031e2:	00 
  4031e3:	89 df                	mov    %ebx,%edi
  4031e5:	e8 26 e1 ff ff       	call   401310 <_init+0x310>
  4031ea:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  4031ef:	e9 d7 fd ff ff       	jmp    402fcb <submitr+0x2c6>
  4031f4:	48 b8 45 72 72 6f 72 	movabs $0x43203a726f727245,%rax
  4031fb:	3a 20 43 
  4031fe:	48 ba 6c 69 65 6e 74 	movabs $0x6e7520746e65696c,%rdx
  403205:	20 75 6e 
  403208:	49 89 06             	mov    %rax,(%r14)
  40320b:	49 89 56 08          	mov    %rdx,0x8(%r14)
  40320f:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  403216:	74 6f 20 
  403219:	48 ba 77 72 69 74 65 	movabs $0x6f74206574697277,%rdx
  403220:	20 74 6f 
  403223:	49 89 46 10          	mov    %rax,0x10(%r14)
  403227:	49 89 56 18          	mov    %rdx,0x18(%r14)
  40322b:	48 b8 20 74 68 65 20 	movabs $0x7365722065687420,%rax
  403232:	72 65 73 
  403235:	48 ba 75 6c 74 20 73 	movabs $0x7672657320746c75,%rdx
  40323c:	65 72 76 
  40323f:	49 89 46 20          	mov    %rax,0x20(%r14)
  403243:	49 89 56 28          	mov    %rdx,0x28(%r14)
  403247:	41 c7 46 2f 76 65 72 	movl   $0x726576,0x2f(%r14)
  40324e:	00 
  40324f:	89 df                	mov    %ebx,%edi
  403251:	e8 ba e0 ff ff       	call   401310 <_init+0x310>
  403256:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  40325b:	e9 6b fd ff ff       	jmp    402fcb <submitr+0x2c6>
  403260:	48 b8 45 72 72 6f 72 	movabs $0x43203a726f727245,%rax
  403267:	3a 20 43 
  40326a:	48 ba 6c 69 65 6e 74 	movabs $0x6e7520746e65696c,%rdx
  403271:	20 75 6e 
  403274:	49 89 06             	mov    %rax,(%r14)
  403277:	49 89 56 08          	mov    %rdx,0x8(%r14)
  40327b:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  403282:	74 6f 20 
  403285:	48 ba 72 65 61 64 20 	movabs $0x7269662064616572,%rdx
  40328c:	66 69 72 
  40328f:	49 89 46 10          	mov    %rax,0x10(%r14)
  403293:	49 89 56 18          	mov    %rdx,0x18(%r14)
  403297:	48 b8 73 74 20 68 65 	movabs $0x6564616568207473,%rax
  40329e:	61 64 65 
  4032a1:	48 ba 72 20 66 72 6f 	movabs $0x72206d6f72662072,%rdx
  4032a8:	6d 20 72 
  4032ab:	49 89 46 20          	mov    %rax,0x20(%r14)
  4032af:	49 89 56 28          	mov    %rdx,0x28(%r14)
  4032b3:	48 b8 6d 20 72 65 73 	movabs $0x746c75736572206d,%rax
  4032ba:	75 6c 74 
  4032bd:	48 ba 20 73 65 72 76 	movabs $0x72657672657320,%rdx
  4032c4:	65 72 00 
  4032c7:	49 89 46 2d          	mov    %rax,0x2d(%r14)
  4032cb:	49 89 56 35          	mov    %rdx,0x35(%r14)
  4032cf:	89 df                	mov    %ebx,%edi
  4032d1:	e8 3a e0 ff ff       	call   401310 <_init+0x310>
  4032d6:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  4032db:	e9 eb fc ff ff       	jmp    402fcb <submitr+0x2c6>
  4032e0:	48 8d b4 24 50 80 00 	lea    0x8050(%rsp),%rsi
  4032e7:	00 
  4032e8:	48 8d 7c 24 40       	lea    0x40(%rsp),%rdi
  4032ed:	ba 00 20 00 00       	mov    $0x2000,%edx
  4032f2:	e8 67 f8 ff ff       	call   402b5e <rio_readlineb>
  4032f7:	48 85 c0             	test   %rax,%rax
  4032fa:	7e 78                	jle    403374 <submitr+0x66f>
  4032fc:	44 8b 44 24 2c       	mov    0x2c(%rsp),%r8d
  403301:	41 81 f8 c8 00 00 00 	cmp    $0xc8,%r8d
  403308:	0f 85 e6 00 00 00    	jne    4033f4 <submitr+0x6ef>
  40330e:	48 8d b4 24 50 80 00 	lea    0x8050(%rsp),%rsi
  403315:	00 
  403316:	4c 89 f7             	mov    %r14,%rdi
  403319:	e8 82 df ff ff       	call   4012a0 <_init+0x2a0>
  40331e:	89 df                	mov    %ebx,%edi
  403320:	e8 eb df ff ff       	call   401310 <_init+0x310>
  403325:	48 8d 35 1f 14 00 00 	lea    0x141f(%rip),%rsi        # 40474b <_IO_stdin_used+0x74b>
  40332c:	4c 89 f7             	mov    %r14,%rdi
  40332f:	e8 fc df ff ff       	call   401330 <_init+0x330>
  403334:	85 c0                	test   %eax,%eax
  403336:	0f 84 8f fc ff ff    	je     402fcb <submitr+0x2c6>
  40333c:	48 8d 35 0c 14 00 00 	lea    0x140c(%rip),%rsi        # 40474f <_IO_stdin_used+0x74f>
  403343:	4c 89 f7             	mov    %r14,%rdi
  403346:	e8 e5 df ff ff       	call   401330 <_init+0x330>
  40334b:	85 c0                	test   %eax,%eax
  40334d:	0f 84 78 fc ff ff    	je     402fcb <submitr+0x2c6>
  403353:	48 8d 35 fa 13 00 00 	lea    0x13fa(%rip),%rsi        # 404754 <_IO_stdin_used+0x754>
  40335a:	4c 89 f7             	mov    %r14,%rdi
  40335d:	e8 ce df ff ff       	call   401330 <_init+0x330>
  403362:	85 c0                	test   %eax,%eax
  403364:	0f 84 61 fc ff ff    	je     402fcb <submitr+0x2c6>
  40336a:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  40336f:	e9 57 fc ff ff       	jmp    402fcb <submitr+0x2c6>
  403374:	48 b8 45 72 72 6f 72 	movabs $0x43203a726f727245,%rax
  40337b:	3a 20 43 
  40337e:	48 ba 6c 69 65 6e 74 	movabs $0x6e7520746e65696c,%rdx
  403385:	20 75 6e 
  403388:	49 89 06             	mov    %rax,(%r14)
  40338b:	49 89 56 08          	mov    %rdx,0x8(%r14)
  40338f:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  403396:	74 6f 20 
  403399:	48 ba 72 65 61 64 20 	movabs $0x6174732064616572,%rdx
  4033a0:	73 74 61 
  4033a3:	49 89 46 10          	mov    %rax,0x10(%r14)
  4033a7:	49 89 56 18          	mov    %rdx,0x18(%r14)
  4033ab:	48 b8 74 75 73 20 6d 	movabs $0x7373656d20737574,%rax
  4033b2:	65 73 73 
  4033b5:	48 ba 61 67 65 20 66 	movabs $0x6d6f726620656761,%rdx
  4033bc:	72 6f 6d 
  4033bf:	49 89 46 20          	mov    %rax,0x20(%r14)
  4033c3:	49 89 56 28          	mov    %rdx,0x28(%r14)
  4033c7:	48 b8 6d 20 72 65 73 	movabs $0x746c75736572206d,%rax
  4033ce:	75 6c 74 
  4033d1:	48 ba 20 73 65 72 76 	movabs $0x72657672657320,%rdx
  4033d8:	65 72 00 
  4033db:	49 89 46 2f          	mov    %rax,0x2f(%r14)
  4033df:	49 89 56 37          	mov    %rdx,0x37(%r14)
  4033e3:	89 df                	mov    %ebx,%edi
  4033e5:	e8 26 df ff ff       	call   401310 <_init+0x310>
  4033ea:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  4033ef:	e9 d7 fb ff ff       	jmp    402fcb <submitr+0x2c6>
  4033f4:	4c 8d 8c 24 50 60 00 	lea    0x6050(%rsp),%r9
  4033fb:	00 
  4033fc:	48 8d 0d ad 10 00 00 	lea    0x10ad(%rip),%rcx        # 4044b0 <_IO_stdin_used+0x4b0>
  403403:	48 c7 c2 ff ff ff ff 	mov    $0xffffffffffffffff,%rdx
  40340a:	be 02 00 00 00       	mov    $0x2,%esi
  40340f:	4c 89 f7             	mov    %r14,%rdi
  403412:	b8 00 00 00 00       	mov    $0x0,%eax
  403417:	e8 54 e0 ff ff       	call   401470 <_init+0x470>
  40341c:	89 df                	mov    %ebx,%edi
  40341e:	e8 ed de ff ff       	call   401310 <_init+0x310>
  403423:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  403428:	e9 9e fb ff ff       	jmp    402fcb <submitr+0x2c6>
  40342d:	e8 ae de ff ff       	call   4012e0 <_init+0x2e0>

0000000000403432 <init_timeout>:
  403432:	f3 0f 1e fa          	endbr64 
  403436:	85 ff                	test   %edi,%edi
  403438:	74 26                	je     403460 <init_timeout+0x2e>
  40343a:	53                   	push   %rbx
  40343b:	89 fb                	mov    %edi,%ebx
  40343d:	78 1a                	js     403459 <init_timeout+0x27>
  40343f:	48 8d 35 f6 f5 ff ff 	lea    -0xa0a(%rip),%rsi        # 402a3c <sigalrm_handler>
  403446:	bf 0e 00 00 00       	mov    $0xe,%edi
  40344b:	e8 f0 de ff ff       	call   401340 <_init+0x340>
  403450:	89 df                	mov    %ebx,%edi
  403452:	e8 a9 de ff ff       	call   401300 <_init+0x300>
  403457:	5b                   	pop    %rbx
  403458:	c3                   	ret    
  403459:	bb 00 00 00 00       	mov    $0x0,%ebx
  40345e:	eb df                	jmp    40343f <init_timeout+0xd>
  403460:	c3                   	ret    

0000000000403461 <init_driver>:
  403461:	f3 0f 1e fa          	endbr64 
  403465:	41 54                	push   %r12
  403467:	55                   	push   %rbp
  403468:	53                   	push   %rbx
  403469:	48 83 ec 20          	sub    $0x20,%rsp
  40346d:	48 89 fd             	mov    %rdi,%rbp
  403470:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  403477:	00 00 
  403479:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
  40347e:	31 c0                	xor    %eax,%eax
  403480:	be 01 00 00 00       	mov    $0x1,%esi
  403485:	bf 0d 00 00 00       	mov    $0xd,%edi
  40348a:	e8 b1 de ff ff       	call   401340 <_init+0x340>
  40348f:	be 01 00 00 00       	mov    $0x1,%esi
  403494:	bf 1d 00 00 00       	mov    $0x1d,%edi
  403499:	e8 a2 de ff ff       	call   401340 <_init+0x340>
  40349e:	be 01 00 00 00       	mov    $0x1,%esi
  4034a3:	bf 1d 00 00 00       	mov    $0x1d,%edi
  4034a8:	e8 93 de ff ff       	call   401340 <_init+0x340>
  4034ad:	ba 00 00 00 00       	mov    $0x0,%edx
  4034b2:	be 01 00 00 00       	mov    $0x1,%esi
  4034b7:	bf 02 00 00 00       	mov    $0x2,%edi
  4034bc:	e8 bf df ff ff       	call   401480 <_init+0x480>
  4034c1:	85 c0                	test   %eax,%eax
  4034c3:	0f 88 93 00 00 00    	js     40355c <init_driver+0xfb>
  4034c9:	89 c3                	mov    %eax,%ebx
  4034cb:	48 8d 3d 85 12 00 00 	lea    0x1285(%rip),%rdi        # 404757 <_IO_stdin_used+0x757>
  4034d2:	e8 79 de ff ff       	call   401350 <_init+0x350>
  4034d7:	48 85 c0             	test   %rax,%rax
  4034da:	0f 84 c9 00 00 00    	je     4035a9 <init_driver+0x148>
  4034e0:	49 89 e4             	mov    %rsp,%r12
  4034e3:	66 0f ef c0          	pxor   %xmm0,%xmm0
  4034e7:	0f 29 04 24          	movaps %xmm0,(%rsp)
  4034eb:	66 c7 04 24 02 00    	movw   $0x2,(%rsp)
  4034f1:	48 63 50 14          	movslq 0x14(%rax),%rdx
  4034f5:	48 8b 40 18          	mov    0x18(%rax),%rax
  4034f9:	48 8b 30             	mov    (%rax),%rsi
  4034fc:	48 8d 7c 24 04       	lea    0x4(%rsp),%rdi
  403501:	b9 0c 00 00 00       	mov    $0xc,%ecx
  403506:	e8 55 de ff ff       	call   401360 <_init+0x360>
  40350b:	66 c7 44 24 02 3c 9a 	movw   $0x9a3c,0x2(%rsp)
  403512:	ba 10 00 00 00       	mov    $0x10,%edx
  403517:	4c 89 e6             	mov    %r12,%rsi
  40351a:	89 df                	mov    %ebx,%edi
  40351c:	e8 1f df ff ff       	call   401440 <_init+0x440>
  403521:	85 c0                	test   %eax,%eax
  403523:	0f 88 e5 00 00 00    	js     40360e <init_driver+0x1ad>
  403529:	89 df                	mov    %ebx,%edi
  40352b:	e8 e0 dd ff ff       	call   401310 <_init+0x310>
  403530:	66 c7 45 00 4f 4b    	movw   $0x4b4f,0x0(%rbp)
  403536:	c6 45 02 00          	movb   $0x0,0x2(%rbp)
  40353a:	b8 00 00 00 00       	mov    $0x0,%eax
  40353f:	48 8b 54 24 18       	mov    0x18(%rsp),%rdx
  403544:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
  40354b:	00 00 
  40354d:	0f 85 35 01 00 00    	jne    403688 <init_driver+0x227>
  403553:	48 83 c4 20          	add    $0x20,%rsp
  403557:	5b                   	pop    %rbx
  403558:	5d                   	pop    %rbp
  403559:	41 5c                	pop    %r12
  40355b:	c3                   	ret    
  40355c:	48 b8 45 72 72 6f 72 	movabs $0x43203a726f727245,%rax
  403563:	3a 20 43 
  403566:	48 ba 6c 69 65 6e 74 	movabs $0x6e7520746e65696c,%rdx
  40356d:	20 75 6e 
  403570:	48 89 45 00          	mov    %rax,0x0(%rbp)
  403574:	48 89 55 08          	mov    %rdx,0x8(%rbp)
  403578:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  40357f:	74 6f 20 
  403582:	48 ba 63 72 65 61 74 	movabs $0x7320657461657263,%rdx
  403589:	65 20 73 
  40358c:	48 89 45 10          	mov    %rax,0x10(%rbp)
  403590:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  403594:	48 b8 20 73 6f 63 6b 	movabs $0x74656b636f7320,%rax
  40359b:	65 74 00 
  40359e:	48 89 45 1e          	mov    %rax,0x1e(%rbp)
  4035a2:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  4035a7:	eb 96                	jmp    40353f <init_driver+0xde>
  4035a9:	48 b8 45 72 72 6f 72 	movabs $0x44203a726f727245,%rax
  4035b0:	3a 20 44 
  4035b3:	48 ba 4e 53 20 69 73 	movabs $0x6e7520736920534e,%rdx
  4035ba:	20 75 6e 
  4035bd:	48 89 45 00          	mov    %rax,0x0(%rbp)
  4035c1:	48 89 55 08          	mov    %rdx,0x8(%rbp)
  4035c5:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  4035cc:	74 6f 20 
  4035cf:	48 ba 72 65 73 6f 6c 	movabs $0x2065766c6f736572,%rdx
  4035d6:	76 65 20 
  4035d9:	48 89 45 10          	mov    %rax,0x10(%rbp)
  4035dd:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  4035e1:	48 b8 20 73 65 72 76 	movabs $0x2072657672657320,%rax
  4035e8:	65 72 20 
  4035eb:	48 ba 61 64 64 72 65 	movabs $0x73736572646461,%rdx
  4035f2:	73 73 00 
  4035f5:	48 89 45 1f          	mov    %rax,0x1f(%rbp)
  4035f9:	48 89 55 27          	mov    %rdx,0x27(%rbp)
  4035fd:	89 df                	mov    %ebx,%edi
  4035ff:	e8 0c dd ff ff       	call   401310 <_init+0x310>
  403604:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  403609:	e9 31 ff ff ff       	jmp    40353f <init_driver+0xde>
  40360e:	48 b8 63 68 61 6e 67 	movabs $0x656d65676e616863,%rax
  403615:	65 6d 65 
  403618:	48 ba 2e 79 6f 75 72 	movabs $0x68637372756f792e,%rdx
  40361f:	73 63 68 
  403622:	48 89 45 00          	mov    %rax,0x0(%rbp)
  403626:	48 89 55 08          	mov    %rdx,0x8(%rbp)
  40362a:	48 b8 6f 6f 6c 2e 65 	movabs $0x7564652e6c6f6f,%rax
  403631:	64 75 00 
  403634:	48 89 45 10          	mov    %rax,0x10(%rbp)
  403638:	48 b8 45 72 72 6f 72 	movabs $0x55203a726f727245,%rax
  40363f:	3a 20 55 
  403642:	48 ba 6e 61 62 6c 65 	movabs $0x6f7420656c62616e,%rdx
  403649:	20 74 6f 
  40364c:	48 89 45 00          	mov    %rax,0x0(%rbp)
  403650:	48 89 55 08          	mov    %rdx,0x8(%rbp)
  403654:	48 b8 20 63 6f 6e 6e 	movabs $0x7463656e6e6f6320,%rax
  40365b:	65 63 74 
  40365e:	48 ba 20 74 6f 20 73 	movabs $0x76726573206f7420,%rdx
  403665:	65 72 76 
  403668:	48 89 45 10          	mov    %rax,0x10(%rbp)
  40366c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  403670:	c7 45 1f 76 65 72 00 	movl   $0x726576,0x1f(%rbp)
  403677:	89 df                	mov    %ebx,%edi
  403679:	e8 92 dc ff ff       	call   401310 <_init+0x310>
  40367e:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  403683:	e9 b7 fe ff ff       	jmp    40353f <init_driver+0xde>
  403688:	e8 53 dc ff ff       	call   4012e0 <_init+0x2e0>

000000000040368d <driver_post>:
  40368d:	f3 0f 1e fa          	endbr64 
  403691:	53                   	push   %rbx
  403692:	4c 89 cb             	mov    %r9,%rbx
  403695:	45 85 c0             	test   %r8d,%r8d
  403698:	75 18                	jne    4036b2 <driver_post+0x25>
  40369a:	48 85 ff             	test   %rdi,%rdi
  40369d:	74 05                	je     4036a4 <driver_post+0x17>
  40369f:	80 3f 00             	cmpb   $0x0,(%rdi)
  4036a2:	75 37                	jne    4036db <driver_post+0x4e>
  4036a4:	66 c7 03 4f 4b       	movw   $0x4b4f,(%rbx)
  4036a9:	c6 43 02 00          	movb   $0x0,0x2(%rbx)
  4036ad:	44 89 c0             	mov    %r8d,%eax
  4036b0:	5b                   	pop    %rbx
  4036b1:	c3                   	ret    
  4036b2:	48 89 ca             	mov    %rcx,%rdx
  4036b5:	48 8d 35 b3 10 00 00 	lea    0x10b3(%rip),%rsi        # 40476f <_IO_stdin_used+0x76f>
  4036bc:	bf 02 00 00 00       	mov    $0x2,%edi
  4036c1:	b8 00 00 00 00       	mov    $0x0,%eax
  4036c6:	e8 05 dd ff ff       	call   4013d0 <_init+0x3d0>
  4036cb:	66 c7 03 4f 4b       	movw   $0x4b4f,(%rbx)
  4036d0:	c6 43 02 00          	movb   $0x0,0x2(%rbx)
  4036d4:	b8 00 00 00 00       	mov    $0x0,%eax
  4036d9:	eb d5                	jmp    4036b0 <driver_post+0x23>
  4036db:	48 83 ec 08          	sub    $0x8,%rsp
  4036df:	41 51                	push   %r9
  4036e1:	49 89 c9             	mov    %rcx,%r9
  4036e4:	49 89 d0             	mov    %rdx,%r8
  4036e7:	48 89 f9             	mov    %rdi,%rcx
  4036ea:	48 89 f2             	mov    %rsi,%rdx
  4036ed:	be 9a 3c 00 00       	mov    $0x3c9a,%esi
  4036f2:	48 8d 3d 5e 10 00 00 	lea    0x105e(%rip),%rdi        # 404757 <_IO_stdin_used+0x757>
  4036f9:	e8 07 f6 ff ff       	call   402d05 <submitr>
  4036fe:	48 83 c4 10          	add    $0x10,%rsp
  403702:	eb ac                	jmp    4036b0 <driver_post+0x23>

0000000000403704 <check>:
  403704:	f3 0f 1e fa          	endbr64 
  403708:	89 f8                	mov    %edi,%eax
  40370a:	c1 e8 1c             	shr    $0x1c,%eax
  40370d:	74 1d                	je     40372c <check+0x28>
  40370f:	b9 00 00 00 00       	mov    $0x0,%ecx
  403714:	83 f9 1f             	cmp    $0x1f,%ecx
  403717:	7f 0d                	jg     403726 <check+0x22>
  403719:	89 f8                	mov    %edi,%eax
  40371b:	d3 e8                	shr    %cl,%eax
  40371d:	3c 0a                	cmp    $0xa,%al
  40371f:	74 11                	je     403732 <check+0x2e>
  403721:	83 c1 08             	add    $0x8,%ecx
  403724:	eb ee                	jmp    403714 <check+0x10>
  403726:	b8 01 00 00 00       	mov    $0x1,%eax
  40372b:	c3                   	ret    
  40372c:	b8 00 00 00 00       	mov    $0x0,%eax
  403731:	c3                   	ret    
  403732:	b8 00 00 00 00       	mov    $0x0,%eax
  403737:	c3                   	ret    

0000000000403738 <gencookie>:
  403738:	f3 0f 1e fa          	endbr64 
  40373c:	53                   	push   %rbx
  40373d:	83 c7 01             	add    $0x1,%edi
  403740:	e8 3b db ff ff       	call   401280 <_init+0x280>
  403745:	e8 56 dc ff ff       	call   4013a0 <_init+0x3a0>
  40374a:	89 c3                	mov    %eax,%ebx
  40374c:	89 c7                	mov    %eax,%edi
  40374e:	e8 b1 ff ff ff       	call   403704 <check>
  403753:	85 c0                	test   %eax,%eax
  403755:	74 ee                	je     403745 <gencookie+0xd>
  403757:	89 d8                	mov    %ebx,%eax
  403759:	5b                   	pop    %rbx
  40375a:	c3                   	ret    

Disassembly of section .fini:

000000000040375c <_fini>:
  40375c:	f3 0f 1e fa          	endbr64 
  403760:	48 83 ec 08          	sub    $0x8,%rsp
  403764:	48 83 c4 08          	add    $0x8,%rsp
  403768:	c3                   	ret    