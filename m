Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796093073;
	b=GyLobxQl7gucP5s0sGe9w0siG/Xn7xLer8palryTERqo9+IhsAw41lJIVnHCV2EmHfFi
	 IXuiMR4WGeodoDr18bspHikbzBhgS/nZFkzgTwYwof6Pz19uC6EUKc3UTAymRMMpliT2h
	 mw8eFCXal3IQ7mSNVl7M39vE0V0TL+m6poSrYjwWtEZdIGIHbS6sYd/U8X/8k3jZMwVj4
	 2TG+0syaPl6JBLXCHYAmzLYPLCAxYHttty9GkeTIwnfsuMfrlzYIOnD/kB6AYZZ+DDFtB
	 WQMp1gPnM5E3iT3VpR8c+XKOcos8/cxR8jIeNlQbGn+GC5l7kQwmiuuBHjXdA1Vc/rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=a0JpcHIEfOFbXRpRSjKllhV8mPUYk38xoen/bmJCX6Q=;
	b=Qh67X3GRSLNiva0JaWwwda1wO9nCP3dHl9CBDp2BEGLvOTxk5KOgRlq45OILcBRHbExH
	 qq0yIsVLdTCCtmVjrtFalPKnGbhjlZIDDEoTLttfCkioZtoMj9KEsq/icY4VFkvBK7aqJ
	 jkpg36ZiL2NTPYUoDn1Rfvgp195+Gev1YwhWivdnJrkVxQyWSnceKMnuqBnpzQC3pyF+w
	 gZw7SwPilp03U6wRF8VHzuZFxaN9yWQKMnMgZaiXBuozXht5i0w1FLAFWM4HP6WHYNfIQ
	 spg9KGdDIS+pEw8vkTbPA2b3S49izE2dC0aIu5SNfazgpnpw0lSsWJGLwl+0vC3HgUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHUZKKv8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44BD8606A33E
	for <linux-sctp@vger.kernel.org>; Tue,  1 Dec 2026 02:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44BD8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHUZKKv8
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8a06e79e152so5405687b3a.0
        for <linux-sctp@vger.kernel.org>; Mon, 30 Nov 2026 18:44:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796093071; cv=none;
        d=google.com; s=arc-20260327;
        b=nq8bP2M4UX1Ax0yhTo8NBds9SHgOI2P3b1pPl5cxv++nrtMa0Cffnc4otshjulwVQM
         ci8uiXU/upm7V+8fzuwj5h090KmJ2+2gppyLGbsoklFoSxXRNXtArhqBR2PywJX3Ntyc
         vQL++msUbs/lbz06O7a7g/TUz1NZpsRnMK0eFiCemlwd8u34eH2TrdzvIjUN1+YaUy/C
         8KWZr28WXTT4C9Cxd7Y7wFuyWGVbjr6JApI69/qXQBwJEkIti2NolKL7PDD9ZuoVJimO
         7LuHiKyRyswr2sT7Z1E4rAXmbO2I4Z0SjVejHoyFDB3WQ74qeA/Khyj67jA8I7grphFp
         APaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=a0JpcHIEfOFbXRpRSjKllhV8mPUYk38xoen/bmJCX6Q=;
        fh=gV+ANHuT9CkVmMLJeKNqnl+Tv7P/tIn2DCyn3RrRXO8=;
        b=sm6EnYSE0DpcaHYETw4UhWqTcMx6IvE1zwYT1YiUFINU8flN1KHvvpMLqLzALcO9ee
         86JJwUu9xCZSqiL0scxpjWkVnIMaM5VTt5WP01uKFtuExo60AwKDiRM095/beUpZ7j2n
         Dvpv+4IoDr8AGKOQPdHWtEgF6O5tKRQpSPwYLKOm4SZwta3Qe5wkE2IWMjWIoZaZfnZ2
         Y3z6BuQCH1bPMLUWQyfgTCDP8WEYP/ITSK9gsMw3gzjFvXThLG1VRLRIgYgbe+yGbWsu
         +hQfvTQhxEBuMMlR1TpvYPfuxxiS3WqHInHxIMr0GwIxr5Lsz80eUN8xbJ3zpZYWsjeR
         4o/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796093071; x=1796697871; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a0JpcHIEfOFbXRpRSjKllhV8mPUYk38xoen/bmJCX6Q=;
        b=ZHUZKKv848f3JLk4R5CWcJSKKqV3X17NJ8pkxUxuoKjYk7+I0/VEYDuA1A4qs4W3EG
         VwcKqELMnwFQ8YOxADdBt1eI0Bsht8oGp75y5c2pmmpFRj7htefc8N5Z4OrSaDiVBna8
         W4e+vlL0YniJ5rqoafzFex4ZxERGYiI/VhP/6BxNqvC/78yRsyuWdkrsh+Zjg2M4vuCN
         5pKoyQMfNl38kAyD4KDIqM8r0KQMcAvl/Jbv2fW7uN1ap2Kpr6fdLgzX6tsUS6e6c5Jm
         3EhYVmuqJi43/u6/nuRUH2Hr/ZNfNgC7d8YeuhKhF+mWuMNJ1M+UMrgmIRzRG8yJzqq+
         p8bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093071; x=1796697871;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a0JpcHIEfOFbXRpRSjKllhV8mPUYk38xoen/bmJCX6Q=;
        b=Q5UPX1u7DgKaCmPFgGrvwEad983pgEh36E6tvWpZSH77de8wHU3lNHFC/5oOrco8CH
         qrIoQPOgemci1IW5lFumbzegXGiLAhxvUmm91hpWUf9t9CpYGcpI9r44//0mQJcYsiXT
         S3PB9GhTQNKKmC+TzAuL5uHDk4LB9OnlkCI3WVBgnZzvWn36Eiyj2TcB+yjjcxYznEth
         pOOtkMt3wQRO1UYeybJpEU0N07TiD5/+jJp0POtFPj+JcUa8pW29WPe8XIz2wRiZFG2v
         cP3YkOEp58nmhcCwb1qm9R++HLAeYEPzwLq2JRt4LzvhuARfezZRWQ/uaTJy8jXZDBSd
         DbXA==
X-Forwarded-Encrypted: i=1; AL+hErGN0COTYL28NQE3zHFEkNxDQZPFLcVC+LOKQBMjF1g/G8dz2X6xIH41GsxvoJyfUFRUZJqsWj4HGis0@vger.kernel.org
X-Gm-Message-State: APuU4Z8qWEeP+8Ji5tzU0gY5vY1vMhbPm2bZSOBS7ds5/oXPg9i5mi78
	1OhTZsvM4lqp0z9TZqq3qB7yHCvRgzVkflo3nsz3JxWnkG5VuPxCfiAU3umcRvnf2dWw93NtXdM
	gSIwBW3ZqYMYthDVh/O12D2dr3BajWGI=
X-Gm-Gg: AZFdTZdiNb8GhYM9w5JkrNHxLUDiRfX/zLBsK569uubslQU3bIb7s9Vm2aUkWrIJ9wH
	rnJsrVu8FFuZVKQEGtbUQ22PMUdbb/EFurWwnkvLK56xLYfSIdLKY+DRt1CZ8WtI4+MkYhpcEWN
	UfQhop6RcGdeSl/UZCjX6JI7IxSZ0qeRQkON9iPpT4eb7qbuTM+HMpktqdDqbs+3ufIgKJK0bIQ
	8isz5Jz+/0Q3UoOEvhEAZJ6+UYZYlj1xJZSX9h43g7cqpOMS5htYZaoCdQGUrpHURo9CZvpGH2A
	ps2gPxNdTSMN2l9fExEMxsFJwzVBhYsAGsgiZAeyy3pH3vQOsX/hkH0VmWl34uWD6A//ZvdnyRP
	xT5wJYIApjuwfeX7hggNAgAqIJFsGJsGeYPBFTpKZOuiI8lTFKnLLpVceKA4RKm4ZLX9eUVN4L3
	xA9lgAbl1vr0mdKWCAvIJd4e87D8qzcglyRqXpbKYJ1cGFkHmt2CPSWTQ=
X-Received: by 2002:a05:6a00:4207:b0:88d:8074:1a7f with SMTP id
 d2e1a72fcca58-8c87bac53d5mr29443553b3a.12.1796093071562; Mon, 30 Nov 2026
 18:44:31 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130022102.31794-1-zhaoxinyuan24@mails.ucas.ac.cn>
In-Reply-To: <20261130022102.31794-1-zhaoxinyuan24@mails.ucas.ac.cn>
From: Xin Long <lucien.xin@gmail.com>
Date: Mon, 30 Nov 2026 21:44:19 -0500
X-Gm-Features: Aa3M54oDVfHCiBHAdVLquq9gYDjernPv5hSSIHz1VJ8kAku29NRbY1YJ-4a7Jnk
Message-ID: <CADvbK_cvH4Jn1B2G6HG1Eur5po75j2Y9dG9D65BYwpOfZE6VZQ@mail.gmail.com>
Subject: Re: [BUG] sctp: WARNING in skb_trim() on partially pulled SCTP GSO skb
To: Xinyuan Zhao <zhaoxinyuan24@mails.ucas.ac.cn>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 9:21=E2=80=AFPM Xinyuan Zhao
<zhaoxinyuan24@mails.ucas.ac.cn> wrote:
>
> Hi Marcelo, Xin, and netdev maintainers,
>
> While fuzzing Linux 7.4.0-rc3 (upstream commit 4405c18) on x86_64 with
> syzkaller, we hit a reproducible WARNING in skb_trim()
> (include/linux/skbuff.h:3346, WARN_ON(skb_is_nonlinear(skb))) called from
> sctp_ulpevent_make_rcvmsg() (net/sctp/ulpevent.c:728). We verified both
> torvalds/linux master (7.4.0-rc4) and linux-next, and the affected code
> paths remain unchanged.
>
> Summary / Root Cause Analysis
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
>
> An SCTP GSO skb whose "cover letter" head_skb has been partially pulled
> (e.g., by a TC/TCX ingress eBPF program calling bpf_skb_pull_data())
> bypasses both skb_linearize() in sctp_rcv() and the frag_list switch in
> sctp_inq_pop(), resulting in a nonlinear skb reaching skb_trim():
>
> 1. In sctp_rcv() (net/sctp/input.c:101, 120):
>
>      bool is_gso =3D skb_is_gso(skb) && skb_is_gso_sctp(skb);
>      ...
>      if (((!is_gso || skb_cloned(skb)) && skb_linearize(skb)) ||
>          !pskb_may_pull(skb, sizeof(struct sctphdr)))
>              goto discard_it;
>
>    When is_gso is true and the skb is not cloned, sctp_rcv() skips
>    skb_linearize(skb), leaving skb_shinfo(skb)->frag_list attached.
>
> 2. In sctp_inq_pop() (net/sctp/inqueue.c:167-184):
>
>      if (skb_is_gso(chunk->skb) && skb_is_gso_sctp(chunk->skb)) {
>              if (skb_shinfo(chunk->skb)->frag_list)
>                      chunk->head_skb =3D chunk->skb;
>
>              /* skbs with "cover letter" */
>              if (chunk->head_skb && chunk->skb->data_len =3D=3D chunk->sk=
b->len) {
>                      ...
>                      chunk->skb =3D skb_shinfo(chunk->skb)->frag_list;
>              }
>      }
>
>    This assumes a GSO head_skb ("cover letter") always has zero linear
>    payload bytes remaining (data_len =3D=3D len) after pulling IP and SCT=
P
>    headers. However, if an ingress hook (such as a TC/TCX BPF program
>    calling bpf_skb_pull_data(skb, 2048)) pulls bytes from frag_list[0]
>    into head_skb's linear area beforehand, head_skb ends up with
>    0 < data_len < len. Consequently, data_len =3D=3D len is false, and
>    chunk->skb remains the nonlinear head_skb.
>
> 3. sctp_inq_pop() parses the first DATA chunk from head_skb and passes
>    this nonlinear chunk->skb to sctp_ulpevent_make_rcvmsg()
>    (net/sctp/ulpevent.c:728):
>
>      skb_trim(skb, chunk->chunk_end - padding - skb->data);
>
>    Because skb_is_nonlinear(skb) is true, __skb_set_length()
>    (include/linux/skbuff.h:3346) triggers WARN_ON(skb_is_nonlinear(skb))
>    and returns early without trimming skb->len, leaving the cloned skb
>    untrimmed when queued to the socket receive queue (and crashing
>    systems running with panic_on_warn=3D1).
>
> Possible Fix
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> In sctp_rcv(), if an SCTP GSO skb has linear payload data alongside
> frag_list (or cannot be treated as a clean "cover letter" skb where
> skb->data_len =3D=3D skb->len after pulling the SCTP header), linearize o=
r
> segment it before queuing; alternatively, handle nonlinear skbs safely
> before calling skb_trim() in sctp_ulpevent_make_rcvmsg() (e.g., via
> pskb_trim() or ensuring chunk->skb is linear).
>
> Reproducer
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> A standalone ~100-line C reproducer (attaching a 4-insn SCHED_CLS program
> calling bpf_skb_pull_data(skb, 2048) to lo via BPF_TCX_INGRESS and
> sending an SCTP GSO message over loopback) deterministically triggers the
> WARNING immediately on a clean, untainted kernel:
>
>   https://gist.github.com/ilidanZtormrage/3ac261e41d217e2ce1d3880a7ac22ba=
d
>
> Crash Report (from clean standalone reproducer on 7.4.0-rc3)
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> ------------[ cut here ]------------
> skb_is_nonlinear(skb)
> WARNING: include/linux/skbuff.h:3346 at skb_trim+0x153/0x170, CPU#1: tcx_=
tmp/9402
> Modules linked in:
> CPU: 1 UID: 0 PID: 9402 Comm: tcx_tmp Not tainted 7.4.0-rc3 #1 PREEMPT(fu=
ll)
> Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.16.3-0-=
ga6ed6b701f0a-prebuilt.qemu.org 04/01/2014
> RIP: 0010:skb_trim+0x153/0x170
> Code: 5b 5d 41 5c e9 fe 77 15 f8 e8 99 1f 8f f8 e9 fb fe ff ff e8 8f 1f 8=
f f8 e9 40 ff ff ff e8 75 20 8f f8 eb d6 e8 de 77 15 f8 90 <0f> 0b 90 e9 ef=
 fe ff ff e8 a0 1f 8f f8 e9 62 ff ff ff e8 96 1f 8f
> RSP: 0018:ffffc90010bbf2b0 EFLAGS: 00010293
> RAX: 0000000000000000 RBX: ffff888023baa8c0 RCX: 0000000000000000
> RDX: ffff8880262f2640 RSI: ffffffff89b0c4f2 RDI: 0000000000000005
> RBP: 00000000000003b4 R08: 0000000000000000 R09: 000000000000038e
> R10: ffff888028ec2ee3 R11: 0000001801060478 R12: 000000000000038e
> R13: ffff888028ec24a8 R14: ffff88804d8de550 R15: 00000000000003c4
> FS:  000000002c490380(0000) GS:ffff8880e9262000(0000) knlGS:0000000000000=
000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: 000000002c49e000 CR3: 000000004d768000 CR4: 0000000000752ef0
> PKRU: 55555554
> Call Trace:
>  <TASK>
>  sctp_ulpevent_make_rcvmsg+0x417/0xab0
>  sctp_ulpq_tail_data+0xc2/0xf70
>  sctp_do_sm+0x3b50/0x5e50
>  sctp_assoc_bh_rcv+0x392/0x740
>  sctp_inq_push+0x25c/0x310
>  sctp_backlog_rcv+0x169/0x590
>  __release_sock+0x3a4/0x440
>  release_sock+0x1e5/0x280
>  sctp_wait_for_connect+0x1f3/0x750
>  </TASK>
>
> Best regards,
> Xinyuan Zhao
>
Hi, Xinyuan, Thanks for the report.

I will also address this issue when posting the next version of this patch:

https://lore.kernel.org/netdev/112afb6053d880d08bc768ecc72853357240ce29.179=
5789564.git.lucien.xin@gmail.com/#r

Thanks.
