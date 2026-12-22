Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797951942;
	b=v1yfb9FACa0VY1BZ/FuW47TUJ7Sk4RKnZePHEnuEpBWOJh48EWsCRHDgiw9ezvaDlMf/
	 Sjapli4NqdkL33hFolfB8ql0X7zt/JyDKehE9YuyiECU3DxA9V+qqaSAbG8ib29WcbVj4
	 BH6UP0o/nbSU+G1FAREX+UcBN5g1WsVex2q8/F9pHpQKDI/pPn3IJSwLO+gMS4mBsgSu5
	 af3vp3dfsMPBouUv7k/Ai3nTss8BRNkOMYqwOvI9bBDdfAsJTq1Kg7Tp55Nky9YPoHDHR
	 I6XqMPcwo5PboOPg/DvRIdC9h6OzyONnwUvdcf8rJAVD7OQCGh3hZ3avMZdQV70UCVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=p82YXM5PsQLIyKwT+j3dPHErUNXyv1gXTpifcLCSHxg=;
	b=N37z92m5nqN3zwtHRlWaWxmaAMZuiMVcbbR7JblxiAVPvY6s4TLdNgqoH16OWMy5mmjk
	 hWlN9yFqOrBeT4s96T+kvUyjnm72BU3wS6QEMbdVhuuAvbbLxBVuE+1+ZDpPkhl56qRug
	 7//QnKw6HkZ3xESkxvgpjlk5hlI8rcAm5T7LcsUtsXnD7CeThve4/eG6AeI9ZtIgUb8vZ
	 xTFlxVmHFNRadyU838lQwuKocY1T5h3tEBrYV8kQT6AZ7CIZdDDJXyfVSe6XtcyZSVHtg
	 6pHvfetKEyUJjsKI/gD/O7UpdvTPoFJNLP/5w38bouAbYLXefPqdkB3MjU2eXhI638w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D7bKYwiF;
	arc=fail smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0056C606A685
	for <linux-sctp@vger.kernel.org>; Tue, 22 Dec 2026 15:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0056C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D7bKYwiF
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b90929cf7bso2208857b3.1
        for <linux-sctp@vger.kernel.org>; Tue, 22 Dec 2026 07:05:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797951941; cv=none;
        d=google.com; s=arc-20260327;
        b=UcM6Y6ZSAlgQzpHLvR3o6/MhDYX/45tkNpZXbRo6yGpom+rr37PIj3o7cIFccZRLfC
         Q6Ia2B8oLmSdBeiP9Yimo3zgYaxvXuZVyj9YK2rlCmcjnDbDHSEFNztVZL99wVrwOLRf
         3MLvuZgSoEvOkpzWkb51/XE/mtbkQb2bZlK9WkIDGWi1TKMtuBPPE+BP0qE8BQ+fpxVN
         gYvTfUpQggJO7oPIbQXfRpNqDw1Qug4cgogHjiURIBhvlpOKtSAaGtXZVOF+FCC8Gkwm
         RHGvTekW/nNHqbG87xN77MfpTld7Aq8kCUyQ/CX5MgbkPuS9a2NDuFKNuvoh/kL8YVMb
         EvpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=p82YXM5PsQLIyKwT+j3dPHErUNXyv1gXTpifcLCSHxg=;
        fh=mJ/5+SW1+uuF9Q24wfnC4jMOqgN1FDY4RRIIA0T+0Vo=;
        b=VLJ1X5zy4050F8o9R2XK5uf17eVKKa8F6dYXVoket478pJgRIk/qncWuIhvC6Dh2CX
         ig+Bja4bQXTErjxU72WOs98EAV68BLy3pdWGrBrMct0CIuw7mJCNZlgtWp7zjyY6WYHI
         blG3dvCDz+lrvqWSW1Q14igKC9PEwGm0RxIRLoQ0ZuexdP8IPSJ6aR/OpYroMiKvpeRY
         yhdFLgYrEH9ApPy8Mt6wAc8Kvths6nDeyHvTZyieTJZZR89kS5GvZwTmqAoOUTgldYoU
         ICiOU6NOk4kqPac8frFBf5tc1Ko0ES7C9fJa/H6aVfv6JAFl1pI5xjArIvcw30aZIJv4
         hVAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797951941; x=1798556741; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p82YXM5PsQLIyKwT+j3dPHErUNXyv1gXTpifcLCSHxg=;
        b=D7bKYwiFRgEx0VawvOPfX1z26PPO83Uexa8rIGD8eG3V3AvvsCgNlEaavSToJWaHCo
         6J0Q1Svt4pyCuVfhc3kxwdggssWfvnfAlXj6qgpfDt08v2FF2NnPY+mL0JVVdKx+B7bE
         6G93k+uaL1pqF34mW17q7xq/RLZMoyhW2C/Jr50GzaceQtJq1L+C9e+5e4J2WrfyLUTn
         6MwsSS7jAw3WtfqDqSXL0XDDR9cEdimRL8fp7ankhL/lQwqjo+Zxu8h4da7qCTOZno/E
         8FR4Gf/DfiLlPozAu/GjEU/nu0h4zOsGwNrVep74NDhIMevlYrvmat4uHNQm/YTkJlze
         UN0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951941; x=1798556741;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p82YXM5PsQLIyKwT+j3dPHErUNXyv1gXTpifcLCSHxg=;
        b=cyVHaYK9nj5FUbjDGC/3kUP8LG92Vxlrg/ZSuvI77CSedPujq/q4l52z3ZBhAzo6M3
         gvpApKlquEfNYOyB4oGm9rNmarmQOVVLfhE7yZt2U/0ahEW+hBmOpal4RmnkzT/jnFkF
         3H0F4iDucwD9EyPUhdLgcl5R05TTkB2SwAAmD+DYJazyX/6gbA0id+OmlUF9ScHpLCYR
         sWopzzH+kXyYBnehAoz767XweV7owoF7PdnP/tfWFHwVHPhxnrCn+3OqcH9bmp3C8KFm
         bUZ/deUEjSmQJgWZTaKoKKJDq8mytSRXrb3Y/zcncPjS+8VDBb6WwDkopzYiIz2pblCX
         ZwgQ==
X-Forwarded-Encrypted: i=1; AL+hErFAFrqpfMRnkRW2CtXGEetJAVgqujkzFd++6LCoZZsSUOVotkaO1r9eQ+bo3jx7EGBgc8t3fmRKQ8UP@vger.kernel.org
X-Gm-Message-State: AB4q+uEZm70Z/sgkbqvJXm1OzpIOB4Rxqgd8kjo0db4fZcj+R01YrcLa
	tOaFUnP9fETMrwGd8NuTb2FDSjM92Sd7peOE9xgZHcPF2cUQYuQav1pejKou+G//QXtrTsP3JFS
	0OA6EoNFz2NcONUtUaubz82DPUA8DBU8=
X-Gm-Gg: AZFdTZd1Q7u1g7XyD8VsZDnColXJOn0U0FcADFDiRS9kHAqHNMMdXzXpN2UrYn4oItQ
	YO49HGS3gw5G7CzsExj+toxrx3LXuK6KbpajYOGPrjZcAwOuthuBVseZ11tKtqf56gguQ3LjqTM
	4yzGISzUEV5vg5W3eMDw5qynoJ1ZpH+cMmG3RV94Yjlo/haz7ltNHKuycBSGszesvfzNfrs3ow9
	ccV3vPwfs4svG+U8qolKDti50/9LbB8wQsMN+dq8Um/ayW2bln+PF+2Fo13DvWympABOC/k5nOZ
	Y+Plcnb228PCiccabGos4q4TeAXwzEqvYK+Qdn1p7u11AQ1FaJVuNz/NzGf2q8QvLLyKy7JU58y
	7Vv1KWYWRYAg4/fEBRsRlTryiKZe1a0cVSrt4GpLEFPoEa8GDjj2JwKc/gtyTYEZsOZ9b/aDegK
	+KqhOHPg==
X-Received: by 2002:a05:690c:c112:b0:8b2:9c73:95aa with SMTP id
 00721157ae682-8b919324369mr5317827b3.68.1797951940637; Tue, 22 Dec 2026
 07:05:40 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044738.3926117-1-l1za0.sec@gmail.com> <179765572588.382735.10520326073756202851@kernel.org>
 <CAAwbnpfQzH6Xt2M31xgR9D2fqYTUE4a9yrnUrpwoqj-VorW7+w@mail.gmail.com> <CAAwbnpeMNGC8B67=j4xaMrDmHxn1b0s-ja_XRnFrZzh5shtqEQ@mail.gmail.com>
In-Reply-To: <CAAwbnpeMNGC8B67=j4xaMrDmHxn1b0s-ja_XRnFrZzh5shtqEQ@mail.gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Tue, 22 Dec 2026 23:05:28 +0800
X-Gm-Features: Aa3M54ozAJrEbiQIXdm6PgOsM3iapcAfK75a55R40xiQF3d9jUT8vmrD2gRSVco
Message-ID: <CAAwbnpejydtZgYkKNpxHGv-YTJRKcYwrQCgQKNtU2UL+nsFAdg@mail.gmail.com>
Subject: Re: [PATCH] sctp: include the last complete chunk header in OOTB scan
To: netdev-bot+sinfo@kernel.org
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 3:25=E2=80=AFPM Li Zao <l1za0.sec@gmail.com> wrote:
>
> On Sat, Dec 19, 2026 at 5:17=E2=80=AFPM Li Zao <l1za0.sec@gmail.com> wrot=
e:
> >
> > On Sat, Dec 19, 2026 at 12:48=E2=80=AFPM <netdev-bot+sinfo@kernel.org> =
wrote:
> > >
> > > Hi!
> > >
> > > This is an automated message. This series looks like a fix, but its
> > > commit messages seem to be missing some information:
> > >
> > >  - How the issue was discovered, e.g. hit in production, hit during
> > >    development, syzbot report, manual code inspection, LLM or static
> > >    analysis tool scan.
> > >
> > >  - Whether the issue was actually triggered, or is only theoretical
> > >    (e.g. found by LLM and not proven at runtime). If it was triggered
> > >    please include the symptoms, like the stack trace or kernel messag=
es.
> > >
> > > Please do not repost the series just to address the above. Instead,
> > > reply to this email with the missing information, so that reviewers
> > > can take it into account.
> > >
> > > *IMPORTANT*: If you do repost (for other reasons) - please include
> > > the relevant info in the cover letter or commit messages.
> > > --
> > > The evaluation is done by an LLM so it may be wrong, if you think
> > > that is the case please reply and explain.
> >
> > Hi,
> >
> > The issue was identified by a tool developed by our research group.
> > The tool combines static analysis with LLM-based analysis to identify
> > potential bugs in Linux kernel drivers.
> >
> > These issues were identified through analysis only and have not been
> > triggered or reproduced at runtime. Therefore, we do not have runtime
> > symptoms or corresponding kernel logs to report.
> >
> > Best regards,
> > Haocheng, Yihe
>
> Please hold off on applying this patch for now. I need to properly reprod=
uce
> and verify the issue before resending it.
>
> Sorry for the inconvenience.

Hi,

Since there are no code changes, I'm following up in this thread with
the runtime
validation results and a complete reproducer.

Testing:

Validated on Linux 7.4.0-rc7 at commit 9e74372f2d5d53703018ea93805f0f331539=
9193
in a fresh x86-64 QEMU TCG guest (q35, 512 MiB, 2 vCPUs, no NIC, disk or ho=
st
share). The kernel was built from x86-64 defconfig with CONFIG_IP_SCTP enab=
led.

The reproducer uses a static init that creates an AF_INET/SOCK_RAW/IPPROTO_=
SCTP
socket and sends hand-crafted SCTP packets over loopback with valid
CRC32c checksums.
No SCTP socket is bound to the destination port, so the packets reach
sctp_sf_ootb()
through the control-socket endpoint without an association (CLOSED state).

A HEARTBEAT-only control packet received ABORT (chunk type 6) both
before and after
the patch. For a HEARTBEAT followed by a final four-byte SHUTDOWN ACK
header, the
unpatched kernel returned ABORT on five fresh boots, while the patched
kernel returned
SHUTDOWN COMPLETE (type 14), with the T bit set and the request's
verification tag
echoed, on ten fresh boots. For a HEARTBEAT followed by a final
four-byte COOKIE ACK
header, the unpatched kernel returned ABORT, while the patched kernel
silently discarded
the packet without replying within 500 ms.

The reply chunk type, flags, length and verification tag were recorded
from the raw socket.
All fifteen boots completed with QEMU_EXIT=3D0, without any WARNING,
BUG, Oops or panic.

This exercises the actual guest SCTP receive path at packet level over
loopback. It does not
involve a remote peer or an established association.


Reproduce:

To reproduce, build Linux 7.4.0-rc7 at commit
9e74372f2d5d53703018ea93805f0f3315399193
with CONFIG_IP_SCTP enabled, run bash build.sh to generate the
initramfs, and then boot the
kernel with bash run-qemu.sh build/arch/x86/boot/bzImage run.log.

The expected result is SC_RESULT=3DABORT_ON_TRAILING_ACK without the patch =
and
SC_RESULT=3DSHUTDOWN_COMPLETE_AND_SILENT_COOKIE_ACK with the patch. The
reproducer also verifies the actual reply chunk fields rather than
relying on the result string alone.

The full reproducer and the build/run helper scripts are attached below:

=3D=3D=3D sctp_ootb_probe.c =3D=3D=3D
#define _GNU_SOURCE
#include <arpa/inet.h>
#include <errno.h>
#include <endian.h>
#include <net/if.h>
#include <netinet/in.h>
#include <stdint.h>
#include <stdio.h>
#include <stdarg.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/reboot.h>
#include <sys/socket.h>
#include <sys/syscall.h>
#include <sys/time.h>
#include <unistd.h>

#ifndef IPPROTO_SCTP
#define IPPROTO_SCTP 132
#endif

#define DEST_PORT 40000
#define SRC_PORT_CTRL 45000
#define SRC_PORT_SA 45001
#define SRC_PORT_CA 45002
#define REQ_VTAG 0xa1b2c3d4U

#define SCTP_CID_HEARTBEAT 4
#define SCTP_CID_ABORT 6
#define SCTP_CID_SHUTDOWN_ACK 8
#define SCTP_CID_COOKIE_ACK 11
#define SCTP_CID_SHUTDOWN_COMPLETE 14
#define SCTP_CHUNK_HAS_BIT 0x01

struct sctphdr_local {
uint16_t source;
uint16_t dest;
uint32_t vtag;
uint32_t checksum;
} __attribute__((packed));

struct chunkhdr_local {
uint8_t type;
uint8_t flags;
uint16_t length;
} __attribute__((packed));

struct obs {
int got;
unsigned int type;
unsigned int flags;
unsigned int length;
uint32_t vtag;
};

static int say(const char *fmt, ...)
{
char b[512];
va_list ap;
int n;

va_start(ap, fmt);
n =3D vsnprintf(b, sizeof(b), fmt, ap);
va_end(ap);
if (n > 0)
(void)write(STDOUT_FILENO, b, n < (int)sizeof(b) ? n : (int)sizeof(b));
return n;
}

static uint32_t crc32c(const void *data, size_t len)
{
const unsigned char *p =3D data;
uint32_t crc =3D 0xffffffffU;
size_t i;
int j;

for (i =3D 0; i < len; i++) {
crc ^=3D p[i];
for (j =3D 0; j < 8; j++)
crc =3D (crc >> 1) ^
     (0x82f63b78U & (0U - (crc & 1U)));
}
return ~crc;
}

static int lo_up(void)
{
int s =3D socket(AF_INET, SOCK_DGRAM, 0);
struct ifreq ifr;
int rc;

if (s < 0)
return -1;
memset(&ifr, 0, sizeof(ifr));
strncpy(ifr.ifr_name, "lo", IFNAMSIZ - 1);
if (ioctl(s, SIOCGIFFLAGS, &ifr) < 0) {
close(s);
return -1;
}
ifr.ifr_flags |=3D IFF_UP | IFF_RUNNING;
rc =3D ioctl(s, SIOCSIFFLAGS, &ifr);
close(s);
return rc;
}

/* Build an SCTP packet. Each chunk is just a 4-byte header. */
static size_t build_packet(unsigned char *buf, uint16_t sport, int second_t=
ype)
{
struct sctphdr_local *sh =3D (struct sctphdr_local *)buf;
struct chunkhdr_local *ch =3D (struct chunkhdr_local *)(buf + 12);
size_t len =3D 12 + 4;

memset(buf, 0, 64);
sh->source =3D htons(sport);
sh->dest =3D htons(DEST_PORT);
sh->vtag =3D htonl(REQ_VTAG);
sh->checksum =3D 0;

ch[0].type =3D SCTP_CID_HEARTBEAT;
ch[0].flags =3D 0;
ch[0].length =3D htons(4);

if (second_type !=3D 0) {
ch[1].type =3D (uint8_t)second_type;
ch[1].flags =3D 0;
ch[1].length =3D htons(4);
len +=3D 4;
}
sh->checksum =3D htole32(crc32c(buf, len));
return len;
}

/* Wait for a reply to a particular request port pair; return 1 and fill o.=
 */
static int get_reply(int fd, uint16_t sport, int timeout_ms, struct obs *o)
{
unsigned char buf[2048];
struct timeval tv;

memset(o, 0, sizeof(*o));
tv.tv_sec =3D timeout_ms / 1000;
tv.tv_usec =3D (timeout_ms % 1000) * 1000;
(void)setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &tv, sizeof(tv));

for (;;) {
ssize_t n =3D recv(fd, buf, sizeof(buf), 0);
struct sctphdr_local *sh;
struct chunkhdr_local *ch;
int l4 =3D 0;

if (n < 0) {
if (errno =3D=3D EINTR)
continue;
return 0;
}
if (n >=3D 20 && (buf[0] >> 4) =3D=3D 4)
l4 =3D (buf[0] & 0x0f) * 4;
if (n < l4 + 16)
continue;
sh =3D (struct sctphdr_local *)(buf + l4);
if (ntohs(sh->source) !=3D DEST_PORT ||
   ntohs(sh->dest) !=3D sport)
continue;
ch =3D (struct chunkhdr_local *)(buf + l4 + 12);
o->got =3D 1;
o->type =3D ch->type;
o->flags =3D ch->flags;
o->length =3D ntohs(ch->length);
o->vtag =3D ntohl(sh->vtag);
return 1;
}
}

int main(void)
{
int fd;
int rc;
struct sockaddr_in dst;
unsigned char pkt[64];
size_t plen;
struct obs ctrl, sa, ca;
int ctrl_ok, sa_abort, sa_complete, ca_abort, ca_silent;
const char *result;

say("SC_BEGIN reproducer=3Dsctp-ootb-last-chunk\n");
rc =3D lo_up();
say("SC_LOOPBACK rc=3D%d errno=3D%d\n", rc, rc < 0 ? errno : 0);
if (rc < 0)
goto out;

fd =3D socket(AF_INET, SOCK_RAW, IPPROTO_SCTP);
say("SC_RAW fd=3D%d errno=3D%d\n", fd, fd < 0 ? errno : 0);
if (fd < 0)
goto out;

memset(&dst, 0, sizeof(dst));
dst.sin_family =3D AF_INET;
dst.sin_port =3D htons(DEST_PORT);
dst.sin_addr.s_addr =3D htonl(INADDR_LOOPBACK);

/* Control: a lone HEARTBEAT is a valid OOTB packet that should get an
* ABORT regardless of the loop-bound fix. */
plen =3D build_packet(pkt, SRC_PORT_CTRL, 0);
rc =3D sendto(fd, pkt, plen, 0, (struct sockaddr *)&dst, sizeof(dst));
say("SC_SEND kind=3Dheartbeat-only port=3D%u len=3D%zu rc=3D%d errno=3D%d\n=
",
   SRC_PORT_CTRL, plen, rc, rc < 0 ? errno : 0);
(void)get_reply(fd, SRC_PORT_CTRL, 500, &ctrl);
say("SC_CONTROL got=3D%d type=3D%u flags=3D0x%02x len=3D%u vtag=3D0x%08x\n"=
,
   ctrl.got, ctrl.type, ctrl.flags, ctrl.length, ctrl.vtag);

/* Target 1: last complete chunk is the 4-byte SHUTDOWN ACK.
* Unfixed: it is skipped, so the OOTB fallback sends ABORT (6).
* Fixed: the scan sees it and sends SHUTDOWN COMPLETE (14). */
plen =3D build_packet(pkt, SRC_PORT_SA, SCTP_CID_SHUTDOWN_ACK);
rc =3D sendto(fd, pkt, plen, 0, (struct sockaddr *)&dst, sizeof(dst));
say("SC_SEND kind=3Dheartbeat-shutdown_ack port=3D%u len=3D%zu rc=3D%d errn=
o=3D%d\n",
   SRC_PORT_SA, plen, rc, rc < 0 ? errno : 0);
(void)get_reply(fd, SRC_PORT_SA, 500, &sa);
say("SC_TARGET_SHUTDOWN got=3D%d type=3D%u flags=3D0x%02x len=3D%u vtag=3D0=
x%08x\n",
   sa.got, sa.type, sa.flags, sa.length, sa.vtag);

/* Target 2: last complete chunk is the 4-byte COOKIE ACK.
* Unfixed: OOTB fallback sends ABORT (6).
* Fixed: it is recognized and the packet is silently discarded. */
plen =3D build_packet(pkt, SRC_PORT_CA, SCTP_CID_COOKIE_ACK);
rc =3D sendto(fd, pkt, plen, 0, (struct sockaddr *)&dst, sizeof(dst));
say("SC_SEND kind=3Dheartbeat-cookie_ack port=3D%u len=3D%zu rc=3D%d errno=
=3D%d\n",
   SRC_PORT_CA, plen, rc, rc < 0 ? errno : 0);
(void)get_reply(fd, SRC_PORT_CA, 500, &ca);
say("SC_TARGET_COOKIE got=3D%d type=3D%u flags=3D0x%02x len=3D%u vtag=3D0x%=
08x\n",
   ca.got, ca.type, ca.flags, ca.length, ca.vtag);

ctrl_ok =3D ctrl.got && ctrl.type =3D=3D SCTP_CID_ABORT && ctrl.length =3D=
=3D 4 &&
         ctrl.vtag =3D=3D REQ_VTAG;
sa_abort =3D sa.got && sa.type =3D=3D SCTP_CID_ABORT && sa.length =3D=3D 4 =
&&
  sa.vtag =3D=3D REQ_VTAG;
sa_complete =3D sa.got && sa.type =3D=3D SCTP_CID_SHUTDOWN_COMPLETE &&
     sa.length =3D=3D 4 && (sa.flags & SCTP_CHUNK_HAS_BIT) &&
     sa.vtag =3D=3D REQ_VTAG;
ca_abort =3D ca.got && ca.type =3D=3D SCTP_CID_ABORT && ca.length =3D=3D 4 =
&&
  ca.vtag =3D=3D REQ_VTAG;
ca_silent =3D !ca.got;

if (ctrl_ok && sa_abort && ca_abort)
result =3D "ABORT_ON_TRAILING_ACK";
else if (ctrl_ok && sa_complete && ca_silent)
result =3D "SHUTDOWN_COMPLETE_AND_SILENT_COOKIE_ACK";
else
result =3D "UNEXPECTED";

say("SC_RESULT=3D%s ctrl_abort=3D%d shutdown_ack_abort=3D%d "
   "shutdown_ack_complete=3D%d cookie_ack_abort=3D%d cookie_ack_silent=3D%d=
\n",
   result, ctrl_ok, sa_abort, sa_complete, ca_abort, ca_silent);
close(fd);
out:
say("SC_END\n");
say("SC_EXIT\n");
sleep(1);
sync();
(void)syscall(SYS_reboot, 0xfee1dead, 672274793, 0x4321fedc, NULL);
for (;;)
pause();
return 0;
}

=3D=3D=3D build.sh =3D=3D=3D
#!/usr/bin/env bash
set -euo pipefail
here=3D$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
out=3D"$here/artifacts"
mkdir -p "$out"
gcc -static -O2 -Wall -Wextra -Werror -o "$out/init" "$here/sctp_ootb_probe=
.c"
sha256sum "$out/init" "$here/sctp_ootb_probe.c"
file "$out/init"
root=3D"$out/initramfs-root"
rm -rf "$root"
mkdir -p "$root"
cp "$out/init" "$root/init"
chmod 0755 "$root/init"
find "$root" -exec touch -h -d @0 {} +
(
cd "$root"
find . -print0 | LC_ALL=3DC sort -z | cpio --null -o --format=3Dnewc --owne=
r=3D0:0
) | gzip -n -9 > "$out/initramfs.cpio.gz"
sha256sum "$out/initramfs.cpio.gz"
gzip -t "$out/initramfs.cpio.gz"
find "$root" -type f -printf '%P %s\n' | LC_ALL=3DC sort >
"$out/initramfs-files.txt"
cat "$out/initramfs-files.txt"

=3D=3D=3D run-qemu.sh =3D=3D=3D
#!/usr/bin/env bash
set -uo pipefail
here=3D$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
kernel=3D${1:?missing bzImage}
log=3D${2:?missing output log}
extra=3D${3:-}
limit=3D${QEMU_TIMEOUT_SECONDS:-60}
mkdir -p "$(dirname -- "$log")"
test -r "$kernel"
test -r "$here/artifacts/initramfs.cpio.gz"
set +e
timeout --foreground --signal=3DTERM --kill-after=3D2s "${limit}s" \
qemu-system-x86_64 \
-machine q35 -accel tcg -cpu max -m 512M -smp 2 \
-kernel "$kernel" -initrd "$here/artifacts/initramfs.cpio.gz" \
-append "console=3DttyS0 rdinit=3D/init panic=3D1 loglevel=3D7 $extra" \
-display none -serial stdio -monitor none -no-reboot -nic none \
</dev/null >"$log" 2>&1
rc=3D$?
set -e
printf 'QEMU_EXIT=3D%s\n' "$rc" | tee -a "$log"
exit "$rc"
