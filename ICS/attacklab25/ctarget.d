
ctarget：     文件格式 elf64-x86-64


Disassembly of section .init:

0000000000401000 <_init>:
  401000:	f3 0f 1e fa          	endbr64 
  401004:	48 83 ec 08          	sub    $0x8,%rsp
  401008:	48 8b 05 d1 4f 00 00 	mov    0x4fd1(%rip),%rax        # 405fe0 <__gmon_start__@Base>
  40100f:	48 85 c0             	test   %rax,%rax
  401012:	74 02                	je     401016 <_init+0x16>
  401014:	ff d0                	callq  *%rax
  401016:	48 83 c4 08          	add    $0x8,%rsp
  40101a:	c3                   	retq   

Disassembly of section .plt:

0000000000401020 <.plt>:
  401020:	ff 35 ca 4f 00 00    	pushq  0x4fca(%rip)        # 405ff0 <_GLOBAL_OFFSET_TABLE_+0x8>
  401026:	ff 25 cc 4f 00 00    	jmpq   *0x4fcc(%rip)        # 405ff8 <_GLOBAL_OFFSET_TABLE_+0x10>
  40102c:	0f 1f 40 00          	nopl   0x0(%rax)
  401030:	f3 0f 1e fa          	endbr64 
  401034:	68 00 00 00 00       	pushq  $0x0
  401039:	e9 e2 ff ff ff       	jmpq   401020 <_init+0x20>
  40103e:	66 90                	xchg   %ax,%ax
  401040:	f3 0f 1e fa          	endbr64 
  401044:	68 01 00 00 00       	pushq  $0x1
  401049:	e9 d2 ff ff ff       	jmpq   401020 <_init+0x20>
  40104e:	66 90                	xchg   %ax,%ax
  401050:	f3 0f 1e fa          	endbr64 
  401054:	68 02 00 00 00       	pushq  $0x2
  401059:	e9 c2 ff ff ff       	jmpq   401020 <_init+0x20>
  40105e:	66 90                	xchg   %ax,%ax
  401060:	f3 0f 1e fa          	endbr64 
  401064:	68 03 00 00 00       	pushq  $0x3
  401069:	e9 b2 ff ff ff       	jmpq   401020 <_init+0x20>
  40106e:	66 90                	xchg   %ax,%ax
  401070:	f3 0f 1e fa          	endbr64 
  401074:	68 04 00 00 00       	pushq  $0x4
  401079:	e9 a2 ff ff ff       	jmpq   401020 <_init+0x20>
  40107e:	66 90                	xchg   %ax,%ax
  401080:	f3 0f 1e fa          	endbr64 
  401084:	68 05 00 00 00       	pushq  $0x5
  401089:	e9 92 ff ff ff       	jmpq   401020 <_init+0x20>
  40108e:	66 90                	xchg   %ax,%ax
  401090:	f3 0f 1e fa          	endbr64 
  401094:	68 06 00 00 00       	pushq  $0x6
  401099:	e9 82 ff ff ff       	jmpq   401020 <_init+0x20>
  40109e:	66 90                	xchg   %ax,%ax
  4010a0:	f3 0f 1e fa          	endbr64 
  4010a4:	68 07 00 00 00       	pushq  $0x7
  4010a9:	e9 72 ff ff ff       	jmpq   401020 <_init+0x20>
  4010ae:	66 90                	xchg   %ax,%ax
  4010b0:	f3 0f 1e fa          	endbr64 
  4010b4:	68 08 00 00 00       	pushq  $0x8
  4010b9:	e9 62 ff ff ff       	jmpq   401020 <_init+0x20>
  4010be:	66 90                	xchg   %ax,%ax
  4010c0:	f3 0f 1e fa          	endbr64 
  4010c4:	68 09 00 00 00       	pushq  $0x9
  4010c9:	e9 52 ff ff ff       	jmpq   401020 <_init+0x20>
  4010ce:	66 90                	xchg   %ax,%ax
  4010d0:	f3 0f 1e fa          	endbr64 
  4010d4:	68 0a 00 00 00       	pushq  $0xa
  4010d9:	e9 42 ff ff ff       	jmpq   401020 <_init+0x20>
  4010de:	66 90                	xchg   %ax,%ax
  4010e0:	f3 0f 1e fa          	endbr64 
  4010e4:	68 0b 00 00 00       	pushq  $0xb
  4010e9:	e9 32 ff ff ff       	jmpq   401020 <_init+0x20>
  4010ee:	66 90                	xchg   %ax,%ax
  4010f0:	f3 0f 1e fa          	endbr64 
  4010f4:	68 0c 00 00 00       	pushq  $0xc
  4010f9:	e9 22 ff ff ff       	jmpq   401020 <_init+0x20>
  4010fe:	66 90                	xchg   %ax,%ax
  401100:	f3 0f 1e fa          	endbr64 
  401104:	68 0d 00 00 00       	pushq  $0xd
  401109:	e9 12 ff ff ff       	jmpq   401020 <_init+0x20>
  40110e:	66 90                	xchg   %ax,%ax
  401110:	f3 0f 1e fa          	endbr64 
  401114:	68 0e 00 00 00       	pushq  $0xe
  401119:	e9 02 ff ff ff       	jmpq   401020 <_init+0x20>
  40111e:	66 90                	xchg   %ax,%ax
  401120:	f3 0f 1e fa          	endbr64 
  401124:	68 0f 00 00 00       	pushq  $0xf
  401129:	e9 f2 fe ff ff       	jmpq   401020 <_init+0x20>
  40112e:	66 90                	xchg   %ax,%ax
  401130:	f3 0f 1e fa          	endbr64 
  401134:	68 10 00 00 00       	pushq  $0x10
  401139:	e9 e2 fe ff ff       	jmpq   401020 <_init+0x20>
  40113e:	66 90                	xchg   %ax,%ax
  401140:	f3 0f 1e fa          	endbr64 
  401144:	68 11 00 00 00       	pushq  $0x11
  401149:	e9 d2 fe ff ff       	jmpq   401020 <_init+0x20>
  40114e:	66 90                	xchg   %ax,%ax
  401150:	f3 0f 1e fa          	endbr64 
  401154:	68 12 00 00 00       	pushq  $0x12
  401159:	e9 c2 fe ff ff       	jmpq   401020 <_init+0x20>
  40115e:	66 90                	xchg   %ax,%ax
  401160:	f3 0f 1e fa          	endbr64 
  401164:	68 13 00 00 00       	pushq  $0x13
  401169:	e9 b2 fe ff ff       	jmpq   401020 <_init+0x20>
  40116e:	66 90                	xchg   %ax,%ax
  401170:	f3 0f 1e fa          	endbr64 
  401174:	68 14 00 00 00       	pushq  $0x14
  401179:	e9 a2 fe ff ff       	jmpq   401020 <_init+0x20>
  40117e:	66 90                	xchg   %ax,%ax
  401180:	f3 0f 1e fa          	endbr64 
  401184:	68 15 00 00 00       	pushq  $0x15
  401189:	e9 92 fe ff ff       	jmpq   401020 <_init+0x20>
  40118e:	66 90                	xchg   %ax,%ax
  401190:	f3 0f 1e fa          	endbr64 
  401194:	68 16 00 00 00       	pushq  $0x16
  401199:	e9 82 fe ff ff       	jmpq   401020 <_init+0x20>
  40119e:	66 90                	xchg   %ax,%ax
  4011a0:	f3 0f 1e fa          	endbr64 
  4011a4:	68 17 00 00 00       	pushq  $0x17
  4011a9:	e9 72 fe ff ff       	jmpq   401020 <_init+0x20>
  4011ae:	66 90                	xchg   %ax,%ax
  4011b0:	f3 0f 1e fa          	endbr64 
  4011b4:	68 18 00 00 00       	pushq  $0x18
  4011b9:	e9 62 fe ff ff       	jmpq   401020 <_init+0x20>
  4011be:	66 90                	xchg   %ax,%ax
  4011c0:	f3 0f 1e fa          	endbr64 
  4011c4:	68 19 00 00 00       	pushq  $0x19
  4011c9:	e9 52 fe ff ff       	jmpq   401020 <_init+0x20>
  4011ce:	66 90                	xchg   %ax,%ax
  4011d0:	f3 0f 1e fa          	endbr64 
  4011d4:	68 1a 00 00 00       	pushq  $0x1a
  4011d9:	e9 42 fe ff ff       	jmpq   401020 <_init+0x20>
  4011de:	66 90                	xchg   %ax,%ax
  4011e0:	f3 0f 1e fa          	endbr64 
  4011e4:	68 1b 00 00 00       	pushq  $0x1b
  4011e9:	e9 32 fe ff ff       	jmpq   401020 <_init+0x20>
  4011ee:	66 90                	xchg   %ax,%ax
  4011f0:	f3 0f 1e fa          	endbr64 
  4011f4:	68 1c 00 00 00       	pushq  $0x1c
  4011f9:	e9 22 fe ff ff       	jmpq   401020 <_init+0x20>
  4011fe:	66 90                	xchg   %ax,%ax
  401200:	f3 0f 1e fa          	endbr64 
  401204:	68 1d 00 00 00       	pushq  $0x1d
  401209:	e9 12 fe ff ff       	jmpq   401020 <_init+0x20>
  40120e:	66 90                	xchg   %ax,%ax
  401210:	f3 0f 1e fa          	endbr64 
  401214:	68 1e 00 00 00       	pushq  $0x1e
  401219:	e9 02 fe ff ff       	jmpq   401020 <_init+0x20>
  40121e:	66 90                	xchg   %ax,%ax
  401220:	f3 0f 1e fa          	endbr64 
  401224:	68 1f 00 00 00       	pushq  $0x1f
  401229:	e9 f2 fd ff ff       	jmpq   401020 <_init+0x20>
  40122e:	66 90                	xchg   %ax,%ax
  401230:	f3 0f 1e fa          	endbr64 
  401234:	68 20 00 00 00       	pushq  $0x20
  401239:	e9 e2 fd ff ff       	jmpq   401020 <_init+0x20>
  40123e:	66 90                	xchg   %ax,%ax
  401240:	f3 0f 1e fa          	endbr64 
  401244:	68 21 00 00 00       	pushq  $0x21
  401249:	e9 d2 fd ff ff       	jmpq   401020 <_init+0x20>
  40124e:	66 90                	xchg   %ax,%ax
  401250:	f3 0f 1e fa          	endbr64 
  401254:	68 22 00 00 00       	pushq  $0x22
  401259:	e9 c2 fd ff ff       	jmpq   401020 <_init+0x20>
  40125e:	66 90                	xchg   %ax,%ax

Disassembly of section .plt.sec:

0000000000401260 <.plt.sec>:
  401260:	f3 0f 1e fa          	endbr64 
  401264:	ff 25 96 4d 00 00    	jmpq   *0x4d96(%rip)        # 406000 <strcasecmp@GLIBC_2.2.5>
  40126a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401270:	f3 0f 1e fa          	endbr64 
  401274:	ff 25 8e 4d 00 00    	jmpq   *0x4d8e(%rip)        # 406008 <__errno_location@GLIBC_2.2.5>
  40127a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401280:	f3 0f 1e fa          	endbr64 
  401284:	ff 25 86 4d 00 00    	jmpq   *0x4d86(%rip)        # 406010 <srandom@GLIBC_2.2.5>
  40128a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401290:	f3 0f 1e fa          	endbr64 
  401294:	ff 25 7e 4d 00 00    	jmpq   *0x4d7e(%rip)        # 406018 <strncmp@GLIBC_2.2.5>
  40129a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4012a0:	f3 0f 1e fa          	endbr64 
  4012a4:	ff 25 76 4d 00 00    	jmpq   *0x4d76(%rip)        # 406020 <strcpy@GLIBC_2.2.5>
  4012aa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4012b0:	f3 0f 1e fa          	endbr64 
  4012b4:	ff 25 6e 4d 00 00    	jmpq   *0x4d6e(%rip)        # 406028 <puts@GLIBC_2.2.5>
  4012ba:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4012c0:	f3 0f 1e fa          	endbr64 
  4012c4:	ff 25 66 4d 00 00    	jmpq   *0x4d66(%rip)        # 406030 <write@GLIBC_2.2.5>
  4012ca:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4012d0:	f3 0f 1e fa          	endbr64 
  4012d4:	ff 25 5e 4d 00 00    	jmpq   *0x4d5e(%rip)        # 406038 <strlen@GLIBC_2.2.5>
  4012da:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4012e0:	f3 0f 1e fa          	endbr64 
  4012e4:	ff 25 56 4d 00 00    	jmpq   *0x4d56(%rip)        # 406040 <__stack_chk_fail@GLIBC_2.4>
  4012ea:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4012f0:	f3 0f 1e fa          	endbr64 
  4012f4:	ff 25 4e 4d 00 00    	jmpq   *0x4d4e(%rip)        # 406048 <mmap@GLIBC_2.2.5>
  4012fa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401300:	f3 0f 1e fa          	endbr64 
  401304:	ff 25 46 4d 00 00    	jmpq   *0x4d46(%rip)        # 406050 <alarm@GLIBC_2.2.5>
  40130a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401310:	f3 0f 1e fa          	endbr64 
  401314:	ff 25 3e 4d 00 00    	jmpq   *0x4d3e(%rip)        # 406058 <close@GLIBC_2.2.5>
  40131a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401320:	f3 0f 1e fa          	endbr64 
  401324:	ff 25 36 4d 00 00    	jmpq   *0x4d36(%rip)        # 406060 <read@GLIBC_2.2.5>
  40132a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401330:	f3 0f 1e fa          	endbr64 
  401334:	ff 25 2e 4d 00 00    	jmpq   *0x4d2e(%rip)        # 406068 <strcmp@GLIBC_2.2.5>
  40133a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401340:	f3 0f 1e fa          	endbr64 
  401344:	ff 25 26 4d 00 00    	jmpq   *0x4d26(%rip)        # 406070 <signal@GLIBC_2.2.5>
  40134a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401350:	f3 0f 1e fa          	endbr64 
  401354:	ff 25 1e 4d 00 00    	jmpq   *0x4d1e(%rip)        # 406078 <gethostbyname@GLIBC_2.2.5>
  40135a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401360:	f3 0f 1e fa          	endbr64 
  401364:	ff 25 16 4d 00 00    	jmpq   *0x4d16(%rip)        # 406080 <__memmove_chk@GLIBC_2.3.4>
  40136a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401370:	f3 0f 1e fa          	endbr64 
  401374:	ff 25 0e 4d 00 00    	jmpq   *0x4d0e(%rip)        # 406088 <strtol@GLIBC_2.2.5>
  40137a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401380:	f3 0f 1e fa          	endbr64 
  401384:	ff 25 06 4d 00 00    	jmpq   *0x4d06(%rip)        # 406090 <memcpy@GLIBC_2.14>
  40138a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401390:	f3 0f 1e fa          	endbr64 
  401394:	ff 25 fe 4c 00 00    	jmpq   *0x4cfe(%rip)        # 406098 <time@GLIBC_2.2.5>
  40139a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4013a0:	f3 0f 1e fa          	endbr64 
  4013a4:	ff 25 f6 4c 00 00    	jmpq   *0x4cf6(%rip)        # 4060a0 <random@GLIBC_2.2.5>
  4013aa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4013b0:	f3 0f 1e fa          	endbr64 
  4013b4:	ff 25 ee 4c 00 00    	jmpq   *0x4cee(%rip)        # 4060a8 <__isoc99_sscanf@GLIBC_2.7>
  4013ba:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4013c0:	f3 0f 1e fa          	endbr64 
  4013c4:	ff 25 e6 4c 00 00    	jmpq   *0x4ce6(%rip)        # 4060b0 <munmap@GLIBC_2.2.5>
  4013ca:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4013d0:	f3 0f 1e fa          	endbr64 
  4013d4:	ff 25 de 4c 00 00    	jmpq   *0x4cde(%rip)        # 4060b8 <__printf_chk@GLIBC_2.3.4>
  4013da:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4013e0:	f3 0f 1e fa          	endbr64 
  4013e4:	ff 25 d6 4c 00 00    	jmpq   *0x4cd6(%rip)        # 4060c0 <fopen@GLIBC_2.2.5>
  4013ea:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4013f0:	f3 0f 1e fa          	endbr64 
  4013f4:	ff 25 ce 4c 00 00    	jmpq   *0x4cce(%rip)        # 4060c8 <getopt@GLIBC_2.2.5>
  4013fa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401400:	f3 0f 1e fa          	endbr64 
  401404:	ff 25 c6 4c 00 00    	jmpq   *0x4cc6(%rip)        # 4060d0 <strtoul@GLIBC_2.2.5>
  40140a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401410:	f3 0f 1e fa          	endbr64 
  401414:	ff 25 be 4c 00 00    	jmpq   *0x4cbe(%rip)        # 4060d8 <gethostname@GLIBC_2.2.5>
  40141a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401420:	f3 0f 1e fa          	endbr64 
  401424:	ff 25 b6 4c 00 00    	jmpq   *0x4cb6(%rip)        # 4060e0 <__memset_chk@GLIBC_2.3.4>
  40142a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401430:	f3 0f 1e fa          	endbr64 
  401434:	ff 25 ae 4c 00 00    	jmpq   *0x4cae(%rip)        # 4060e8 <exit@GLIBC_2.2.5>
  40143a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401440:	f3 0f 1e fa          	endbr64 
  401444:	ff 25 a6 4c 00 00    	jmpq   *0x4ca6(%rip)        # 4060f0 <connect@GLIBC_2.2.5>
  40144a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401450:	f3 0f 1e fa          	endbr64 
  401454:	ff 25 9e 4c 00 00    	jmpq   *0x4c9e(%rip)        # 4060f8 <__fprintf_chk@GLIBC_2.3.4>
  40145a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401460:	f3 0f 1e fa          	endbr64 
  401464:	ff 25 96 4c 00 00    	jmpq   *0x4c96(%rip)        # 406100 <getc@GLIBC_2.2.5>
  40146a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401470:	f3 0f 1e fa          	endbr64 
  401474:	ff 25 8e 4c 00 00    	jmpq   *0x4c8e(%rip)        # 406108 <__sprintf_chk@GLIBC_2.3.4>
  40147a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401480:	f3 0f 1e fa          	endbr64 
  401484:	ff 25 86 4c 00 00    	jmpq   *0x4c86(%rip)        # 406110 <socket@GLIBC_2.2.5>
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
  4014af:	ff 15 23 4b 00 00    	callq  *0x4b23(%rip)        # 405fd8 <__libc_start_main@GLIBC_2.34>
  4014b5:	f4                   	hlt    
  4014b6:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  4014bd:	00 00 00 

00000000004014c0 <_dl_relocate_static_pie>:
  4014c0:	f3 0f 1e fa          	endbr64 
  4014c4:	c3                   	retq   
  4014c5:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  4014cc:	00 00 00 
  4014cf:	90                   	nop

00000000004014d0 <deregister_tm_clones>:
  4014d0:	b8 98 64 40 00       	mov    $0x406498,%eax
  4014d5:	48 3d 98 64 40 00    	cmp    $0x406498,%rax
  4014db:	74 13                	je     4014f0 <deregister_tm_clones+0x20>
  4014dd:	b8 00 00 00 00       	mov    $0x0,%eax
  4014e2:	48 85 c0             	test   %rax,%rax
  4014e5:	74 09                	je     4014f0 <deregister_tm_clones+0x20>
  4014e7:	bf 98 64 40 00       	mov    $0x406498,%edi
  4014ec:	ff e0                	jmpq   *%rax
  4014ee:	66 90                	xchg   %ax,%ax
  4014f0:	c3                   	retq   
  4014f1:	66 66 2e 0f 1f 84 00 	data16 nopw %cs:0x0(%rax,%rax,1)
  4014f8:	00 00 00 00 
  4014fc:	0f 1f 40 00          	nopl   0x0(%rax)

0000000000401500 <register_tm_clones>:
  401500:	be 98 64 40 00       	mov    $0x406498,%esi
  401505:	48 81 ee 98 64 40 00 	sub    $0x406498,%rsi
  40150c:	48 89 f0             	mov    %rsi,%rax
  40150f:	48 c1 ee 3f          	shr    $0x3f,%rsi
  401513:	48 c1 f8 03          	sar    $0x3,%rax
  401517:	48 01 c6             	add    %rax,%rsi
  40151a:	48 d1 fe             	sar    %rsi
  40151d:	74 11                	je     401530 <register_tm_clones+0x30>
  40151f:	b8 00 00 00 00       	mov    $0x0,%eax
  401524:	48 85 c0             	test   %rax,%rax
  401527:	74 07                	je     401530 <register_tm_clones+0x30>
  401529:	bf 98 64 40 00       	mov    $0x406498,%edi
  40152e:	ff e0                	jmpq   *%rax
  401530:	c3                   	retq   
  401531:	66 66 2e 0f 1f 84 00 	data16 nopw %cs:0x0(%rax,%rax,1)
  401538:	00 00 00 00 
  40153c:	0f 1f 40 00          	nopl   0x0(%rax)

0000000000401540 <__do_global_dtors_aux>:
  401540:	f3 0f 1e fa          	endbr64 
  401544:	80 3d 9d 4f 00 00 00 	cmpb   $0x0,0x4f9d(%rip)        # 4064e8 <completed.0>
  40154b:	75 13                	jne    401560 <__do_global_dtors_aux+0x20>
  40154d:	55                   	push   %rbp
  40154e:	48 89 e5             	mov    %rsp,%rbp
  401551:	e8 7a ff ff ff       	callq  4014d0 <deregister_tm_clones>
  401556:	c6 05 8b 4f 00 00 01 	movb   $0x1,0x4f8b(%rip)        # 4064e8 <completed.0>
  40155d:	5d                   	pop    %rbp
  40155e:	c3                   	retq   
  40155f:	90                   	nop
  401560:	c3                   	retq   
  401561:	66 66 2e 0f 1f 84 00 	data16 nopw %cs:0x0(%rax,%rax,1)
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
  40157f:	83 3d ae 4f 00 00 00 	cmpl   $0x0,0x4fae(%rip)        # 406534 <is_checker>
  401586:	74 50                	je     4015d8 <usage+0x62>
  401588:	48 8d 35 79 2a 00 00 	lea    0x2a79(%rip),%rsi        # 404008 <_IO_stdin_used+0x8>
  40158f:	bf 02 00 00 00       	mov    $0x2,%edi
  401594:	b8 00 00 00 00       	mov    $0x0,%eax
  401599:	e8 32 fe ff ff       	callq  4013d0 <_init+0x3d0>
  40159e:	48 8d 3d 9b 2a 00 00 	lea    0x2a9b(%rip),%rdi        # 404040 <_IO_stdin_used+0x40>
  4015a5:	e8 06 fd ff ff       	callq  4012b0 <_init+0x2b0>
  4015aa:	48 8d 3d 2c 2f 00 00 	lea    0x2f2c(%rip),%rdi        # 4044dd <_IO_stdin_used+0x4dd>
  4015b1:	e8 fa fc ff ff       	callq  4012b0 <_init+0x2b0>
  4015b6:	48 8d 3d ab 2a 00 00 	lea    0x2aab(%rip),%rdi        # 404068 <_IO_stdin_used+0x68>
  4015bd:	e8 ee fc ff ff       	callq  4012b0 <_init+0x2b0>
  4015c2:	48 8d 3d 2e 2f 00 00 	lea    0x2f2e(%rip),%rdi        # 4044f7 <_IO_stdin_used+0x4f7>
  4015c9:	e8 e2 fc ff ff       	callq  4012b0 <_init+0x2b0>
  4015ce:	bf 00 00 00 00       	mov    $0x0,%edi
  4015d3:	e8 58 fe ff ff       	callq  401430 <_init+0x430>
  4015d8:	48 8d 35 34 2f 00 00 	lea    0x2f34(%rip),%rsi        # 404513 <_IO_stdin_used+0x513>
  4015df:	bf 02 00 00 00       	mov    $0x2,%edi
  4015e4:	b8 00 00 00 00       	mov    $0x0,%eax
  4015e9:	e8 e2 fd ff ff       	callq  4013d0 <_init+0x3d0>
  4015ee:	48 8d 3d 9b 2a 00 00 	lea    0x2a9b(%rip),%rdi        # 404090 <_IO_stdin_used+0x90>
  4015f5:	e8 b6 fc ff ff       	callq  4012b0 <_init+0x2b0>
  4015fa:	48 8d 3d b7 2a 00 00 	lea    0x2ab7(%rip),%rdi        # 4040b8 <_IO_stdin_used+0xb8>
  401601:	e8 aa fc ff ff       	callq  4012b0 <_init+0x2b0>
  401606:	48 8d 3d 24 2f 00 00 	lea    0x2f24(%rip),%rdi        # 404531 <_IO_stdin_used+0x531>
  40160d:	e8 9e fc ff ff       	callq  4012b0 <_init+0x2b0>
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
  40164a:	89 3d d4 4e 00 00    	mov    %edi,0x4ed4(%rip)        # 406524 <check_level>
  401650:	8b 3d da 4a 00 00    	mov    0x4ada(%rip),%edi        # 406130 <target_id>
  401656:	e8 0d 1f 00 00       	callq  403568 <gencookie>
  40165b:	89 c7                	mov    %eax,%edi
  40165d:	89 05 cd 4e 00 00    	mov    %eax,0x4ecd(%rip)        # 406530 <cookie>
  401663:	e8 00 1f 00 00       	callq  403568 <gencookie>
  401668:	89 05 be 4e 00 00    	mov    %eax,0x4ebe(%rip)        # 40652c <authkey>
  40166e:	8b 05 bc 4a 00 00    	mov    0x4abc(%rip),%eax        # 406130 <target_id>
  401674:	8d 78 01             	lea    0x1(%rax),%edi
  401677:	e8 04 fc ff ff       	callq  401280 <_init+0x280>
  40167c:	e8 1f fd ff ff       	callq  4013a0 <_init+0x3a0>
  401681:	89 c7                	mov    %eax,%edi
  401683:	e8 1e 03 00 00       	callq  4019a6 <scramble>
  401688:	89 c3                	mov    %eax,%ebx
  40168a:	85 ed                	test   %ebp,%ebp
  40168c:	75 54                	jne    4016e2 <initialize_target+0xce>
  40168e:	b8 00 00 00 00       	mov    $0x0,%eax
  401693:	01 d8                	add    %ebx,%eax
  401695:	0f b7 c0             	movzwl %ax,%eax
  401698:	8d 04 c5 00 01 00 00 	lea    0x100(,%rax,8),%eax
  40169f:	89 c0                	mov    %eax,%eax
  4016a1:	48 89 05 e8 4d 00 00 	mov    %rax,0x4de8(%rip)        # 406490 <buf_offset>
  4016a8:	c6 05 71 4e 00 00 63 	movb   $0x63,0x4e71(%rip)        # 406520 <target_prefix>
  4016af:	83 3d d2 4d 00 00 00 	cmpl   $0x0,0x4dd2(%rip)        # 406488 <notify>
  4016b6:	74 09                	je     4016c1 <initialize_target+0xad>
  4016b8:	83 3d 75 4e 00 00 00 	cmpl   $0x0,0x4e75(%rip)        # 406534 <is_checker>
  4016bf:	74 39                	je     4016fa <initialize_target+0xe6>
  4016c1:	48 8b 84 24 08 21 00 	mov    0x2108(%rsp),%rax
  4016c8:	00 
  4016c9:	64 48 2b 04 25 28 00 	sub    %fs:0x28,%rax
  4016d0:	00 00 
  4016d2:	0f 85 da 00 00 00    	jne    4017b2 <initialize_target+0x19e>
  4016d8:	48 81 c4 18 21 00 00 	add    $0x2118,%rsp
  4016df:	5b                   	pop    %rbx
  4016e0:	5d                   	pop    %rbp
  4016e1:	c3                   	retq   
  4016e2:	bf 00 00 00 00       	mov    $0x0,%edi
  4016e7:	e8 a4 fc ff ff       	callq  401390 <_init+0x390>
  4016ec:	89 c7                	mov    %eax,%edi
  4016ee:	e8 8d fb ff ff       	callq  401280 <_init+0x280>
  4016f3:	e8 a8 fc ff ff       	callq  4013a0 <_init+0x3a0>
  4016f8:	eb 99                	jmp    401693 <initialize_target+0x7f>
  4016fa:	48 89 e7             	mov    %rsp,%rdi
  4016fd:	be 00 01 00 00       	mov    $0x100,%esi
  401702:	e8 09 fd ff ff       	callq  401410 <_init+0x410>
  401707:	89 c5                	mov    %eax,%ebp
  401709:	85 c0                	test   %eax,%eax
  40170b:	75 26                	jne    401733 <initialize_target+0x11f>
  40170d:	89 c3                	mov    %eax,%ebx
  40170f:	48 63 c3             	movslq %ebx,%rax
  401712:	48 8d 15 47 4a 00 00 	lea    0x4a47(%rip),%rdx        # 406160 <host_table>
  401719:	48 8b 3c c2          	mov    (%rdx,%rax,8),%rdi
  40171d:	48 85 ff             	test   %rdi,%rdi
  401720:	74 2c                	je     40174e <initialize_target+0x13a>
  401722:	48 89 e6             	mov    %rsp,%rsi
  401725:	e8 36 fb ff ff       	callq  401260 <_init+0x260>
  40172a:	85 c0                	test   %eax,%eax
  40172c:	74 1b                	je     401749 <initialize_target+0x135>
  40172e:	83 c3 01             	add    $0x1,%ebx
  401731:	eb dc                	jmp    40170f <initialize_target+0xfb>
  401733:	48 8d 3d ae 29 00 00 	lea    0x29ae(%rip),%rdi        # 4040e8 <_IO_stdin_used+0xe8>
  40173a:	e8 71 fb ff ff       	callq  4012b0 <_init+0x2b0>
  40173f:	bf 08 00 00 00       	mov    $0x8,%edi
  401744:	e8 e7 fc ff ff       	callq  401430 <_init+0x430>
  401749:	bd 01 00 00 00       	mov    $0x1,%ebp
  40174e:	85 ed                	test   %ebp,%ebp
  401750:	74 3d                	je     40178f <initialize_target+0x17b>
  401752:	48 8d bc 24 00 01 00 	lea    0x100(%rsp),%rdi
  401759:	00 
  40175a:	e8 32 1b 00 00       	callq  403291 <init_driver>
  40175f:	85 c0                	test   %eax,%eax
  401761:	0f 89 5a ff ff ff    	jns    4016c1 <initialize_target+0xad>
  401767:	48 8d 94 24 00 01 00 	lea    0x100(%rsp),%rdx
  40176e:	00 
  40176f:	48 8d 35 ea 29 00 00 	lea    0x29ea(%rip),%rsi        # 404160 <_IO_stdin_used+0x160>
  401776:	bf 02 00 00 00       	mov    $0x2,%edi
  40177b:	b8 00 00 00 00       	mov    $0x0,%eax
  401780:	e8 4b fc ff ff       	callq  4013d0 <_init+0x3d0>
  401785:	bf 08 00 00 00       	mov    $0x8,%edi
  40178a:	e8 a1 fc ff ff       	callq  401430 <_init+0x430>
  40178f:	48 89 e2             	mov    %rsp,%rdx
  401792:	48 8d 35 87 29 00 00 	lea    0x2987(%rip),%rsi        # 404120 <_IO_stdin_used+0x120>
  401799:	bf 02 00 00 00       	mov    $0x2,%edi
  40179e:	b8 00 00 00 00       	mov    $0x0,%eax
  4017a3:	e8 28 fc ff ff       	callq  4013d0 <_init+0x3d0>
  4017a8:	bf 08 00 00 00       	mov    $0x8,%edi
  4017ad:	e8 7e fc ff ff       	callq  401430 <_init+0x430>
  4017b2:	e8 29 fb ff ff       	callq  4012e0 <_init+0x2e0>

00000000004017b7 <main>:
  4017b7:	f3 0f 1e fa          	endbr64 
  4017bb:	41 56                	push   %r14
  4017bd:	41 55                	push   %r13
  4017bf:	41 54                	push   %r12
  4017c1:	55                   	push   %rbp
  4017c2:	53                   	push   %rbx
  4017c3:	89 fd                	mov    %edi,%ebp
  4017c5:	48 89 f3             	mov    %rsi,%rbx
  4017c8:	48 c7 c6 9c 25 40 00 	mov    $0x40259c,%rsi
  4017cf:	bf 0b 00 00 00       	mov    $0xb,%edi
  4017d4:	e8 67 fb ff ff       	callq  401340 <_init+0x340>
  4017d9:	48 c7 c6 42 25 40 00 	mov    $0x402542,%rsi
  4017e0:	bf 07 00 00 00       	mov    $0x7,%edi
  4017e5:	e8 56 fb ff ff       	callq  401340 <_init+0x340>
  4017ea:	48 c7 c6 f6 25 40 00 	mov    $0x4025f6,%rsi
  4017f1:	bf 04 00 00 00       	mov    $0x4,%edi
  4017f6:	e8 45 fb ff ff       	callq  401340 <_init+0x340>
  4017fb:	83 3d 32 4d 00 00 00 	cmpl   $0x0,0x4d32(%rip)        # 406534 <is_checker>
  401802:	75 26                	jne    40182a <main+0x73>
  401804:	4c 8d 25 3f 2d 00 00 	lea    0x2d3f(%rip),%r12        # 40454a <_IO_stdin_used+0x54a>
  40180b:	48 8b 05 8e 4c 00 00 	mov    0x4c8e(%rip),%rax        # 4064a0 <stdin@@GLIBC_2.2.5>
  401812:	48 89 05 ff 4c 00 00 	mov    %rax,0x4cff(%rip)        # 406518 <infile>
  401819:	41 bd 00 00 00 00    	mov    $0x0,%r13d
  40181f:	41 be 00 00 00 00    	mov    $0x0,%r14d
  401825:	e9 8d 00 00 00       	jmpq   4018b7 <main+0x100>
  40182a:	48 c7 c6 50 26 40 00 	mov    $0x402650,%rsi
  401831:	bf 0e 00 00 00       	mov    $0xe,%edi
  401836:	e8 05 fb ff ff       	callq  401340 <_init+0x340>
  40183b:	bf 05 00 00 00       	mov    $0x5,%edi
  401840:	e8 bb fa ff ff       	callq  401300 <_init+0x300>
  401845:	4c 8d 25 03 2d 00 00 	lea    0x2d03(%rip),%r12        # 40454f <_IO_stdin_used+0x54f>
  40184c:	eb bd                	jmp    40180b <main+0x54>
  40184e:	48 8b 3b             	mov    (%rbx),%rdi
  401851:	e8 20 fd ff ff       	callq  401576 <usage>
  401856:	48 8d 35 69 2e 00 00 	lea    0x2e69(%rip),%rsi        # 4046c6 <_IO_stdin_used+0x6c6>
  40185d:	48 8b 3d 5c 4c 00 00 	mov    0x4c5c(%rip),%rdi        # 4064c0 <optarg@@GLIBC_2.2.5>
  401864:	e8 77 fb ff ff       	callq  4013e0 <_init+0x3e0>
  401869:	48 89 05 a8 4c 00 00 	mov    %rax,0x4ca8(%rip)        # 406518 <infile>
  401870:	48 85 c0             	test   %rax,%rax
  401873:	75 42                	jne    4018b7 <main+0x100>
  401875:	48 8b 0d 44 4c 00 00 	mov    0x4c44(%rip),%rcx        # 4064c0 <optarg@@GLIBC_2.2.5>
  40187c:	48 8d 15 d4 2c 00 00 	lea    0x2cd4(%rip),%rdx        # 404557 <_IO_stdin_used+0x557>
  401883:	be 02 00 00 00       	mov    $0x2,%esi
  401888:	48 8b 3d 51 4c 00 00 	mov    0x4c51(%rip),%rdi        # 4064e0 <stderr@@GLIBC_2.2.5>
  40188f:	e8 bc fb ff ff       	callq  401450 <_init+0x450>
  401894:	b8 01 00 00 00       	mov    $0x1,%eax
  401899:	e9 da 00 00 00       	jmpq   401978 <main+0x1c1>
  40189e:	ba 10 00 00 00       	mov    $0x10,%edx
  4018a3:	be 00 00 00 00       	mov    $0x0,%esi
  4018a8:	48 8b 3d 11 4c 00 00 	mov    0x4c11(%rip),%rdi        # 4064c0 <optarg@@GLIBC_2.2.5>
  4018af:	e8 4c fb ff ff       	callq  401400 <_init+0x400>
  4018b4:	41 89 c6             	mov    %eax,%r14d
  4018b7:	4c 89 e2             	mov    %r12,%rdx
  4018ba:	48 89 de             	mov    %rbx,%rsi
  4018bd:	89 ef                	mov    %ebp,%edi
  4018bf:	e8 2c fb ff ff       	callq  4013f0 <_init+0x3f0>
  4018c4:	3c ff                	cmp    $0xff,%al
  4018c6:	74 64                	je     40192c <main+0x175>
  4018c8:	8d 50 9f             	lea    -0x61(%rax),%edx
  4018cb:	80 fa 10             	cmp    $0x10,%dl
  4018ce:	77 3b                	ja     40190b <main+0x154>
  4018d0:	0f b6 d2             	movzbl %dl,%edx
  4018d3:	48 8d 0d ae 2e 00 00 	lea    0x2eae(%rip),%rcx        # 404788 <_IO_stdin_used+0x788>
  4018da:	48 63 14 91          	movslq (%rcx,%rdx,4),%rdx
  4018de:	48 01 ca             	add    %rcx,%rdx
  4018e1:	3e ff e2             	notrack jmpq *%rdx
  4018e4:	ba 0a 00 00 00       	mov    $0xa,%edx
  4018e9:	be 00 00 00 00       	mov    $0x0,%esi
  4018ee:	48 8b 3d cb 4b 00 00 	mov    0x4bcb(%rip),%rdi        # 4064c0 <optarg@@GLIBC_2.2.5>
  4018f5:	e8 76 fa ff ff       	callq  401370 <_init+0x370>
  4018fa:	41 89 c5             	mov    %eax,%r13d
  4018fd:	eb b8                	jmp    4018b7 <main+0x100>
  4018ff:	c7 05 7f 4b 00 00 00 	movl   $0x0,0x4b7f(%rip)        # 406488 <notify>
  401906:	00 00 00 
  401909:	eb ac                	jmp    4018b7 <main+0x100>
  40190b:	0f be d0             	movsbl %al,%edx
  40190e:	48 8d 35 5f 2c 00 00 	lea    0x2c5f(%rip),%rsi        # 404574 <_IO_stdin_used+0x574>
  401915:	bf 02 00 00 00       	mov    $0x2,%edi
  40191a:	b8 00 00 00 00       	mov    $0x0,%eax
  40191f:	e8 ac fa ff ff       	callq  4013d0 <_init+0x3d0>
  401924:	48 8b 3b             	mov    (%rbx),%rdi
  401927:	e8 4a fc ff ff       	callq  401576 <usage>
  40192c:	be 00 00 00 00       	mov    $0x0,%esi
  401931:	44 89 ef             	mov    %r13d,%edi
  401934:	e8 db fc ff ff       	callq  401614 <initialize_target>
  401939:	83 3d f4 4b 00 00 00 	cmpl   $0x0,0x4bf4(%rip)        # 406534 <is_checker>
  401940:	74 09                	je     40194b <main+0x194>
  401942:	44 39 35 e3 4b 00 00 	cmp    %r14d,0x4be3(%rip)        # 40652c <authkey>
  401949:	75 36                	jne    401981 <main+0x1ca>
  40194b:	8b 15 df 4b 00 00    	mov    0x4bdf(%rip),%edx        # 406530 <cookie>
  401951:	48 8d 35 2f 2c 00 00 	lea    0x2c2f(%rip),%rsi        # 404587 <_IO_stdin_used+0x587>
  401958:	bf 02 00 00 00       	mov    $0x2,%edi
  40195d:	b8 00 00 00 00       	mov    $0x0,%eax
  401962:	e8 69 fa ff ff       	callq  4013d0 <_init+0x3d0>
  401967:	48 8b 3d 22 4b 00 00 	mov    0x4b22(%rip),%rdi        # 406490 <buf_offset>
  40196e:	e8 2f 0e 00 00       	callq  4027a2 <stable_launch>
  401973:	b8 00 00 00 00       	mov    $0x0,%eax
  401978:	5b                   	pop    %rbx
  401979:	5d                   	pop    %rbp
  40197a:	41 5c                	pop    %r12
  40197c:	41 5d                	pop    %r13
  40197e:	41 5e                	pop    %r14
  401980:	c3                   	retq   
  401981:	44 89 f2             	mov    %r14d,%edx
  401984:	48 8d 35 fd 27 00 00 	lea    0x27fd(%rip),%rsi        # 404188 <_IO_stdin_used+0x188>
  40198b:	bf 02 00 00 00       	mov    $0x2,%edi
  401990:	b8 00 00 00 00       	mov    $0x0,%eax
  401995:	e8 36 fa ff ff       	callq  4013d0 <_init+0x3d0>
  40199a:	b8 00 00 00 00       	mov    $0x0,%eax
  40199f:	e8 de 07 00 00       	callq  402182 <check_fail>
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
  401ef4:	c3                   	retq   
  401ef5:	e8 e6 f3 ff ff       	callq  4012e0 <_init+0x2e0>

0000000000401efa <getbuf>:
  401efa:	f3 0f 1e fa          	endbr64 
  401efe:	48 83 ec 38          	sub    $0x38,%rsp
  401f02:	48 89 e7             	mov    %rsp,%rdi
  401f05:	e8 b6 02 00 00       	callq  4021c0 <Gets>
  401f0a:	b8 01 00 00 00       	mov    $0x1,%eax
  401f0f:	48 83 c4 38          	add    $0x38,%rsp
  401f13:	c3                   	retq   

0000000000401f14 <touch1>:
  401f14:	f3 0f 1e fa          	endbr64 
  401f18:	50                   	push   %rax
  401f19:	58                   	pop    %rax
  401f1a:	48 83 ec 08          	sub    $0x8,%rsp
  401f1e:	c7 05 00 46 00 00 01 	movl   $0x1,0x4600(%rip)        # 406528 <vlevel>
  401f25:	00 00 00 
  401f28:	48 8d 3d b3 26 00 00 	lea    0x26b3(%rip),%rdi        # 4045e2 <_IO_stdin_used+0x5e2>
  401f2f:	e8 7c f3 ff ff       	callq  4012b0 <_init+0x2b0>
  401f34:	bf 01 00 00 00       	mov    $0x1,%edi
  401f39:	e8 04 05 00 00       	callq  402442 <validate>
  401f3e:	bf 00 00 00 00       	mov    $0x0,%edi
  401f43:	e8 e8 f4 ff ff       	callq  401430 <_init+0x430>

0000000000401f48 <touch2>:
  401f48:	f3 0f 1e fa          	endbr64 
  401f4c:	50                   	push   %rax
  401f4d:	58                   	pop    %rax
  401f4e:	48 83 ec 08          	sub    $0x8,%rsp
  401f52:	89 fa                	mov    %edi,%edx
  401f54:	c7 05 ca 45 00 00 02 	movl   $0x2,0x45ca(%rip)        # 406528 <vlevel>
  401f5b:	00 00 00 
  401f5e:	39 3d cc 45 00 00    	cmp    %edi,0x45cc(%rip)        # 406530 <cookie>
  401f64:	74 2a                	je     401f90 <touch2+0x48>
  401f66:	48 8d 35 73 22 00 00 	lea    0x2273(%rip),%rsi        # 4041e0 <_IO_stdin_used+0x1e0>
  401f6d:	bf 02 00 00 00       	mov    $0x2,%edi
  401f72:	b8 00 00 00 00       	mov    $0x0,%eax
  401f77:	e8 54 f4 ff ff       	callq  4013d0 <_init+0x3d0>
  401f7c:	bf 02 00 00 00       	mov    $0x2,%edi
  401f81:	e8 90 05 00 00       	callq  402516 <fail>
  401f86:	bf 00 00 00 00       	mov    $0x0,%edi
  401f8b:	e8 a0 f4 ff ff       	callq  401430 <_init+0x430>
  401f90:	48 8d 35 21 22 00 00 	lea    0x2221(%rip),%rsi        # 4041b8 <_IO_stdin_used+0x1b8>
  401f97:	bf 02 00 00 00       	mov    $0x2,%edi
  401f9c:	b8 00 00 00 00       	mov    $0x0,%eax
  401fa1:	e8 2a f4 ff ff       	callq  4013d0 <_init+0x3d0>
  401fa6:	bf 02 00 00 00       	mov    $0x2,%edi
  401fab:	e8 92 04 00 00       	callq  402442 <validate>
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
  401fd3:	e8 c8 f3 ff ff       	callq  4013a0 <_init+0x3a0>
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
  402033:	e8 38 f4 ff ff       	callq  401470 <_init+0x470>
  402038:	ba 09 00 00 00       	mov    $0x9,%edx
  40203d:	4c 89 e6             	mov    %r12,%rsi
  402040:	48 89 df             	mov    %rbx,%rdi
  402043:	e8 48 f2 ff ff       	callq  401290 <_init+0x290>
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
  402068:	c3                   	retq   
  402069:	e8 72 f2 ff ff       	callq  4012e0 <_init+0x2e0>

000000000040206e <touch3>:
  40206e:	f3 0f 1e fa          	endbr64 
  402072:	53                   	push   %rbx
  402073:	48 89 fb             	mov    %rdi,%rbx
  402076:	c7 05 a8 44 00 00 03 	movl   $0x3,0x44a8(%rip)        # 406528 <vlevel>
  40207d:	00 00 00 
  402080:	48 89 fe             	mov    %rdi,%rsi
  402083:	8b 3d a7 44 00 00    	mov    0x44a7(%rip),%edi        # 406530 <cookie>
  402089:	e8 24 ff ff ff       	callq  401fb2 <hexmatch>
  40208e:	85 c0                	test   %eax,%eax
  402090:	74 2d                	je     4020bf <touch3+0x51>
  402092:	48 89 da             	mov    %rbx,%rdx
  402095:	48 8d 35 6c 21 00 00 	lea    0x216c(%rip),%rsi        # 404208 <_IO_stdin_used+0x208>
  40209c:	bf 02 00 00 00       	mov    $0x2,%edi
  4020a1:	b8 00 00 00 00       	mov    $0x0,%eax
  4020a6:	e8 25 f3 ff ff       	callq  4013d0 <_init+0x3d0>
  4020ab:	bf 03 00 00 00       	mov    $0x3,%edi
  4020b0:	e8 8d 03 00 00       	callq  402442 <validate>
  4020b5:	bf 00 00 00 00       	mov    $0x0,%edi
  4020ba:	e8 71 f3 ff ff       	callq  401430 <_init+0x430>
  4020bf:	48 89 da             	mov    %rbx,%rdx
  4020c2:	48 8d 35 67 21 00 00 	lea    0x2167(%rip),%rsi        # 404230 <_IO_stdin_used+0x230>
  4020c9:	bf 02 00 00 00       	mov    $0x2,%edi
  4020ce:	b8 00 00 00 00       	mov    $0x0,%eax
  4020d3:	e8 f8 f2 ff ff       	callq  4013d0 <_init+0x3d0>
  4020d8:	bf 03 00 00 00       	mov    $0x3,%edi
  4020dd:	e8 34 04 00 00       	callq  402516 <fail>
  4020e2:	eb d1                	jmp    4020b5 <touch3+0x47>

00000000004020e4 <test>:
  4020e4:	f3 0f 1e fa          	endbr64 
  4020e8:	48 83 ec 08          	sub    $0x8,%rsp
  4020ec:	b8 00 00 00 00       	mov    $0x0,%eax
  4020f1:	e8 04 fe ff ff       	callq  401efa <getbuf>
  4020f6:	89 c2                	mov    %eax,%edx
  4020f8:	48 8d 35 59 21 00 00 	lea    0x2159(%rip),%rsi        # 404258 <_IO_stdin_used+0x258>
  4020ff:	bf 02 00 00 00       	mov    $0x2,%edi
  402104:	b8 00 00 00 00       	mov    $0x0,%eax
  402109:	e8 c2 f2 ff ff       	callq  4013d0 <_init+0x3d0>
  40210e:	48 83 c4 08          	add    $0x8,%rsp
  402112:	c3                   	retq   

0000000000402113 <save_char>:
  402113:	8b 05 2b 50 00 00    	mov    0x502b(%rip),%eax        # 407144 <gets_cnt>
  402119:	3d ff 03 00 00       	cmp    $0x3ff,%eax
  40211e:	7f 4a                	jg     40216a <save_char+0x57>
  402120:	89 f9                	mov    %edi,%ecx
  402122:	c0 e9 04             	shr    $0x4,%cl
  402125:	8d 14 40             	lea    (%rax,%rax,2),%edx
  402128:	4c 8d 05 a1 26 00 00 	lea    0x26a1(%rip),%r8        # 4047d0 <trans_char>
  40212f:	83 e1 0f             	and    $0xf,%ecx
  402132:	45 0f b6 0c 08       	movzbl (%r8,%rcx,1),%r9d
  402137:	48 8d 0d 02 44 00 00 	lea    0x4402(%rip),%rcx        # 406540 <gets_buf>
  40213e:	48 63 f2             	movslq %edx,%rsi
  402141:	44 88 0c 31          	mov    %r9b,(%rcx,%rsi,1)
  402145:	8d 72 01             	lea    0x1(%rdx),%esi
  402148:	83 e7 0f             	and    $0xf,%edi
  40214b:	41 0f b6 3c 38       	movzbl (%r8,%rdi,1),%edi
  402150:	48 63 f6             	movslq %esi,%rsi
  402153:	40 88 3c 31          	mov    %dil,(%rcx,%rsi,1)
  402157:	83 c2 02             	add    $0x2,%edx
  40215a:	48 63 d2             	movslq %edx,%rdx
  40215d:	c6 04 11 20          	movb   $0x20,(%rcx,%rdx,1)
  402161:	83 c0 01             	add    $0x1,%eax
  402164:	89 05 da 4f 00 00    	mov    %eax,0x4fda(%rip)        # 407144 <gets_cnt>
  40216a:	c3                   	retq   

000000000040216b <save_term>:
  40216b:	8b 05 d3 4f 00 00    	mov    0x4fd3(%rip),%eax        # 407144 <gets_cnt>
  402171:	8d 04 40             	lea    (%rax,%rax,2),%eax
  402174:	48 98                	cltq   
  402176:	48 8d 15 c3 43 00 00 	lea    0x43c3(%rip),%rdx        # 406540 <gets_buf>
  40217d:	c6 04 02 00          	movb   $0x0,(%rdx,%rax,1)
  402181:	c3                   	retq   

0000000000402182 <check_fail>:
  402182:	f3 0f 1e fa          	endbr64 
  402186:	50                   	push   %rax
  402187:	58                   	pop    %rax
  402188:	48 83 ec 08          	sub    $0x8,%rsp
  40218c:	0f be 15 8d 43 00 00 	movsbl 0x438d(%rip),%edx        # 406520 <target_prefix>
  402193:	4c 8d 05 a6 43 00 00 	lea    0x43a6(%rip),%r8        # 406540 <gets_buf>
  40219a:	8b 0d 84 43 00 00    	mov    0x4384(%rip),%ecx        # 406524 <check_level>
  4021a0:	48 8d 35 5d 24 00 00 	lea    0x245d(%rip),%rsi        # 404604 <_IO_stdin_used+0x604>
  4021a7:	bf 02 00 00 00       	mov    $0x2,%edi
  4021ac:	b8 00 00 00 00       	mov    $0x0,%eax
  4021b1:	e8 1a f2 ff ff       	callq  4013d0 <_init+0x3d0>
  4021b6:	bf 01 00 00 00       	mov    $0x1,%edi
  4021bb:	e8 70 f2 ff ff       	callq  401430 <_init+0x430>

00000000004021c0 <Gets>:
  4021c0:	f3 0f 1e fa          	endbr64 
  4021c4:	41 54                	push   %r12
  4021c6:	55                   	push   %rbp
  4021c7:	53                   	push   %rbx
  4021c8:	49 89 fc             	mov    %rdi,%r12
  4021cb:	c7 05 6f 4f 00 00 00 	movl   $0x0,0x4f6f(%rip)        # 407144 <gets_cnt>
  4021d2:	00 00 00 
  4021d5:	48 89 fb             	mov    %rdi,%rbx
  4021d8:	eb 11                	jmp    4021eb <Gets+0x2b>
  4021da:	48 8d 6b 01          	lea    0x1(%rbx),%rbp
  4021de:	88 03                	mov    %al,(%rbx)
  4021e0:	0f b6 f8             	movzbl %al,%edi
  4021e3:	e8 2b ff ff ff       	callq  402113 <save_char>
  4021e8:	48 89 eb             	mov    %rbp,%rbx
  4021eb:	48 8b 3d 26 43 00 00 	mov    0x4326(%rip),%rdi        # 406518 <infile>
  4021f2:	e8 69 f2 ff ff       	callq  401460 <_init+0x460>
  4021f7:	83 f8 ff             	cmp    $0xffffffff,%eax
  4021fa:	74 05                	je     402201 <Gets+0x41>
  4021fc:	83 f8 0a             	cmp    $0xa,%eax
  4021ff:	75 d9                	jne    4021da <Gets+0x1a>
  402201:	c6 03 00             	movb   $0x0,(%rbx)
  402204:	b8 00 00 00 00       	mov    $0x0,%eax
  402209:	e8 5d ff ff ff       	callq  40216b <save_term>
  40220e:	4c 89 e0             	mov    %r12,%rax
  402211:	5b                   	pop    %rbx
  402212:	5d                   	pop    %rbp
  402213:	41 5c                	pop    %r12
  402215:	c3                   	retq   

0000000000402216 <notify_server>:
  402216:	f3 0f 1e fa          	endbr64 
  40221a:	55                   	push   %rbp
  40221b:	53                   	push   %rbx
  40221c:	4c 8d 9c 24 00 c0 ff 	lea    -0x4000(%rsp),%r11
  402223:	ff 
  402224:	48 81 ec 00 10 00 00 	sub    $0x1000,%rsp
  40222b:	48 83 0c 24 00       	orq    $0x0,(%rsp)
  402230:	4c 39 dc             	cmp    %r11,%rsp
  402233:	75 ef                	jne    402224 <notify_server+0xe>
  402235:	48 83 ec 18          	sub    $0x18,%rsp
  402239:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  402240:	00 00 
  402242:	48 89 84 24 08 40 00 	mov    %rax,0x4008(%rsp)
  402249:	00 
  40224a:	31 c0                	xor    %eax,%eax
  40224c:	83 3d e1 42 00 00 00 	cmpl   $0x0,0x42e1(%rip)        # 406534 <is_checker>
  402253:	0f 85 35 01 00 00    	jne    40238e <notify_server+0x178>
  402259:	89 fb                	mov    %edi,%ebx
  40225b:	81 3d df 4e 00 00 9c 	cmpl   $0x1f9c,0x4edf(%rip)        # 407144 <gets_cnt>
  402262:	1f 00 00 
  402265:	0f 8f be 00 00 00    	jg     402329 <notify_server+0x113>
  40226b:	0f be 05 ae 42 00 00 	movsbl 0x42ae(%rip),%eax        # 406520 <target_prefix>
  402272:	83 3d 0f 42 00 00 00 	cmpl   $0x0,0x420f(%rip)        # 406488 <notify>
  402279:	0f 84 c5 00 00 00    	je     402344 <notify_server+0x12e>
  40227f:	8b 15 a7 42 00 00    	mov    0x42a7(%rip),%edx        # 40652c <authkey>
  402285:	85 db                	test   %ebx,%ebx
  402287:	0f 84 c1 00 00 00    	je     40234e <notify_server+0x138>
  40228d:	48 8d 2d 86 23 00 00 	lea    0x2386(%rip),%rbp        # 40461a <_IO_stdin_used+0x61a>
  402294:	48 89 e7             	mov    %rsp,%rdi
  402297:	48 8d 0d a2 42 00 00 	lea    0x42a2(%rip),%rcx        # 406540 <gets_buf>
  40229e:	51                   	push   %rcx
  40229f:	56                   	push   %rsi
  4022a0:	50                   	push   %rax
  4022a1:	52                   	push   %rdx
  4022a2:	49 89 e9             	mov    %rbp,%r9
  4022a5:	44 8b 05 84 3e 00 00 	mov    0x3e84(%rip),%r8d        # 406130 <target_id>
  4022ac:	48 8d 0d 71 23 00 00 	lea    0x2371(%rip),%rcx        # 404624 <_IO_stdin_used+0x624>
  4022b3:	ba 00 20 00 00       	mov    $0x2000,%edx
  4022b8:	be 02 00 00 00       	mov    $0x2,%esi
  4022bd:	b8 00 00 00 00       	mov    $0x0,%eax
  4022c2:	e8 a9 f1 ff ff       	callq  401470 <_init+0x470>
  4022c7:	48 83 c4 20          	add    $0x20,%rsp
  4022cb:	83 3d b6 41 00 00 00 	cmpl   $0x0,0x41b6(%rip)        # 406488 <notify>
  4022d2:	0f 84 d7 00 00 00    	je     4023af <notify_server+0x199>
  4022d8:	85 db                	test   %ebx,%ebx
  4022da:	0f 84 a2 00 00 00    	je     402382 <notify_server+0x16c>
  4022e0:	48 89 e1             	mov    %rsp,%rcx
  4022e3:	4c 8d 8c 24 00 20 00 	lea    0x2000(%rsp),%r9
  4022ea:	00 
  4022eb:	41 b8 00 00 00 00    	mov    $0x0,%r8d
  4022f1:	48 8b 15 50 3e 00 00 	mov    0x3e50(%rip),%rdx        # 406148 <lab>
  4022f8:	48 8b 35 81 41 00 00 	mov    0x4181(%rip),%rsi        # 406480 <course>
  4022ff:	48 8b 3d 3a 3e 00 00 	mov    0x3e3a(%rip),%rdi        # 406140 <user_id>
  402306:	e8 b2 11 00 00       	callq  4034bd <driver_post>
  40230b:	85 c0                	test   %eax,%eax
  40230d:	78 4b                	js     40235a <notify_server+0x144>
  40230f:	48 8d 3d 9a 1f 00 00 	lea    0x1f9a(%rip),%rdi        # 4042b0 <_IO_stdin_used+0x2b0>
  402316:	e8 95 ef ff ff       	callq  4012b0 <_init+0x2b0>
  40231b:	48 8d 3d 2a 23 00 00 	lea    0x232a(%rip),%rdi        # 40464c <_IO_stdin_used+0x64c>
  402322:	e8 89 ef ff ff       	callq  4012b0 <_init+0x2b0>
  402327:	eb 65                	jmp    40238e <notify_server+0x178>
  402329:	48 8d 35 50 1f 00 00 	lea    0x1f50(%rip),%rsi        # 404280 <_IO_stdin_used+0x280>
  402330:	bf 02 00 00 00       	mov    $0x2,%edi
  402335:	e8 96 f0 ff ff       	callq  4013d0 <_init+0x3d0>
  40233a:	bf 01 00 00 00       	mov    $0x1,%edi
  40233f:	e8 ec f0 ff ff       	callq  401430 <_init+0x430>
  402344:	ba ff ff ff ff       	mov    $0xffffffff,%edx
  402349:	e9 37 ff ff ff       	jmpq   402285 <notify_server+0x6f>
  40234e:	48 8d 2d ca 22 00 00 	lea    0x22ca(%rip),%rbp        # 40461f <_IO_stdin_used+0x61f>
  402355:	e9 3a ff ff ff       	jmpq   402294 <notify_server+0x7e>
  40235a:	48 8d 94 24 00 20 00 	lea    0x2000(%rsp),%rdx
  402361:	00 
  402362:	48 8d 35 d7 22 00 00 	lea    0x22d7(%rip),%rsi        # 404640 <_IO_stdin_used+0x640>
  402369:	bf 02 00 00 00       	mov    $0x2,%edi
  40236e:	b8 00 00 00 00       	mov    $0x0,%eax
  402373:	e8 58 f0 ff ff       	callq  4013d0 <_init+0x3d0>
  402378:	bf 01 00 00 00       	mov    $0x1,%edi
  40237d:	e8 ae f0 ff ff       	callq  401430 <_init+0x430>
  402382:	48 8d 3d cd 22 00 00 	lea    0x22cd(%rip),%rdi        # 404656 <_IO_stdin_used+0x656>
  402389:	e8 22 ef ff ff       	callq  4012b0 <_init+0x2b0>
  40238e:	48 8b 84 24 08 40 00 	mov    0x4008(%rsp),%rax
  402395:	00 
  402396:	64 48 2b 04 25 28 00 	sub    %fs:0x28,%rax
  40239d:	00 00 
  40239f:	0f 85 98 00 00 00    	jne    40243d <notify_server+0x227>
  4023a5:	48 81 c4 18 40 00 00 	add    $0x4018,%rsp
  4023ac:	5b                   	pop    %rbx
  4023ad:	5d                   	pop    %rbp
  4023ae:	c3                   	retq   
  4023af:	48 89 ea             	mov    %rbp,%rdx
  4023b2:	48 8d 35 2f 1f 00 00 	lea    0x1f2f(%rip),%rsi        # 4042e8 <_IO_stdin_used+0x2e8>
  4023b9:	bf 02 00 00 00       	mov    $0x2,%edi
  4023be:	b8 00 00 00 00       	mov    $0x0,%eax
  4023c3:	e8 08 f0 ff ff       	callq  4013d0 <_init+0x3d0>
  4023c8:	48 8b 15 71 3d 00 00 	mov    0x3d71(%rip),%rdx        # 406140 <user_id>
  4023cf:	48 8d 35 87 22 00 00 	lea    0x2287(%rip),%rsi        # 40465d <_IO_stdin_used+0x65d>
  4023d6:	bf 02 00 00 00       	mov    $0x2,%edi
  4023db:	b8 00 00 00 00       	mov    $0x0,%eax
  4023e0:	e8 eb ef ff ff       	callq  4013d0 <_init+0x3d0>
  4023e5:	48 8b 15 94 40 00 00 	mov    0x4094(%rip),%rdx        # 406480 <course>
  4023ec:	48 8d 35 77 22 00 00 	lea    0x2277(%rip),%rsi        # 40466a <_IO_stdin_used+0x66a>
  4023f3:	bf 02 00 00 00       	mov    $0x2,%edi
  4023f8:	b8 00 00 00 00       	mov    $0x0,%eax
  4023fd:	e8 ce ef ff ff       	callq  4013d0 <_init+0x3d0>
  402402:	48 8b 15 3f 3d 00 00 	mov    0x3d3f(%rip),%rdx        # 406148 <lab>
  402409:	48 8d 35 66 22 00 00 	lea    0x2266(%rip),%rsi        # 404676 <_IO_stdin_used+0x676>
  402410:	bf 02 00 00 00       	mov    $0x2,%edi
  402415:	b8 00 00 00 00       	mov    $0x0,%eax
  40241a:	e8 b1 ef ff ff       	callq  4013d0 <_init+0x3d0>
  40241f:	48 89 e2             	mov    %rsp,%rdx
  402422:	48 8d 35 56 22 00 00 	lea    0x2256(%rip),%rsi        # 40467f <_IO_stdin_used+0x67f>
  402429:	bf 02 00 00 00       	mov    $0x2,%edi
  40242e:	b8 00 00 00 00       	mov    $0x0,%eax
  402433:	e8 98 ef ff ff       	callq  4013d0 <_init+0x3d0>
  402438:	e9 51 ff ff ff       	jmpq   40238e <notify_server+0x178>
  40243d:	e8 9e ee ff ff       	callq  4012e0 <_init+0x2e0>

0000000000402442 <validate>:
  402442:	f3 0f 1e fa          	endbr64 
  402446:	53                   	push   %rbx
  402447:	89 fb                	mov    %edi,%ebx
  402449:	83 3d e4 40 00 00 00 	cmpl   $0x0,0x40e4(%rip)        # 406534 <is_checker>
  402450:	74 72                	je     4024c4 <validate+0x82>
  402452:	39 3d d0 40 00 00    	cmp    %edi,0x40d0(%rip)        # 406528 <vlevel>
  402458:	75 32                	jne    40248c <validate+0x4a>
  40245a:	8b 15 c4 40 00 00    	mov    0x40c4(%rip),%edx        # 406524 <check_level>
  402460:	39 fa                	cmp    %edi,%edx
  402462:	75 3e                	jne    4024a2 <validate+0x60>
  402464:	0f be 15 b5 40 00 00 	movsbl 0x40b5(%rip),%edx        # 406520 <target_prefix>
  40246b:	4c 8d 05 ce 40 00 00 	lea    0x40ce(%rip),%r8        # 406540 <gets_buf>
  402472:	89 f9                	mov    %edi,%ecx
  402474:	48 8d 35 2e 22 00 00 	lea    0x222e(%rip),%rsi        # 4046a9 <_IO_stdin_used+0x6a9>
  40247b:	bf 02 00 00 00       	mov    $0x2,%edi
  402480:	b8 00 00 00 00       	mov    $0x0,%eax
  402485:	e8 46 ef ff ff       	callq  4013d0 <_init+0x3d0>
  40248a:	5b                   	pop    %rbx
  40248b:	c3                   	retq   
  40248c:	48 8d 3d f8 21 00 00 	lea    0x21f8(%rip),%rdi        # 40468b <_IO_stdin_used+0x68b>
  402493:	e8 18 ee ff ff       	callq  4012b0 <_init+0x2b0>
  402498:	b8 00 00 00 00       	mov    $0x0,%eax
  40249d:	e8 e0 fc ff ff       	callq  402182 <check_fail>
  4024a2:	89 f9                	mov    %edi,%ecx
  4024a4:	48 8d 35 65 1e 00 00 	lea    0x1e65(%rip),%rsi        # 404310 <_IO_stdin_used+0x310>
  4024ab:	bf 02 00 00 00       	mov    $0x2,%edi
  4024b0:	b8 00 00 00 00       	mov    $0x0,%eax
  4024b5:	e8 16 ef ff ff       	callq  4013d0 <_init+0x3d0>
  4024ba:	b8 00 00 00 00       	mov    $0x0,%eax
  4024bf:	e8 be fc ff ff       	callq  402182 <check_fail>
  4024c4:	39 3d 5e 40 00 00    	cmp    %edi,0x405e(%rip)        # 406528 <vlevel>
  4024ca:	74 1a                	je     4024e6 <validate+0xa4>
  4024cc:	48 8d 3d b8 21 00 00 	lea    0x21b8(%rip),%rdi        # 40468b <_IO_stdin_used+0x68b>
  4024d3:	e8 d8 ed ff ff       	callq  4012b0 <_init+0x2b0>
  4024d8:	89 de                	mov    %ebx,%esi
  4024da:	bf 00 00 00 00       	mov    $0x0,%edi
  4024df:	e8 32 fd ff ff       	callq  402216 <notify_server>
  4024e4:	eb a4                	jmp    40248a <validate+0x48>
  4024e6:	0f be 0d 33 40 00 00 	movsbl 0x4033(%rip),%ecx        # 406520 <target_prefix>
  4024ed:	89 fa                	mov    %edi,%edx
  4024ef:	48 8d 35 42 1e 00 00 	lea    0x1e42(%rip),%rsi        # 404338 <_IO_stdin_used+0x338>
  4024f6:	bf 02 00 00 00       	mov    $0x2,%edi
  4024fb:	b8 00 00 00 00       	mov    $0x0,%eax
  402500:	e8 cb ee ff ff       	callq  4013d0 <_init+0x3d0>
  402505:	89 de                	mov    %ebx,%esi
  402507:	bf 01 00 00 00       	mov    $0x1,%edi
  40250c:	e8 05 fd ff ff       	callq  402216 <notify_server>
  402511:	e9 74 ff ff ff       	jmpq   40248a <validate+0x48>

0000000000402516 <fail>:
  402516:	f3 0f 1e fa          	endbr64 
  40251a:	48 83 ec 08          	sub    $0x8,%rsp
  40251e:	83 3d 0f 40 00 00 00 	cmpl   $0x0,0x400f(%rip)        # 406534 <is_checker>
  402525:	75 11                	jne    402538 <fail+0x22>
  402527:	89 fe                	mov    %edi,%esi
  402529:	bf 00 00 00 00       	mov    $0x0,%edi
  40252e:	e8 e3 fc ff ff       	callq  402216 <notify_server>
  402533:	48 83 c4 08          	add    $0x8,%rsp
  402537:	c3                   	retq   
  402538:	b8 00 00 00 00       	mov    $0x0,%eax
  40253d:	e8 40 fc ff ff       	callq  402182 <check_fail>

0000000000402542 <bushandler>:
  402542:	f3 0f 1e fa          	endbr64 
  402546:	50                   	push   %rax
  402547:	58                   	pop    %rax
  402548:	48 83 ec 08          	sub    $0x8,%rsp
  40254c:	83 3d e1 3f 00 00 00 	cmpl   $0x0,0x3fe1(%rip)        # 406534 <is_checker>
  402553:	74 16                	je     40256b <bushandler+0x29>
  402555:	48 8d 3d 62 21 00 00 	lea    0x2162(%rip),%rdi        # 4046be <_IO_stdin_used+0x6be>
  40255c:	e8 4f ed ff ff       	callq  4012b0 <_init+0x2b0>
  402561:	b8 00 00 00 00       	mov    $0x0,%eax
  402566:	e8 17 fc ff ff       	callq  402182 <check_fail>
  40256b:	48 8d 3d fe 1d 00 00 	lea    0x1dfe(%rip),%rdi        # 404370 <_IO_stdin_used+0x370>
  402572:	e8 39 ed ff ff       	callq  4012b0 <_init+0x2b0>
  402577:	48 8d 3d 4a 21 00 00 	lea    0x214a(%rip),%rdi        # 4046c8 <_IO_stdin_used+0x6c8>
  40257e:	e8 2d ed ff ff       	callq  4012b0 <_init+0x2b0>
  402583:	be 00 00 00 00       	mov    $0x0,%esi
  402588:	bf 00 00 00 00       	mov    $0x0,%edi
  40258d:	e8 84 fc ff ff       	callq  402216 <notify_server>
  402592:	bf 01 00 00 00       	mov    $0x1,%edi
  402597:	e8 94 ee ff ff       	callq  401430 <_init+0x430>

000000000040259c <seghandler>:
  40259c:	f3 0f 1e fa          	endbr64 
  4025a0:	50                   	push   %rax
  4025a1:	58                   	pop    %rax
  4025a2:	48 83 ec 08          	sub    $0x8,%rsp
  4025a6:	83 3d 87 3f 00 00 00 	cmpl   $0x0,0x3f87(%rip)        # 406534 <is_checker>
  4025ad:	74 16                	je     4025c5 <seghandler+0x29>
  4025af:	48 8d 3d 28 21 00 00 	lea    0x2128(%rip),%rdi        # 4046de <_IO_stdin_used+0x6de>
  4025b6:	e8 f5 ec ff ff       	callq  4012b0 <_init+0x2b0>
  4025bb:	b8 00 00 00 00       	mov    $0x0,%eax
  4025c0:	e8 bd fb ff ff       	callq  402182 <check_fail>
  4025c5:	48 8d 3d c4 1d 00 00 	lea    0x1dc4(%rip),%rdi        # 404390 <_IO_stdin_used+0x390>
  4025cc:	e8 df ec ff ff       	callq  4012b0 <_init+0x2b0>
  4025d1:	48 8d 3d f0 20 00 00 	lea    0x20f0(%rip),%rdi        # 4046c8 <_IO_stdin_used+0x6c8>
  4025d8:	e8 d3 ec ff ff       	callq  4012b0 <_init+0x2b0>
  4025dd:	be 00 00 00 00       	mov    $0x0,%esi
  4025e2:	bf 00 00 00 00       	mov    $0x0,%edi
  4025e7:	e8 2a fc ff ff       	callq  402216 <notify_server>
  4025ec:	bf 01 00 00 00       	mov    $0x1,%edi
  4025f1:	e8 3a ee ff ff       	callq  401430 <_init+0x430>

00000000004025f6 <illegalhandler>:
  4025f6:	f3 0f 1e fa          	endbr64 
  4025fa:	50                   	push   %rax
  4025fb:	58                   	pop    %rax
  4025fc:	48 83 ec 08          	sub    $0x8,%rsp
  402600:	83 3d 2d 3f 00 00 00 	cmpl   $0x0,0x3f2d(%rip)        # 406534 <is_checker>
  402607:	74 16                	je     40261f <illegalhandler+0x29>
  402609:	48 8d 3d e1 20 00 00 	lea    0x20e1(%rip),%rdi        # 4046f1 <_IO_stdin_used+0x6f1>
  402610:	e8 9b ec ff ff       	callq  4012b0 <_init+0x2b0>
  402615:	b8 00 00 00 00       	mov    $0x0,%eax
  40261a:	e8 63 fb ff ff       	callq  402182 <check_fail>
  40261f:	48 8d 3d 92 1d 00 00 	lea    0x1d92(%rip),%rdi        # 4043b8 <_IO_stdin_used+0x3b8>
  402626:	e8 85 ec ff ff       	callq  4012b0 <_init+0x2b0>
  40262b:	48 8d 3d 96 20 00 00 	lea    0x2096(%rip),%rdi        # 4046c8 <_IO_stdin_used+0x6c8>
  402632:	e8 79 ec ff ff       	callq  4012b0 <_init+0x2b0>
  402637:	be 00 00 00 00       	mov    $0x0,%esi
  40263c:	bf 00 00 00 00       	mov    $0x0,%edi
  402641:	e8 d0 fb ff ff       	callq  402216 <notify_server>
  402646:	bf 01 00 00 00       	mov    $0x1,%edi
  40264b:	e8 e0 ed ff ff       	callq  401430 <_init+0x430>

0000000000402650 <sigalrmhandler>:
  402650:	f3 0f 1e fa          	endbr64 
  402654:	50                   	push   %rax
  402655:	58                   	pop    %rax
  402656:	48 83 ec 08          	sub    $0x8,%rsp
  40265a:	83 3d d3 3e 00 00 00 	cmpl   $0x0,0x3ed3(%rip)        # 406534 <is_checker>
  402661:	74 16                	je     402679 <sigalrmhandler+0x29>
  402663:	48 8d 3d 9b 20 00 00 	lea    0x209b(%rip),%rdi        # 404705 <_IO_stdin_used+0x705>
  40266a:	e8 41 ec ff ff       	callq  4012b0 <_init+0x2b0>
  40266f:	b8 00 00 00 00       	mov    $0x0,%eax
  402674:	e8 09 fb ff ff       	callq  402182 <check_fail>
  402679:	ba 05 00 00 00       	mov    $0x5,%edx
  40267e:	48 8d 35 63 1d 00 00 	lea    0x1d63(%rip),%rsi        # 4043e8 <_IO_stdin_used+0x3e8>
  402685:	bf 02 00 00 00       	mov    $0x2,%edi
  40268a:	b8 00 00 00 00       	mov    $0x0,%eax
  40268f:	e8 3c ed ff ff       	callq  4013d0 <_init+0x3d0>
  402694:	be 00 00 00 00       	mov    $0x0,%esi
  402699:	bf 00 00 00 00       	mov    $0x0,%edi
  40269e:	e8 73 fb ff ff       	callq  402216 <notify_server>
  4026a3:	bf 01 00 00 00       	mov    $0x1,%edi
  4026a8:	e8 83 ed ff ff       	callq  401430 <_init+0x430>

00000000004026ad <launch>:
  4026ad:	f3 0f 1e fa          	endbr64 
  4026b1:	55                   	push   %rbp
  4026b2:	48 89 e5             	mov    %rsp,%rbp
  4026b5:	48 83 ec 10          	sub    $0x10,%rsp
  4026b9:	48 89 fa             	mov    %rdi,%rdx
  4026bc:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  4026c3:	00 00 
  4026c5:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
  4026c9:	31 c0                	xor    %eax,%eax
  4026cb:	48 8d 47 17          	lea    0x17(%rdi),%rax
  4026cf:	48 89 c6             	mov    %rax,%rsi
  4026d2:	48 83 e6 f0          	and    $0xfffffffffffffff0,%rsi
  4026d6:	48 25 00 f0 ff ff    	and    $0xfffffffffffff000,%rax
  4026dc:	48 89 e1             	mov    %rsp,%rcx
  4026df:	48 29 c1             	sub    %rax,%rcx
  4026e2:	48 39 cc             	cmp    %rcx,%rsp
  4026e5:	74 12                	je     4026f9 <launch+0x4c>
  4026e7:	48 81 ec 00 10 00 00 	sub    $0x1000,%rsp
  4026ee:	48 83 8c 24 f8 0f 00 	orq    $0x0,0xff8(%rsp)
  4026f5:	00 00 
  4026f7:	eb e9                	jmp    4026e2 <launch+0x35>
  4026f9:	48 89 f0             	mov    %rsi,%rax
  4026fc:	25 ff 0f 00 00       	and    $0xfff,%eax
  402701:	48 29 c4             	sub    %rax,%rsp
  402704:	48 85 c0             	test   %rax,%rax
  402707:	74 06                	je     40270f <launch+0x62>
  402709:	48 83 4c 04 f8 00    	orq    $0x0,-0x8(%rsp,%rax,1)
  40270f:	48 8d 7c 24 0f       	lea    0xf(%rsp),%rdi
  402714:	48 83 e7 f0          	and    $0xfffffffffffffff0,%rdi
  402718:	48 89 d1             	mov    %rdx,%rcx
  40271b:	be f4 00 00 00       	mov    $0xf4,%esi
  402720:	e8 fb ec ff ff       	callq  401420 <_init+0x420>
  402725:	48 8b 05 74 3d 00 00 	mov    0x3d74(%rip),%rax        # 4064a0 <stdin@@GLIBC_2.2.5>
  40272c:	48 39 05 e5 3d 00 00 	cmp    %rax,0x3de5(%rip)        # 406518 <infile>
  402733:	74 3a                	je     40276f <launch+0xc2>
  402735:	c7 05 e9 3d 00 00 00 	movl   $0x0,0x3de9(%rip)        # 406528 <vlevel>
  40273c:	00 00 00 
  40273f:	b8 00 00 00 00       	mov    $0x0,%eax
  402744:	e8 9b f9 ff ff       	callq  4020e4 <test>
  402749:	83 3d e4 3d 00 00 00 	cmpl   $0x0,0x3de4(%rip)        # 406534 <is_checker>
  402750:	75 35                	jne    402787 <launch+0xda>
  402752:	48 8d 3d cc 1f 00 00 	lea    0x1fcc(%rip),%rdi        # 404725 <_IO_stdin_used+0x725>
  402759:	e8 52 eb ff ff       	callq  4012b0 <_init+0x2b0>
  40275e:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  402762:	64 48 2b 04 25 28 00 	sub    %fs:0x28,%rax
  402769:	00 00 
  40276b:	75 30                	jne    40279d <launch+0xf0>
  40276d:	c9                   	leaveq 
  40276e:	c3                   	retq   
  40276f:	48 8d 35 97 1f 00 00 	lea    0x1f97(%rip),%rsi        # 40470d <_IO_stdin_used+0x70d>
  402776:	bf 02 00 00 00       	mov    $0x2,%edi
  40277b:	b8 00 00 00 00       	mov    $0x0,%eax
  402780:	e8 4b ec ff ff       	callq  4013d0 <_init+0x3d0>
  402785:	eb ae                	jmp    402735 <launch+0x88>
  402787:	48 8d 3d 8c 1f 00 00 	lea    0x1f8c(%rip),%rdi        # 40471a <_IO_stdin_used+0x71a>
  40278e:	e8 1d eb ff ff       	callq  4012b0 <_init+0x2b0>
  402793:	b8 00 00 00 00       	mov    $0x0,%eax
  402798:	e8 e5 f9 ff ff       	callq  402182 <check_fail>
  40279d:	e8 3e eb ff ff       	callq  4012e0 <_init+0x2e0>

00000000004027a2 <stable_launch>:
  4027a2:	f3 0f 1e fa          	endbr64 
  4027a6:	53                   	push   %rbx
  4027a7:	48 89 3d 62 3d 00 00 	mov    %rdi,0x3d62(%rip)        # 406510 <global_offset>
  4027ae:	41 b9 00 00 00 00    	mov    $0x0,%r9d
  4027b4:	41 b8 00 00 00 00    	mov    $0x0,%r8d
  4027ba:	b9 32 01 00 00       	mov    $0x132,%ecx
  4027bf:	ba 07 00 00 00       	mov    $0x7,%edx
  4027c4:	be 00 00 10 00       	mov    $0x100000,%esi
  4027c9:	bf 00 60 58 55       	mov    $0x55586000,%edi
  4027ce:	e8 1d eb ff ff       	callq  4012f0 <_init+0x2f0>
  4027d3:	48 89 c3             	mov    %rax,%rbx
  4027d6:	48 3d 00 60 58 55    	cmp    $0x55586000,%rax
  4027dc:	75 43                	jne    402821 <stable_launch+0x7f>
  4027de:	48 8d 90 00 00 10 00 	lea    0x100000(%rax),%rdx
  4027e5:	48 89 15 1c 3d 00 00 	mov    %rdx,0x3d1c(%rip)        # 406508 <stack_top>
  4027ec:	48 89 e0             	mov    %rsp,%rax
  4027ef:	48 89 d4             	mov    %rdx,%rsp
  4027f2:	48 89 c2             	mov    %rax,%rdx
  4027f5:	48 89 15 04 3d 00 00 	mov    %rdx,0x3d04(%rip)        # 406500 <global_save_stack>
  4027fc:	48 8b 3d 0d 3d 00 00 	mov    0x3d0d(%rip),%rdi        # 406510 <global_offset>
  402803:	e8 a5 fe ff ff       	callq  4026ad <launch>
  402808:	48 8b 05 f1 3c 00 00 	mov    0x3cf1(%rip),%rax        # 406500 <global_save_stack>
  40280f:	48 89 c4             	mov    %rax,%rsp
  402812:	be 00 00 10 00       	mov    $0x100000,%esi
  402817:	48 89 df             	mov    %rbx,%rdi
  40281a:	e8 a1 eb ff ff       	callq  4013c0 <_init+0x3c0>
  40281f:	5b                   	pop    %rbx
  402820:	c3                   	retq   
  402821:	be 00 00 10 00       	mov    $0x100000,%esi
  402826:	48 89 c7             	mov    %rax,%rdi
  402829:	e8 92 eb ff ff       	callq  4013c0 <_init+0x3c0>
  40282e:	b9 00 60 58 55       	mov    $0x55586000,%ecx
  402833:	48 8d 15 e6 1b 00 00 	lea    0x1be6(%rip),%rdx        # 404420 <_IO_stdin_used+0x420>
  40283a:	be 02 00 00 00       	mov    $0x2,%esi
  40283f:	48 8b 3d 9a 3c 00 00 	mov    0x3c9a(%rip),%rdi        # 4064e0 <stderr@@GLIBC_2.2.5>
  402846:	b8 00 00 00 00       	mov    $0x0,%eax
  40284b:	e8 00 ec ff ff       	callq  401450 <_init+0x450>
  402850:	bf 01 00 00 00       	mov    $0x1,%edi
  402855:	e8 d6 eb ff ff       	callq  401430 <_init+0x430>

000000000040285a <rio_readinitb>:
  40285a:	89 37                	mov    %esi,(%rdi)
  40285c:	c7 47 04 00 00 00 00 	movl   $0x0,0x4(%rdi)
  402863:	48 8d 47 10          	lea    0x10(%rdi),%rax
  402867:	48 89 47 08          	mov    %rax,0x8(%rdi)
  40286b:	c3                   	retq   

000000000040286c <sigalrm_handler>:
  40286c:	f3 0f 1e fa          	endbr64 
  402870:	50                   	push   %rax
  402871:	58                   	pop    %rax
  402872:	48 83 ec 08          	sub    $0x8,%rsp
  402876:	b9 00 00 00 00       	mov    $0x0,%ecx
  40287b:	48 8d 15 c6 1b 00 00 	lea    0x1bc6(%rip),%rdx        # 404448 <_IO_stdin_used+0x448>
  402882:	be 02 00 00 00       	mov    $0x2,%esi
  402887:	48 8b 3d 52 3c 00 00 	mov    0x3c52(%rip),%rdi        # 4064e0 <stderr@@GLIBC_2.2.5>
  40288e:	b8 00 00 00 00       	mov    $0x0,%eax
  402893:	e8 b8 eb ff ff       	callq  401450 <_init+0x450>
  402898:	bf 01 00 00 00       	mov    $0x1,%edi
  40289d:	e8 8e eb ff ff       	callq  401430 <_init+0x430>

00000000004028a2 <rio_writen>:
  4028a2:	41 55                	push   %r13
  4028a4:	41 54                	push   %r12
  4028a6:	55                   	push   %rbp
  4028a7:	53                   	push   %rbx
  4028a8:	48 83 ec 08          	sub    $0x8,%rsp
  4028ac:	41 89 fc             	mov    %edi,%r12d
  4028af:	48 89 f5             	mov    %rsi,%rbp
  4028b2:	49 89 d5             	mov    %rdx,%r13
  4028b5:	48 89 d3             	mov    %rdx,%rbx
  4028b8:	eb 06                	jmp    4028c0 <rio_writen+0x1e>
  4028ba:	48 29 c3             	sub    %rax,%rbx
  4028bd:	48 01 c5             	add    %rax,%rbp
  4028c0:	48 85 db             	test   %rbx,%rbx
  4028c3:	74 24                	je     4028e9 <rio_writen+0x47>
  4028c5:	48 89 da             	mov    %rbx,%rdx
  4028c8:	48 89 ee             	mov    %rbp,%rsi
  4028cb:	44 89 e7             	mov    %r12d,%edi
  4028ce:	e8 ed e9 ff ff       	callq  4012c0 <_init+0x2c0>
  4028d3:	48 85 c0             	test   %rax,%rax
  4028d6:	7f e2                	jg     4028ba <rio_writen+0x18>
  4028d8:	e8 93 e9 ff ff       	callq  401270 <_init+0x270>
  4028dd:	83 38 04             	cmpl   $0x4,(%rax)
  4028e0:	75 15                	jne    4028f7 <rio_writen+0x55>
  4028e2:	b8 00 00 00 00       	mov    $0x0,%eax
  4028e7:	eb d1                	jmp    4028ba <rio_writen+0x18>
  4028e9:	4c 89 e8             	mov    %r13,%rax
  4028ec:	48 83 c4 08          	add    $0x8,%rsp
  4028f0:	5b                   	pop    %rbx
  4028f1:	5d                   	pop    %rbp
  4028f2:	41 5c                	pop    %r12
  4028f4:	41 5d                	pop    %r13
  4028f6:	c3                   	retq   
  4028f7:	48 c7 c0 ff ff ff ff 	mov    $0xffffffffffffffff,%rax
  4028fe:	eb ec                	jmp    4028ec <rio_writen+0x4a>

0000000000402900 <rio_read>:
  402900:	41 55                	push   %r13
  402902:	41 54                	push   %r12
  402904:	55                   	push   %rbp
  402905:	53                   	push   %rbx
  402906:	48 83 ec 08          	sub    $0x8,%rsp
  40290a:	48 89 fb             	mov    %rdi,%rbx
  40290d:	49 89 f5             	mov    %rsi,%r13
  402910:	49 89 d4             	mov    %rdx,%r12
  402913:	eb 0a                	jmp    40291f <rio_read+0x1f>
  402915:	e8 56 e9 ff ff       	callq  401270 <_init+0x270>
  40291a:	83 38 04             	cmpl   $0x4,(%rax)
  40291d:	75 5f                	jne    40297e <rio_read+0x7e>
  40291f:	8b 6b 04             	mov    0x4(%rbx),%ebp
  402922:	85 ed                	test   %ebp,%ebp
  402924:	7f 22                	jg     402948 <rio_read+0x48>
  402926:	48 8d 6b 10          	lea    0x10(%rbx),%rbp
  40292a:	8b 3b                	mov    (%rbx),%edi
  40292c:	ba 00 20 00 00       	mov    $0x2000,%edx
  402931:	48 89 ee             	mov    %rbp,%rsi
  402934:	e8 e7 e9 ff ff       	callq  401320 <_init+0x320>
  402939:	89 43 04             	mov    %eax,0x4(%rbx)
  40293c:	85 c0                	test   %eax,%eax
  40293e:	78 d5                	js     402915 <rio_read+0x15>
  402940:	74 45                	je     402987 <rio_read+0x87>
  402942:	48 89 6b 08          	mov    %rbp,0x8(%rbx)
  402946:	eb d7                	jmp    40291f <rio_read+0x1f>
  402948:	89 e8                	mov    %ebp,%eax
  40294a:	4c 39 e0             	cmp    %r12,%rax
  40294d:	72 03                	jb     402952 <rio_read+0x52>
  40294f:	44 89 e5             	mov    %r12d,%ebp
  402952:	4c 63 e5             	movslq %ebp,%r12
  402955:	48 8b 73 08          	mov    0x8(%rbx),%rsi
  402959:	4c 89 e2             	mov    %r12,%rdx
  40295c:	4c 89 ef             	mov    %r13,%rdi
  40295f:	e8 1c ea ff ff       	callq  401380 <_init+0x380>
  402964:	4c 01 63 08          	add    %r12,0x8(%rbx)
  402968:	8b 43 04             	mov    0x4(%rbx),%eax
  40296b:	29 e8                	sub    %ebp,%eax
  40296d:	89 43 04             	mov    %eax,0x4(%rbx)
  402970:	4c 89 e0             	mov    %r12,%rax
  402973:	48 83 c4 08          	add    $0x8,%rsp
  402977:	5b                   	pop    %rbx
  402978:	5d                   	pop    %rbp
  402979:	41 5c                	pop    %r12
  40297b:	41 5d                	pop    %r13
  40297d:	c3                   	retq   
  40297e:	48 c7 c0 ff ff ff ff 	mov    $0xffffffffffffffff,%rax
  402985:	eb ec                	jmp    402973 <rio_read+0x73>
  402987:	b8 00 00 00 00       	mov    $0x0,%eax
  40298c:	eb e5                	jmp    402973 <rio_read+0x73>

000000000040298e <rio_readlineb>:
  40298e:	41 55                	push   %r13
  402990:	41 54                	push   %r12
  402992:	55                   	push   %rbp
  402993:	53                   	push   %rbx
  402994:	48 83 ec 18          	sub    $0x18,%rsp
  402998:	49 89 fd             	mov    %rdi,%r13
  40299b:	48 89 f5             	mov    %rsi,%rbp
  40299e:	49 89 d4             	mov    %rdx,%r12
  4029a1:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  4029a8:	00 00 
  4029aa:	48 89 44 24 08       	mov    %rax,0x8(%rsp)
  4029af:	31 c0                	xor    %eax,%eax
  4029b1:	bb 01 00 00 00       	mov    $0x1,%ebx
  4029b6:	eb 18                	jmp    4029d0 <rio_readlineb+0x42>
  4029b8:	85 c0                	test   %eax,%eax
  4029ba:	75 65                	jne    402a21 <rio_readlineb+0x93>
  4029bc:	48 83 fb 01          	cmp    $0x1,%rbx
  4029c0:	75 3d                	jne    4029ff <rio_readlineb+0x71>
  4029c2:	b8 00 00 00 00       	mov    $0x0,%eax
  4029c7:	eb 3d                	jmp    402a06 <rio_readlineb+0x78>
  4029c9:	48 83 c3 01          	add    $0x1,%rbx
  4029cd:	48 89 d5             	mov    %rdx,%rbp
  4029d0:	4c 39 e3             	cmp    %r12,%rbx
  4029d3:	73 2a                	jae    4029ff <rio_readlineb+0x71>
  4029d5:	48 8d 74 24 07       	lea    0x7(%rsp),%rsi
  4029da:	ba 01 00 00 00       	mov    $0x1,%edx
  4029df:	4c 89 ef             	mov    %r13,%rdi
  4029e2:	e8 19 ff ff ff       	callq  402900 <rio_read>
  4029e7:	83 f8 01             	cmp    $0x1,%eax
  4029ea:	75 cc                	jne    4029b8 <rio_readlineb+0x2a>
  4029ec:	48 8d 55 01          	lea    0x1(%rbp),%rdx
  4029f0:	0f b6 44 24 07       	movzbl 0x7(%rsp),%eax
  4029f5:	88 45 00             	mov    %al,0x0(%rbp)
  4029f8:	3c 0a                	cmp    $0xa,%al
  4029fa:	75 cd                	jne    4029c9 <rio_readlineb+0x3b>
  4029fc:	48 89 d5             	mov    %rdx,%rbp
  4029ff:	c6 45 00 00          	movb   $0x0,0x0(%rbp)
  402a03:	48 89 d8             	mov    %rbx,%rax
  402a06:	48 8b 54 24 08       	mov    0x8(%rsp),%rdx
  402a0b:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
  402a12:	00 00 
  402a14:	75 14                	jne    402a2a <rio_readlineb+0x9c>
  402a16:	48 83 c4 18          	add    $0x18,%rsp
  402a1a:	5b                   	pop    %rbx
  402a1b:	5d                   	pop    %rbp
  402a1c:	41 5c                	pop    %r12
  402a1e:	41 5d                	pop    %r13
  402a20:	c3                   	retq   
  402a21:	48 c7 c0 ff ff ff ff 	mov    $0xffffffffffffffff,%rax
  402a28:	eb dc                	jmp    402a06 <rio_readlineb+0x78>
  402a2a:	e8 b1 e8 ff ff       	callq  4012e0 <_init+0x2e0>

0000000000402a2f <urlencode>:
  402a2f:	41 54                	push   %r12
  402a31:	55                   	push   %rbp
  402a32:	53                   	push   %rbx
  402a33:	48 83 ec 10          	sub    $0x10,%rsp
  402a37:	48 89 fb             	mov    %rdi,%rbx
  402a3a:	48 89 f5             	mov    %rsi,%rbp
  402a3d:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  402a44:	00 00 
  402a46:	48 89 44 24 08       	mov    %rax,0x8(%rsp)
  402a4b:	31 c0                	xor    %eax,%eax
  402a4d:	e8 7e e8 ff ff       	callq  4012d0 <_init+0x2d0>
  402a52:	eb 0f                	jmp    402a63 <urlencode+0x34>
  402a54:	44 88 45 00          	mov    %r8b,0x0(%rbp)
  402a58:	48 8d 6d 01          	lea    0x1(%rbp),%rbp
  402a5c:	48 83 c3 01          	add    $0x1,%rbx
  402a60:	44 89 e0             	mov    %r12d,%eax
  402a63:	44 8d 60 ff          	lea    -0x1(%rax),%r12d
  402a67:	85 c0                	test   %eax,%eax
  402a69:	0f 84 a8 00 00 00    	je     402b17 <urlencode+0xe8>
  402a6f:	44 0f b6 03          	movzbl (%rbx),%r8d
  402a73:	41 80 f8 2a          	cmp    $0x2a,%r8b
  402a77:	0f 94 c0             	sete   %al
  402a7a:	41 80 f8 2d          	cmp    $0x2d,%r8b
  402a7e:	0f 94 c2             	sete   %dl
  402a81:	08 d0                	or     %dl,%al
  402a83:	75 cf                	jne    402a54 <urlencode+0x25>
  402a85:	41 80 f8 2e          	cmp    $0x2e,%r8b
  402a89:	74 c9                	je     402a54 <urlencode+0x25>
  402a8b:	41 80 f8 5f          	cmp    $0x5f,%r8b
  402a8f:	74 c3                	je     402a54 <urlencode+0x25>
  402a91:	41 8d 40 d0          	lea    -0x30(%r8),%eax
  402a95:	3c 09                	cmp    $0x9,%al
  402a97:	76 bb                	jbe    402a54 <urlencode+0x25>
  402a99:	41 8d 40 bf          	lea    -0x41(%r8),%eax
  402a9d:	3c 19                	cmp    $0x19,%al
  402a9f:	76 b3                	jbe    402a54 <urlencode+0x25>
  402aa1:	41 8d 40 9f          	lea    -0x61(%r8),%eax
  402aa5:	3c 19                	cmp    $0x19,%al
  402aa7:	76 ab                	jbe    402a54 <urlencode+0x25>
  402aa9:	41 80 f8 20          	cmp    $0x20,%r8b
  402aad:	74 56                	je     402b05 <urlencode+0xd6>
  402aaf:	41 8d 40 e0          	lea    -0x20(%r8),%eax
  402ab3:	3c 5f                	cmp    $0x5f,%al
  402ab5:	0f 96 c0             	setbe  %al
  402ab8:	41 80 f8 09          	cmp    $0x9,%r8b
  402abc:	0f 94 c2             	sete   %dl
  402abf:	08 d0                	or     %dl,%al
  402ac1:	74 4f                	je     402b12 <urlencode+0xe3>
  402ac3:	48 89 e7             	mov    %rsp,%rdi
  402ac6:	45 0f b6 c0          	movzbl %r8b,%r8d
  402aca:	48 8d 0d 62 1c 00 00 	lea    0x1c62(%rip),%rcx        # 404733 <_IO_stdin_used+0x733>
  402ad1:	ba 08 00 00 00       	mov    $0x8,%edx
  402ad6:	be 02 00 00 00       	mov    $0x2,%esi
  402adb:	b8 00 00 00 00       	mov    $0x0,%eax
  402ae0:	e8 8b e9 ff ff       	callq  401470 <_init+0x470>
  402ae5:	0f b6 04 24          	movzbl (%rsp),%eax
  402ae9:	88 45 00             	mov    %al,0x0(%rbp)
  402aec:	0f b6 44 24 01       	movzbl 0x1(%rsp),%eax
  402af1:	88 45 01             	mov    %al,0x1(%rbp)
  402af4:	0f b6 44 24 02       	movzbl 0x2(%rsp),%eax
  402af9:	88 45 02             	mov    %al,0x2(%rbp)
  402afc:	48 8d 6d 03          	lea    0x3(%rbp),%rbp
  402b00:	e9 57 ff ff ff       	jmpq   402a5c <urlencode+0x2d>
  402b05:	c6 45 00 2b          	movb   $0x2b,0x0(%rbp)
  402b09:	48 8d 6d 01          	lea    0x1(%rbp),%rbp
  402b0d:	e9 4a ff ff ff       	jmpq   402a5c <urlencode+0x2d>
  402b12:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  402b17:	48 8b 54 24 08       	mov    0x8(%rsp),%rdx
  402b1c:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
  402b23:	00 00 
  402b25:	75 09                	jne    402b30 <urlencode+0x101>
  402b27:	48 83 c4 10          	add    $0x10,%rsp
  402b2b:	5b                   	pop    %rbx
  402b2c:	5d                   	pop    %rbp
  402b2d:	41 5c                	pop    %r12
  402b2f:	c3                   	retq   
  402b30:	e8 ab e7 ff ff       	callq  4012e0 <_init+0x2e0>

0000000000402b35 <submitr>:
  402b35:	f3 0f 1e fa          	endbr64 
  402b39:	41 57                	push   %r15
  402b3b:	41 56                	push   %r14
  402b3d:	41 55                	push   %r13
  402b3f:	41 54                	push   %r12
  402b41:	55                   	push   %rbp
  402b42:	53                   	push   %rbx
  402b43:	4c 8d 9c 24 00 60 ff 	lea    -0xa000(%rsp),%r11
  402b4a:	ff 
  402b4b:	48 81 ec 00 10 00 00 	sub    $0x1000,%rsp
  402b52:	48 83 0c 24 00       	orq    $0x0,(%rsp)
  402b57:	4c 39 dc             	cmp    %r11,%rsp
  402b5a:	75 ef                	jne    402b4b <submitr+0x16>
  402b5c:	48 81 ec e8 00 00 00 	sub    $0xe8,%rsp
  402b63:	48 89 fd             	mov    %rdi,%rbp
  402b66:	41 89 f7             	mov    %esi,%r15d
  402b69:	48 89 54 24 08       	mov    %rdx,0x8(%rsp)
  402b6e:	48 89 4c 24 10       	mov    %rcx,0x10(%rsp)
  402b73:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
  402b78:	4d 89 cc             	mov    %r9,%r12
  402b7b:	4c 8b b4 24 20 a1 00 	mov    0xa120(%rsp),%r14
  402b82:	00 
  402b83:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  402b8a:	00 00 
  402b8c:	48 89 84 24 d8 a0 00 	mov    %rax,0xa0d8(%rsp)
  402b93:	00 
  402b94:	31 c0                	xor    %eax,%eax
  402b96:	c7 44 24 2c 00 00 00 	movl   $0x0,0x2c(%rsp)
  402b9d:	00 
  402b9e:	ba 00 00 00 00       	mov    $0x0,%edx
  402ba3:	be 01 00 00 00       	mov    $0x1,%esi
  402ba8:	bf 02 00 00 00       	mov    $0x2,%edi
  402bad:	e8 ce e8 ff ff       	callq  401480 <_init+0x480>
  402bb2:	85 c0                	test   %eax,%eax
  402bb4:	0f 88 6a 02 00 00    	js     402e24 <submitr+0x2ef>
  402bba:	89 c3                	mov    %eax,%ebx
  402bbc:	48 89 ef             	mov    %rbp,%rdi
  402bbf:	e8 8c e7 ff ff       	callq  401350 <_init+0x350>
  402bc4:	48 85 c0             	test   %rax,%rax
  402bc7:	0f 84 a3 02 00 00    	je     402e70 <submitr+0x33b>
  402bcd:	4c 8d 6c 24 30       	lea    0x30(%rsp),%r13
  402bd2:	66 0f ef c0          	pxor   %xmm0,%xmm0
  402bd6:	0f 29 44 24 30       	movaps %xmm0,0x30(%rsp)
  402bdb:	66 c7 44 24 30 02 00 	movw   $0x2,0x30(%rsp)
  402be2:	48 63 50 14          	movslq 0x14(%rax),%rdx
  402be6:	48 8b 40 18          	mov    0x18(%rax),%rax
  402bea:	48 8b 30             	mov    (%rax),%rsi
  402bed:	48 8d 7c 24 34       	lea    0x34(%rsp),%rdi
  402bf2:	b9 0c 00 00 00       	mov    $0xc,%ecx
  402bf7:	e8 64 e7 ff ff       	callq  401360 <_init+0x360>
  402bfc:	66 41 c1 c7 08       	rol    $0x8,%r15w
  402c01:	66 44 89 7c 24 32    	mov    %r15w,0x32(%rsp)
  402c07:	ba 10 00 00 00       	mov    $0x10,%edx
  402c0c:	4c 89 ee             	mov    %r13,%rsi
  402c0f:	89 df                	mov    %ebx,%edi
  402c11:	e8 2a e8 ff ff       	callq  401440 <_init+0x440>
  402c16:	85 c0                	test   %eax,%eax
  402c18:	0f 88 b6 02 00 00    	js     402ed4 <submitr+0x39f>
  402c1e:	4c 89 e7             	mov    %r12,%rdi
  402c21:	e8 aa e6 ff ff       	callq  4012d0 <_init+0x2d0>
  402c26:	49 89 c5             	mov    %rax,%r13
  402c29:	48 8b 7c 24 08       	mov    0x8(%rsp),%rdi
  402c2e:	e8 9d e6 ff ff       	callq  4012d0 <_init+0x2d0>
  402c33:	49 89 c7             	mov    %rax,%r15
  402c36:	48 8b 7c 24 10       	mov    0x10(%rsp),%rdi
  402c3b:	e8 90 e6 ff ff       	callq  4012d0 <_init+0x2d0>
  402c40:	49 01 c7             	add    %rax,%r15
  402c43:	48 8b 7c 24 18       	mov    0x18(%rsp),%rdi
  402c48:	e8 83 e6 ff ff       	callq  4012d0 <_init+0x2d0>
  402c4d:	49 01 c7             	add    %rax,%r15
  402c50:	4b 8d 44 6d 00       	lea    0x0(%r13,%r13,2),%rax
  402c55:	49 8d 84 07 80 00 00 	lea    0x80(%r15,%rax,1),%rax
  402c5c:	00 
  402c5d:	48 3d 00 20 00 00    	cmp    $0x2000,%rax
  402c63:	0f 87 c1 02 00 00    	ja     402f2a <submitr+0x3f5>
  402c69:	48 8d b4 24 50 20 00 	lea    0x2050(%rsp),%rsi
  402c70:	00 
  402c71:	b9 00 04 00 00       	mov    $0x400,%ecx
  402c76:	b8 00 00 00 00       	mov    $0x0,%eax
  402c7b:	48 89 f7             	mov    %rsi,%rdi
  402c7e:	f3 48 ab             	rep stos %rax,%es:(%rdi)
  402c81:	4c 89 e7             	mov    %r12,%rdi
  402c84:	e8 a6 fd ff ff       	callq  402a2f <urlencode>
  402c89:	85 c0                	test   %eax,%eax
  402c8b:	0f 88 0b 03 00 00    	js     402f9c <submitr+0x467>
  402c91:	4c 8d ac 24 50 80 00 	lea    0x8050(%rsp),%r13
  402c98:	00 
  402c99:	55                   	push   %rbp
  402c9a:	48 8d 84 24 58 20 00 	lea    0x2058(%rsp),%rax
  402ca1:	00 
  402ca2:	50                   	push   %rax
  402ca3:	4c 8b 4c 24 18       	mov    0x18(%rsp),%r9
  402ca8:	4c 8b 44 24 20       	mov    0x20(%rsp),%r8
  402cad:	48 8d 0d bc 17 00 00 	lea    0x17bc(%rip),%rcx        # 404470 <_IO_stdin_used+0x470>
  402cb4:	ba 80 20 00 00       	mov    $0x2080,%edx
  402cb9:	be 02 00 00 00       	mov    $0x2,%esi
  402cbe:	4c 89 ef             	mov    %r13,%rdi
  402cc1:	b8 00 00 00 00       	mov    $0x0,%eax
  402cc6:	e8 a5 e7 ff ff       	callq  401470 <_init+0x470>
  402ccb:	4c 89 ef             	mov    %r13,%rdi
  402cce:	e8 fd e5 ff ff       	callq  4012d0 <_init+0x2d0>
  402cd3:	48 89 c2             	mov    %rax,%rdx
  402cd6:	4c 89 ee             	mov    %r13,%rsi
  402cd9:	89 df                	mov    %ebx,%edi
  402cdb:	e8 c2 fb ff ff       	callq  4028a2 <rio_writen>
  402ce0:	48 83 c4 10          	add    $0x10,%rsp
  402ce4:	48 85 c0             	test   %rax,%rax
  402ce7:	0f 88 37 03 00 00    	js     403024 <submitr+0x4ef>
  402ced:	48 8d 6c 24 40       	lea    0x40(%rsp),%rbp
  402cf2:	89 de                	mov    %ebx,%esi
  402cf4:	48 89 ef             	mov    %rbp,%rdi
  402cf7:	e8 5e fb ff ff       	callq  40285a <rio_readinitb>
  402cfc:	48 8d b4 24 50 80 00 	lea    0x8050(%rsp),%rsi
  402d03:	00 
  402d04:	ba 00 20 00 00       	mov    $0x2000,%edx
  402d09:	48 89 ef             	mov    %rbp,%rdi
  402d0c:	e8 7d fc ff ff       	callq  40298e <rio_readlineb>
  402d11:	48 85 c0             	test   %rax,%rax
  402d14:	0f 8e 76 03 00 00    	jle    403090 <submitr+0x55b>
  402d1a:	48 8d 4c 24 2c       	lea    0x2c(%rsp),%rcx
  402d1f:	48 8d 94 24 50 40 00 	lea    0x4050(%rsp),%rdx
  402d26:	00 
  402d27:	48 8d bc 24 50 80 00 	lea    0x8050(%rsp),%rdi
  402d2e:	00 
  402d2f:	4c 8d 84 24 50 60 00 	lea    0x6050(%rsp),%r8
  402d36:	00 
  402d37:	48 8d 35 fc 19 00 00 	lea    0x19fc(%rip),%rsi        # 40473a <_IO_stdin_used+0x73a>
  402d3e:	b8 00 00 00 00       	mov    $0x0,%eax
  402d43:	e8 68 e6 ff ff       	callq  4013b0 <_init+0x3b0>
  402d48:	48 8d bc 24 50 80 00 	lea    0x8050(%rsp),%rdi
  402d4f:	00 
  402d50:	48 8d 35 fa 19 00 00 	lea    0x19fa(%rip),%rsi        # 404751 <_IO_stdin_used+0x751>
  402d57:	e8 d4 e5 ff ff       	callq  401330 <_init+0x330>
  402d5c:	85 c0                	test   %eax,%eax
  402d5e:	0f 84 ac 03 00 00    	je     403110 <submitr+0x5db>
  402d64:	48 8d b4 24 50 80 00 	lea    0x8050(%rsp),%rsi
  402d6b:	00 
  402d6c:	48 8d 7c 24 40       	lea    0x40(%rsp),%rdi
  402d71:	ba 00 20 00 00       	mov    $0x2000,%edx
  402d76:	e8 13 fc ff ff       	callq  40298e <rio_readlineb>
  402d7b:	48 85 c0             	test   %rax,%rax
  402d7e:	7f c8                	jg     402d48 <submitr+0x213>
  402d80:	48 b8 45 72 72 6f 72 	movabs $0x43203a726f727245,%rax
  402d87:	3a 20 43 
  402d8a:	48 ba 6c 69 65 6e 74 	movabs $0x6e7520746e65696c,%rdx
  402d91:	20 75 6e 
  402d94:	49 89 06             	mov    %rax,(%r14)
  402d97:	49 89 56 08          	mov    %rdx,0x8(%r14)
  402d9b:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  402da2:	74 6f 20 
  402da5:	48 ba 72 65 61 64 20 	movabs $0x6165682064616572,%rdx
  402dac:	68 65 61 
  402daf:	49 89 46 10          	mov    %rax,0x10(%r14)
  402db3:	49 89 56 18          	mov    %rdx,0x18(%r14)
  402db7:	48 b8 64 65 72 73 20 	movabs $0x6f72662073726564,%rax
  402dbe:	66 72 6f 
  402dc1:	48 ba 6d 20 74 68 65 	movabs $0x657220656874206d,%rdx
  402dc8:	20 72 65 
  402dcb:	49 89 46 20          	mov    %rax,0x20(%r14)
  402dcf:	49 89 56 28          	mov    %rdx,0x28(%r14)
  402dd3:	48 b8 65 20 72 65 73 	movabs $0x746c757365722065,%rax
  402dda:	75 6c 74 
  402ddd:	48 ba 20 73 65 72 76 	movabs $0x72657672657320,%rdx
  402de4:	65 72 00 
  402de7:	49 89 46 2c          	mov    %rax,0x2c(%r14)
  402deb:	49 89 56 34          	mov    %rdx,0x34(%r14)
  402def:	89 df                	mov    %ebx,%edi
  402df1:	e8 1a e5 ff ff       	callq  401310 <_init+0x310>
  402df6:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  402dfb:	48 8b 94 24 d8 a0 00 	mov    0xa0d8(%rsp),%rdx
  402e02:	00 
  402e03:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
  402e0a:	00 00 
  402e0c:	0f 85 4b 04 00 00    	jne    40325d <submitr+0x728>
  402e12:	48 81 c4 e8 a0 00 00 	add    $0xa0e8,%rsp
  402e19:	5b                   	pop    %rbx
  402e1a:	5d                   	pop    %rbp
  402e1b:	41 5c                	pop    %r12
  402e1d:	41 5d                	pop    %r13
  402e1f:	41 5e                	pop    %r14
  402e21:	41 5f                	pop    %r15
  402e23:	c3                   	retq   
  402e24:	48 b8 45 72 72 6f 72 	movabs $0x43203a726f727245,%rax
  402e2b:	3a 20 43 
  402e2e:	48 ba 6c 69 65 6e 74 	movabs $0x6e7520746e65696c,%rdx
  402e35:	20 75 6e 
  402e38:	49 89 06             	mov    %rax,(%r14)
  402e3b:	49 89 56 08          	mov    %rdx,0x8(%r14)
  402e3f:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  402e46:	74 6f 20 
  402e49:	48 ba 63 72 65 61 74 	movabs $0x7320657461657263,%rdx
  402e50:	65 20 73 
  402e53:	49 89 46 10          	mov    %rax,0x10(%r14)
  402e57:	49 89 56 18          	mov    %rdx,0x18(%r14)
  402e5b:	48 b8 20 73 6f 63 6b 	movabs $0x74656b636f7320,%rax
  402e62:	65 74 00 
  402e65:	49 89 46 1e          	mov    %rax,0x1e(%r14)
  402e69:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  402e6e:	eb 8b                	jmp    402dfb <submitr+0x2c6>
  402e70:	48 b8 45 72 72 6f 72 	movabs $0x44203a726f727245,%rax
  402e77:	3a 20 44 
  402e7a:	48 ba 4e 53 20 69 73 	movabs $0x6e7520736920534e,%rdx
  402e81:	20 75 6e 
  402e84:	49 89 06             	mov    %rax,(%r14)
  402e87:	49 89 56 08          	mov    %rdx,0x8(%r14)
  402e8b:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  402e92:	74 6f 20 
  402e95:	48 ba 72 65 73 6f 6c 	movabs $0x2065766c6f736572,%rdx
  402e9c:	76 65 20 
  402e9f:	49 89 46 10          	mov    %rax,0x10(%r14)
  402ea3:	49 89 56 18          	mov    %rdx,0x18(%r14)
  402ea7:	48 b8 20 73 65 72 76 	movabs $0x2072657672657320,%rax
  402eae:	65 72 20 
  402eb1:	48 ba 61 64 64 72 65 	movabs $0x73736572646461,%rdx
  402eb8:	73 73 00 
  402ebb:	49 89 46 1f          	mov    %rax,0x1f(%r14)
  402ebf:	49 89 56 27          	mov    %rdx,0x27(%r14)
  402ec3:	89 df                	mov    %ebx,%edi
  402ec5:	e8 46 e4 ff ff       	callq  401310 <_init+0x310>
  402eca:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  402ecf:	e9 27 ff ff ff       	jmpq   402dfb <submitr+0x2c6>
  402ed4:	48 b8 45 72 72 6f 72 	movabs $0x55203a726f727245,%rax
  402edb:	3a 20 55 
  402ede:	48 ba 6e 61 62 6c 65 	movabs $0x6f7420656c62616e,%rdx
  402ee5:	20 74 6f 
  402ee8:	49 89 06             	mov    %rax,(%r14)
  402eeb:	49 89 56 08          	mov    %rdx,0x8(%r14)
  402eef:	48 b8 20 63 6f 6e 6e 	movabs $0x7463656e6e6f6320,%rax
  402ef6:	65 63 74 
  402ef9:	48 ba 20 74 6f 20 74 	movabs $0x20656874206f7420,%rdx
  402f00:	68 65 20 
  402f03:	49 89 46 10          	mov    %rax,0x10(%r14)
  402f07:	49 89 56 18          	mov    %rdx,0x18(%r14)
  402f0b:	48 b8 20 73 65 72 76 	movabs $0x72657672657320,%rax
  402f12:	65 72 00 
  402f15:	49 89 46 1f          	mov    %rax,0x1f(%r14)
  402f19:	89 df                	mov    %ebx,%edi
  402f1b:	e8 f0 e3 ff ff       	callq  401310 <_init+0x310>
  402f20:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  402f25:	e9 d1 fe ff ff       	jmpq   402dfb <submitr+0x2c6>
  402f2a:	48 b8 45 72 72 6f 72 	movabs $0x52203a726f727245,%rax
  402f31:	3a 20 52 
  402f34:	48 ba 65 73 75 6c 74 	movabs $0x747320746c757365,%rdx
  402f3b:	20 73 74 
  402f3e:	49 89 06             	mov    %rax,(%r14)
  402f41:	49 89 56 08          	mov    %rdx,0x8(%r14)
  402f45:	48 b8 72 69 6e 67 20 	movabs $0x6f6f7420676e6972,%rax
  402f4c:	74 6f 6f 
  402f4f:	48 ba 20 6c 61 72 67 	movabs $0x202e656772616c20,%rdx
  402f56:	65 2e 20 
  402f59:	49 89 46 10          	mov    %rax,0x10(%r14)
  402f5d:	49 89 56 18          	mov    %rdx,0x18(%r14)
  402f61:	48 b8 49 6e 63 72 65 	movabs $0x6573616572636e49,%rax
  402f68:	61 73 65 
  402f6b:	48 ba 20 53 55 42 4d 	movabs $0x5254494d42555320,%rdx
  402f72:	49 54 52 
  402f75:	49 89 46 20          	mov    %rax,0x20(%r14)
  402f79:	49 89 56 28          	mov    %rdx,0x28(%r14)
  402f7d:	48 b8 5f 4d 41 58 42 	movabs $0x46554258414d5f,%rax
  402f84:	55 46 00 
  402f87:	49 89 46 30          	mov    %rax,0x30(%r14)
  402f8b:	89 df                	mov    %ebx,%edi
  402f8d:	e8 7e e3 ff ff       	callq  401310 <_init+0x310>
  402f92:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  402f97:	e9 5f fe ff ff       	jmpq   402dfb <submitr+0x2c6>
  402f9c:	48 b8 45 72 72 6f 72 	movabs $0x52203a726f727245,%rax
  402fa3:	3a 20 52 
  402fa6:	48 ba 65 73 75 6c 74 	movabs $0x747320746c757365,%rdx
  402fad:	20 73 74 
  402fb0:	49 89 06             	mov    %rax,(%r14)
  402fb3:	49 89 56 08          	mov    %rdx,0x8(%r14)
  402fb7:	48 b8 72 69 6e 67 20 	movabs $0x6e6f6320676e6972,%rax
  402fbe:	63 6f 6e 
  402fc1:	48 ba 74 61 69 6e 73 	movabs $0x6e6120736e696174,%rdx
  402fc8:	20 61 6e 
  402fcb:	49 89 46 10          	mov    %rax,0x10(%r14)
  402fcf:	49 89 56 18          	mov    %rdx,0x18(%r14)
  402fd3:	48 b8 20 69 6c 6c 65 	movabs $0x6c6167656c6c6920,%rax
  402fda:	67 61 6c 
  402fdd:	48 ba 20 6f 72 20 75 	movabs $0x72706e7520726f20,%rdx
  402fe4:	6e 70 72 
  402fe7:	49 89 46 20          	mov    %rax,0x20(%r14)
  402feb:	49 89 56 28          	mov    %rdx,0x28(%r14)
  402fef:	48 b8 69 6e 74 61 62 	movabs $0x20656c6261746e69,%rax
  402ff6:	6c 65 20 
  402ff9:	48 ba 63 68 61 72 61 	movabs $0x6574636172616863,%rdx
  403000:	63 74 65 
  403003:	49 89 46 30          	mov    %rax,0x30(%r14)
  403007:	49 89 56 38          	mov    %rdx,0x38(%r14)
  40300b:	41 c7 46 3f 65 72 2e 	movl   $0x2e7265,0x3f(%r14)
  403012:	00 
  403013:	89 df                	mov    %ebx,%edi
  403015:	e8 f6 e2 ff ff       	callq  401310 <_init+0x310>
  40301a:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  40301f:	e9 d7 fd ff ff       	jmpq   402dfb <submitr+0x2c6>
  403024:	48 b8 45 72 72 6f 72 	movabs $0x43203a726f727245,%rax
  40302b:	3a 20 43 
  40302e:	48 ba 6c 69 65 6e 74 	movabs $0x6e7520746e65696c,%rdx
  403035:	20 75 6e 
  403038:	49 89 06             	mov    %rax,(%r14)
  40303b:	49 89 56 08          	mov    %rdx,0x8(%r14)
  40303f:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  403046:	74 6f 20 
  403049:	48 ba 77 72 69 74 65 	movabs $0x6f74206574697277,%rdx
  403050:	20 74 6f 
  403053:	49 89 46 10          	mov    %rax,0x10(%r14)
  403057:	49 89 56 18          	mov    %rdx,0x18(%r14)
  40305b:	48 b8 20 74 68 65 20 	movabs $0x7365722065687420,%rax
  403062:	72 65 73 
  403065:	48 ba 75 6c 74 20 73 	movabs $0x7672657320746c75,%rdx
  40306c:	65 72 76 
  40306f:	49 89 46 20          	mov    %rax,0x20(%r14)
  403073:	49 89 56 28          	mov    %rdx,0x28(%r14)
  403077:	41 c7 46 2f 76 65 72 	movl   $0x726576,0x2f(%r14)
  40307e:	00 
  40307f:	89 df                	mov    %ebx,%edi
  403081:	e8 8a e2 ff ff       	callq  401310 <_init+0x310>
  403086:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  40308b:	e9 6b fd ff ff       	jmpq   402dfb <submitr+0x2c6>
  403090:	48 b8 45 72 72 6f 72 	movabs $0x43203a726f727245,%rax
  403097:	3a 20 43 
  40309a:	48 ba 6c 69 65 6e 74 	movabs $0x6e7520746e65696c,%rdx
  4030a1:	20 75 6e 
  4030a4:	49 89 06             	mov    %rax,(%r14)
  4030a7:	49 89 56 08          	mov    %rdx,0x8(%r14)
  4030ab:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  4030b2:	74 6f 20 
  4030b5:	48 ba 72 65 61 64 20 	movabs $0x7269662064616572,%rdx
  4030bc:	66 69 72 
  4030bf:	49 89 46 10          	mov    %rax,0x10(%r14)
  4030c3:	49 89 56 18          	mov    %rdx,0x18(%r14)
  4030c7:	48 b8 73 74 20 68 65 	movabs $0x6564616568207473,%rax
  4030ce:	61 64 65 
  4030d1:	48 ba 72 20 66 72 6f 	movabs $0x72206d6f72662072,%rdx
  4030d8:	6d 20 72 
  4030db:	49 89 46 20          	mov    %rax,0x20(%r14)
  4030df:	49 89 56 28          	mov    %rdx,0x28(%r14)
  4030e3:	48 b8 6d 20 72 65 73 	movabs $0x746c75736572206d,%rax
  4030ea:	75 6c 74 
  4030ed:	48 ba 20 73 65 72 76 	movabs $0x72657672657320,%rdx
  4030f4:	65 72 00 
  4030f7:	49 89 46 2d          	mov    %rax,0x2d(%r14)
  4030fb:	49 89 56 35          	mov    %rdx,0x35(%r14)
  4030ff:	89 df                	mov    %ebx,%edi
  403101:	e8 0a e2 ff ff       	callq  401310 <_init+0x310>
  403106:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  40310b:	e9 eb fc ff ff       	jmpq   402dfb <submitr+0x2c6>
  403110:	48 8d b4 24 50 80 00 	lea    0x8050(%rsp),%rsi
  403117:	00 
  403118:	48 8d 7c 24 40       	lea    0x40(%rsp),%rdi
  40311d:	ba 00 20 00 00       	mov    $0x2000,%edx
  403122:	e8 67 f8 ff ff       	callq  40298e <rio_readlineb>
  403127:	48 85 c0             	test   %rax,%rax
  40312a:	7e 78                	jle    4031a4 <submitr+0x66f>
  40312c:	44 8b 44 24 2c       	mov    0x2c(%rsp),%r8d
  403131:	41 81 f8 c8 00 00 00 	cmp    $0xc8,%r8d
  403138:	0f 85 e6 00 00 00    	jne    403224 <submitr+0x6ef>
  40313e:	48 8d b4 24 50 80 00 	lea    0x8050(%rsp),%rsi
  403145:	00 
  403146:	4c 89 f7             	mov    %r14,%rdi
  403149:	e8 52 e1 ff ff       	callq  4012a0 <_init+0x2a0>
  40314e:	89 df                	mov    %ebx,%edi
  403150:	e8 bb e1 ff ff       	callq  401310 <_init+0x310>
  403155:	48 8d 35 ef 15 00 00 	lea    0x15ef(%rip),%rsi        # 40474b <_IO_stdin_used+0x74b>
  40315c:	4c 89 f7             	mov    %r14,%rdi
  40315f:	e8 cc e1 ff ff       	callq  401330 <_init+0x330>
  403164:	85 c0                	test   %eax,%eax
  403166:	0f 84 8f fc ff ff    	je     402dfb <submitr+0x2c6>
  40316c:	48 8d 35 dc 15 00 00 	lea    0x15dc(%rip),%rsi        # 40474f <_IO_stdin_used+0x74f>
  403173:	4c 89 f7             	mov    %r14,%rdi
  403176:	e8 b5 e1 ff ff       	callq  401330 <_init+0x330>
  40317b:	85 c0                	test   %eax,%eax
  40317d:	0f 84 78 fc ff ff    	je     402dfb <submitr+0x2c6>
  403183:	48 8d 35 ca 15 00 00 	lea    0x15ca(%rip),%rsi        # 404754 <_IO_stdin_used+0x754>
  40318a:	4c 89 f7             	mov    %r14,%rdi
  40318d:	e8 9e e1 ff ff       	callq  401330 <_init+0x330>
  403192:	85 c0                	test   %eax,%eax
  403194:	0f 84 61 fc ff ff    	je     402dfb <submitr+0x2c6>
  40319a:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  40319f:	e9 57 fc ff ff       	jmpq   402dfb <submitr+0x2c6>
  4031a4:	48 b8 45 72 72 6f 72 	movabs $0x43203a726f727245,%rax
  4031ab:	3a 20 43 
  4031ae:	48 ba 6c 69 65 6e 74 	movabs $0x6e7520746e65696c,%rdx
  4031b5:	20 75 6e 
  4031b8:	49 89 06             	mov    %rax,(%r14)
  4031bb:	49 89 56 08          	mov    %rdx,0x8(%r14)
  4031bf:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  4031c6:	74 6f 20 
  4031c9:	48 ba 72 65 61 64 20 	movabs $0x6174732064616572,%rdx
  4031d0:	73 74 61 
  4031d3:	49 89 46 10          	mov    %rax,0x10(%r14)
  4031d7:	49 89 56 18          	mov    %rdx,0x18(%r14)
  4031db:	48 b8 74 75 73 20 6d 	movabs $0x7373656d20737574,%rax
  4031e2:	65 73 73 
  4031e5:	48 ba 61 67 65 20 66 	movabs $0x6d6f726620656761,%rdx
  4031ec:	72 6f 6d 
  4031ef:	49 89 46 20          	mov    %rax,0x20(%r14)
  4031f3:	49 89 56 28          	mov    %rdx,0x28(%r14)
  4031f7:	48 b8 6d 20 72 65 73 	movabs $0x746c75736572206d,%rax
  4031fe:	75 6c 74 
  403201:	48 ba 20 73 65 72 76 	movabs $0x72657672657320,%rdx
  403208:	65 72 00 
  40320b:	49 89 46 2f          	mov    %rax,0x2f(%r14)
  40320f:	49 89 56 37          	mov    %rdx,0x37(%r14)
  403213:	89 df                	mov    %ebx,%edi
  403215:	e8 f6 e0 ff ff       	callq  401310 <_init+0x310>
  40321a:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  40321f:	e9 d7 fb ff ff       	jmpq   402dfb <submitr+0x2c6>
  403224:	4c 8d 8c 24 50 60 00 	lea    0x6050(%rsp),%r9
  40322b:	00 
  40322c:	48 8d 0d 7d 12 00 00 	lea    0x127d(%rip),%rcx        # 4044b0 <_IO_stdin_used+0x4b0>
  403233:	48 c7 c2 ff ff ff ff 	mov    $0xffffffffffffffff,%rdx
  40323a:	be 02 00 00 00       	mov    $0x2,%esi
  40323f:	4c 89 f7             	mov    %r14,%rdi
  403242:	b8 00 00 00 00       	mov    $0x0,%eax
  403247:	e8 24 e2 ff ff       	callq  401470 <_init+0x470>
  40324c:	89 df                	mov    %ebx,%edi
  40324e:	e8 bd e0 ff ff       	callq  401310 <_init+0x310>
  403253:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  403258:	e9 9e fb ff ff       	jmpq   402dfb <submitr+0x2c6>
  40325d:	e8 7e e0 ff ff       	callq  4012e0 <_init+0x2e0>

0000000000403262 <init_timeout>:
  403262:	f3 0f 1e fa          	endbr64 
  403266:	85 ff                	test   %edi,%edi
  403268:	74 26                	je     403290 <init_timeout+0x2e>
  40326a:	53                   	push   %rbx
  40326b:	89 fb                	mov    %edi,%ebx
  40326d:	78 1a                	js     403289 <init_timeout+0x27>
  40326f:	48 8d 35 f6 f5 ff ff 	lea    -0xa0a(%rip),%rsi        # 40286c <sigalrm_handler>
  403276:	bf 0e 00 00 00       	mov    $0xe,%edi
  40327b:	e8 c0 e0 ff ff       	callq  401340 <_init+0x340>
  403280:	89 df                	mov    %ebx,%edi
  403282:	e8 79 e0 ff ff       	callq  401300 <_init+0x300>
  403287:	5b                   	pop    %rbx
  403288:	c3                   	retq   
  403289:	bb 00 00 00 00       	mov    $0x0,%ebx
  40328e:	eb df                	jmp    40326f <init_timeout+0xd>
  403290:	c3                   	retq   

0000000000403291 <init_driver>:
  403291:	f3 0f 1e fa          	endbr64 
  403295:	41 54                	push   %r12
  403297:	55                   	push   %rbp
  403298:	53                   	push   %rbx
  403299:	48 83 ec 20          	sub    $0x20,%rsp
  40329d:	48 89 fd             	mov    %rdi,%rbp
  4032a0:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  4032a7:	00 00 
  4032a9:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
  4032ae:	31 c0                	xor    %eax,%eax
  4032b0:	be 01 00 00 00       	mov    $0x1,%esi
  4032b5:	bf 0d 00 00 00       	mov    $0xd,%edi
  4032ba:	e8 81 e0 ff ff       	callq  401340 <_init+0x340>
  4032bf:	be 01 00 00 00       	mov    $0x1,%esi
  4032c4:	bf 1d 00 00 00       	mov    $0x1d,%edi
  4032c9:	e8 72 e0 ff ff       	callq  401340 <_init+0x340>
  4032ce:	be 01 00 00 00       	mov    $0x1,%esi
  4032d3:	bf 1d 00 00 00       	mov    $0x1d,%edi
  4032d8:	e8 63 e0 ff ff       	callq  401340 <_init+0x340>
  4032dd:	ba 00 00 00 00       	mov    $0x0,%edx
  4032e2:	be 01 00 00 00       	mov    $0x1,%esi
  4032e7:	bf 02 00 00 00       	mov    $0x2,%edi
  4032ec:	e8 8f e1 ff ff       	callq  401480 <_init+0x480>
  4032f1:	85 c0                	test   %eax,%eax
  4032f3:	0f 88 93 00 00 00    	js     40338c <init_driver+0xfb>
  4032f9:	89 c3                	mov    %eax,%ebx
  4032fb:	48 8d 3d 55 14 00 00 	lea    0x1455(%rip),%rdi        # 404757 <_IO_stdin_used+0x757>
  403302:	e8 49 e0 ff ff       	callq  401350 <_init+0x350>
  403307:	48 85 c0             	test   %rax,%rax
  40330a:	0f 84 c9 00 00 00    	je     4033d9 <init_driver+0x148>
  403310:	49 89 e4             	mov    %rsp,%r12
  403313:	66 0f ef c0          	pxor   %xmm0,%xmm0
  403317:	0f 29 04 24          	movaps %xmm0,(%rsp)
  40331b:	66 c7 04 24 02 00    	movw   $0x2,(%rsp)
  403321:	48 63 50 14          	movslq 0x14(%rax),%rdx
  403325:	48 8b 40 18          	mov    0x18(%rax),%rax
  403329:	48 8b 30             	mov    (%rax),%rsi
  40332c:	48 8d 7c 24 04       	lea    0x4(%rsp),%rdi
  403331:	b9 0c 00 00 00       	mov    $0xc,%ecx
  403336:	e8 25 e0 ff ff       	callq  401360 <_init+0x360>
  40333b:	66 c7 44 24 02 3c 9a 	movw   $0x9a3c,0x2(%rsp)
  403342:	ba 10 00 00 00       	mov    $0x10,%edx
  403347:	4c 89 e6             	mov    %r12,%rsi
  40334a:	89 df                	mov    %ebx,%edi
  40334c:	e8 ef e0 ff ff       	callq  401440 <_init+0x440>
  403351:	85 c0                	test   %eax,%eax
  403353:	0f 88 e5 00 00 00    	js     40343e <init_driver+0x1ad>
  403359:	89 df                	mov    %ebx,%edi
  40335b:	e8 b0 df ff ff       	callq  401310 <_init+0x310>
  403360:	66 c7 45 00 4f 4b    	movw   $0x4b4f,0x0(%rbp)
  403366:	c6 45 02 00          	movb   $0x0,0x2(%rbp)
  40336a:	b8 00 00 00 00       	mov    $0x0,%eax
  40336f:	48 8b 54 24 18       	mov    0x18(%rsp),%rdx
  403374:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
  40337b:	00 00 
  40337d:	0f 85 35 01 00 00    	jne    4034b8 <init_driver+0x227>
  403383:	48 83 c4 20          	add    $0x20,%rsp
  403387:	5b                   	pop    %rbx
  403388:	5d                   	pop    %rbp
  403389:	41 5c                	pop    %r12
  40338b:	c3                   	retq   
  40338c:	48 b8 45 72 72 6f 72 	movabs $0x43203a726f727245,%rax
  403393:	3a 20 43 
  403396:	48 ba 6c 69 65 6e 74 	movabs $0x6e7520746e65696c,%rdx
  40339d:	20 75 6e 
  4033a0:	48 89 45 00          	mov    %rax,0x0(%rbp)
  4033a4:	48 89 55 08          	mov    %rdx,0x8(%rbp)
  4033a8:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  4033af:	74 6f 20 
  4033b2:	48 ba 63 72 65 61 74 	movabs $0x7320657461657263,%rdx
  4033b9:	65 20 73 
  4033bc:	48 89 45 10          	mov    %rax,0x10(%rbp)
  4033c0:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  4033c4:	48 b8 20 73 6f 63 6b 	movabs $0x74656b636f7320,%rax
  4033cb:	65 74 00 
  4033ce:	48 89 45 1e          	mov    %rax,0x1e(%rbp)
  4033d2:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  4033d7:	eb 96                	jmp    40336f <init_driver+0xde>
  4033d9:	48 b8 45 72 72 6f 72 	movabs $0x44203a726f727245,%rax
  4033e0:	3a 20 44 
  4033e3:	48 ba 4e 53 20 69 73 	movabs $0x6e7520736920534e,%rdx
  4033ea:	20 75 6e 
  4033ed:	48 89 45 00          	mov    %rax,0x0(%rbp)
  4033f1:	48 89 55 08          	mov    %rdx,0x8(%rbp)
  4033f5:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  4033fc:	74 6f 20 
  4033ff:	48 ba 72 65 73 6f 6c 	movabs $0x2065766c6f736572,%rdx
  403406:	76 65 20 
  403409:	48 89 45 10          	mov    %rax,0x10(%rbp)
  40340d:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  403411:	48 b8 20 73 65 72 76 	movabs $0x2072657672657320,%rax
  403418:	65 72 20 
  40341b:	48 ba 61 64 64 72 65 	movabs $0x73736572646461,%rdx
  403422:	73 73 00 
  403425:	48 89 45 1f          	mov    %rax,0x1f(%rbp)
  403429:	48 89 55 27          	mov    %rdx,0x27(%rbp)
  40342d:	89 df                	mov    %ebx,%edi
  40342f:	e8 dc de ff ff       	callq  401310 <_init+0x310>
  403434:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  403439:	e9 31 ff ff ff       	jmpq   40336f <init_driver+0xde>
  40343e:	48 b8 63 68 61 6e 67 	movabs $0x656d65676e616863,%rax
  403445:	65 6d 65 
  403448:	48 ba 2e 79 6f 75 72 	movabs $0x68637372756f792e,%rdx
  40344f:	73 63 68 
  403452:	48 89 45 00          	mov    %rax,0x0(%rbp)
  403456:	48 89 55 08          	mov    %rdx,0x8(%rbp)
  40345a:	48 b8 6f 6f 6c 2e 65 	movabs $0x7564652e6c6f6f,%rax
  403461:	64 75 00 
  403464:	48 89 45 10          	mov    %rax,0x10(%rbp)
  403468:	48 b8 45 72 72 6f 72 	movabs $0x55203a726f727245,%rax
  40346f:	3a 20 55 
  403472:	48 ba 6e 61 62 6c 65 	movabs $0x6f7420656c62616e,%rdx
  403479:	20 74 6f 
  40347c:	48 89 45 00          	mov    %rax,0x0(%rbp)
  403480:	48 89 55 08          	mov    %rdx,0x8(%rbp)
  403484:	48 b8 20 63 6f 6e 6e 	movabs $0x7463656e6e6f6320,%rax
  40348b:	65 63 74 
  40348e:	48 ba 20 74 6f 20 73 	movabs $0x76726573206f7420,%rdx
  403495:	65 72 76 
  403498:	48 89 45 10          	mov    %rax,0x10(%rbp)
  40349c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  4034a0:	c7 45 1f 76 65 72 00 	movl   $0x726576,0x1f(%rbp)
  4034a7:	89 df                	mov    %ebx,%edi
  4034a9:	e8 62 de ff ff       	callq  401310 <_init+0x310>
  4034ae:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  4034b3:	e9 b7 fe ff ff       	jmpq   40336f <init_driver+0xde>
  4034b8:	e8 23 de ff ff       	callq  4012e0 <_init+0x2e0>

00000000004034bd <driver_post>:
  4034bd:	f3 0f 1e fa          	endbr64 
  4034c1:	53                   	push   %rbx
  4034c2:	4c 89 cb             	mov    %r9,%rbx
  4034c5:	45 85 c0             	test   %r8d,%r8d
  4034c8:	75 18                	jne    4034e2 <driver_post+0x25>
  4034ca:	48 85 ff             	test   %rdi,%rdi
  4034cd:	74 05                	je     4034d4 <driver_post+0x17>
  4034cf:	80 3f 00             	cmpb   $0x0,(%rdi)
  4034d2:	75 37                	jne    40350b <driver_post+0x4e>
  4034d4:	66 c7 03 4f 4b       	movw   $0x4b4f,(%rbx)
  4034d9:	c6 43 02 00          	movb   $0x0,0x2(%rbx)
  4034dd:	44 89 c0             	mov    %r8d,%eax
  4034e0:	5b                   	pop    %rbx
  4034e1:	c3                   	retq   
  4034e2:	48 89 ca             	mov    %rcx,%rdx
  4034e5:	48 8d 35 83 12 00 00 	lea    0x1283(%rip),%rsi        # 40476f <_IO_stdin_used+0x76f>
  4034ec:	bf 02 00 00 00       	mov    $0x2,%edi
  4034f1:	b8 00 00 00 00       	mov    $0x0,%eax
  4034f6:	e8 d5 de ff ff       	callq  4013d0 <_init+0x3d0>
  4034fb:	66 c7 03 4f 4b       	movw   $0x4b4f,(%rbx)
  403500:	c6 43 02 00          	movb   $0x0,0x2(%rbx)
  403504:	b8 00 00 00 00       	mov    $0x0,%eax
  403509:	eb d5                	jmp    4034e0 <driver_post+0x23>
  40350b:	48 83 ec 08          	sub    $0x8,%rsp
  40350f:	41 51                	push   %r9
  403511:	49 89 c9             	mov    %rcx,%r9
  403514:	49 89 d0             	mov    %rdx,%r8
  403517:	48 89 f9             	mov    %rdi,%rcx
  40351a:	48 89 f2             	mov    %rsi,%rdx
  40351d:	be 9a 3c 00 00       	mov    $0x3c9a,%esi
  403522:	48 8d 3d 2e 12 00 00 	lea    0x122e(%rip),%rdi        # 404757 <_IO_stdin_used+0x757>
  403529:	e8 07 f6 ff ff       	callq  402b35 <submitr>
  40352e:	48 83 c4 10          	add    $0x10,%rsp
  403532:	eb ac                	jmp    4034e0 <driver_post+0x23>

0000000000403534 <check>:
  403534:	f3 0f 1e fa          	endbr64 
  403538:	89 f8                	mov    %edi,%eax
  40353a:	c1 e8 1c             	shr    $0x1c,%eax
  40353d:	74 1d                	je     40355c <check+0x28>
  40353f:	b9 00 00 00 00       	mov    $0x0,%ecx
  403544:	83 f9 1f             	cmp    $0x1f,%ecx
  403547:	7f 0d                	jg     403556 <check+0x22>
  403549:	89 f8                	mov    %edi,%eax
  40354b:	d3 e8                	shr    %cl,%eax
  40354d:	3c 0a                	cmp    $0xa,%al
  40354f:	74 11                	je     403562 <check+0x2e>
  403551:	83 c1 08             	add    $0x8,%ecx
  403554:	eb ee                	jmp    403544 <check+0x10>
  403556:	b8 01 00 00 00       	mov    $0x1,%eax
  40355b:	c3                   	retq   
  40355c:	b8 00 00 00 00       	mov    $0x0,%eax
  403561:	c3                   	retq   
  403562:	b8 00 00 00 00       	mov    $0x0,%eax
  403567:	c3                   	retq   

0000000000403568 <gencookie>:
  403568:	f3 0f 1e fa          	endbr64 
  40356c:	53                   	push   %rbx
  40356d:	83 c7 01             	add    $0x1,%edi
  403570:	e8 0b dd ff ff       	callq  401280 <_init+0x280>
  403575:	e8 26 de ff ff       	callq  4013a0 <_init+0x3a0>
  40357a:	89 c3                	mov    %eax,%ebx
  40357c:	89 c7                	mov    %eax,%edi
  40357e:	e8 b1 ff ff ff       	callq  403534 <check>
  403583:	85 c0                	test   %eax,%eax
  403585:	74 ee                	je     403575 <gencookie+0xd>
  403587:	89 d8                	mov    %ebx,%eax
  403589:	5b                   	pop    %rbx
  40358a:	c3                   	retq   

Disassembly of section .fini:

000000000040358c <_fini>:
  40358c:	f3 0f 1e fa          	endbr64 
  403590:	48 83 ec 08          	sub    $0x8,%rsp
  403594:	48 83 c4 08          	add    $0x8,%rsp
  403598:	c3                   	retq   
