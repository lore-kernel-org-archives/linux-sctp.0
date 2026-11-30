Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005279;
	b=jpxwA+YPL7BUp/LTtczVfhxJ1ke2yxH+BbU+msCn9H/OPt21vjC+DGBN8C3MGmQxBc5S
	 CoTD7kbdyDqJxGXWxB7yIYPA3WLx/naUNlrvdSyRzsPFEF5xq+JYn34Nul/4besmgAhOR
	 59zjHxORgxiWUi6OtKV+1+0RN8jaLy64b7UDQrOFzuhxj5eV8El3Rdd/xNtMaDp78Sr+O
	 RK/xuz7NEyc3Z9BOLRhQDklpcFzsQR7p6/0D2KBRrzlA3/w2HfXGP34Ks476Osv07PZ2A
	 AGWVwbvqmz9hVp/gtfnswEIjIFUraMhHR4pDYr/yZycwhrKmEJDKuKtQD7POFCSDZww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005279;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=eUKqtr7FTZq4sE4zw6X3qWyjPTz94U7KEjGXvPrg+bw=;
	b=Ge3c4sM0ktnBrjvfHiF3v/J62ZrQ4jpmzm5KH39jV0qXhBT8MIhEGIxyjE+bWJ35E2RD
	 j1XhRHJWRXwNPEdrSKVxdCq/h/YD8koMOqzU1HIkv7O4qkH47H+g6geowdzSz96M/bb3U
	 ehgErKo4DMIueJ2RGlGaJL0hp71NEet0ajF2O05u2jesYr3FfjIuIBeXHc3DRDMri1SLq
	 DZCgDKxAbtxEjovTUGXdJ/RbGNcamRuHi3ve9DlKC5SpGEcXBLlUI8RNDjdWJx7dtsD8m
	 AWNGsdYdITHOumnEtOI+9qcXPbybYZ8Tr5jzYLUAfCheMkX7FD1U8UDJOEROjiq3Lgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mails.ucas.ac.cn;
	spf=pass smtp.mailfrom=mails.ucas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44AA2606A31C;
	Mon, 30 Nov 2026 02:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44AA2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mails.ucas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.ucas.ac.cn
Received: from localhost.localdomain (unknown [159.226.43.6])
	by APP-01 (Coremail) with SMTP id qwCowABXg_2U3QxrN5b+AQ--.29631S2;
	Mon, 30 Nov 2026 10:21:08 +0800 (CST)
From: Xinyuan Zhao <zhaoxinyuan24@mails.ucas.ac.cn>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>
Cc: linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] sctp: WARNING in skb_trim() on partially pulled SCTP GSO skb
Date: Mon, 30 Nov 2026 10:21:02 +0800
Message-ID: <20261130022102.31794-1-zhaoxinyuan24@mails.ucas.ac.cn>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qwCowABXg_2U3QxrN5b+AQ--.29631S2
X-Coremail-Antispam: 1UD129KBjvJXoW3GF4xWw18Kr1fAr1fJFyrJFb_yoW7Xr1rpF
	ZxKrWSkr4kJrykAry0yFyUJ3y5tr4kCay5JF1fGFy0ya15GF18WFy8K3yxKF15Gr4Dury7
	Xr1UXayIqr15KaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9ab7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGw
	Av7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48J
	MxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVW8JwCF04k20xvY0x0EwIxGrwCFx2IqxV
	CFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r10
	6r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxV
	WUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG
	6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_Gr
	UvcSsGvfC2KfnxnUUI43ZEXa7IU5JpntUUUUU==
X-CM-SenderInfo: p2kd055lq13trqsuqzpdlo2hpxfd2hldfou0/

Hi Marcelo, Xin, and netdev maintainers,

While fuzzing Linux 7.4.0-rc3 (upstream commit 4405c18) on x86_64 with
syzkaller, we hit a reproducible WARNING in skb_trim()
(include/linux/skbuff.h:3346, WARN_ON(skb_is_nonlinear(skb))) called from
sctp_ulpevent_make_rcvmsg() (net/sctp/ulpevent.c:728). We verified both
torvalds/linux master (7.4.0-rc4) and linux-next, and the affected code
paths remain unchanged.

Summary / Root Cause Analysis
=============================

An SCTP GSO skb whose "cover letter" head_skb has been partially pulled
(e.g., by a TC/TCX ingress eBPF program calling bpf_skb_pull_data())
bypasses both skb_linearize() in sctp_rcv() and the frag_list switch in
sctp_inq_pop(), resulting in a nonlinear skb reaching skb_trim():

1. In sctp_rcv() (net/sctp/input.c:101, 120):

     bool is_gso = skb_is_gso(skb) && skb_is_gso_sctp(skb);
     ...
     if (((!is_gso || skb_cloned(skb)) && skb_linearize(skb)) ||
         !pskb_may_pull(skb, sizeof(struct sctphdr)))
             goto discard_it;

   When is_gso is true and the skb is not cloned, sctp_rcv() skips
   skb_linearize(skb), leaving skb_shinfo(skb)->frag_list attached.

2. In sctp_inq_pop() (net/sctp/inqueue.c:167-184):

     if (skb_is_gso(chunk->skb) && skb_is_gso_sctp(chunk->skb)) {
             if (skb_shinfo(chunk->skb)->frag_list)
                     chunk->head_skb = chunk->skb;

             /* skbs with "cover letter" */
             if (chunk->head_skb && chunk->skb->data_len == chunk->skb->len) {
                     ...
                     chunk->skb = skb_shinfo(chunk->skb)->frag_list;
             }
     }

   This assumes a GSO head_skb ("cover letter") always has zero linear
   payload bytes remaining (data_len == len) after pulling IP and SCTP
   headers. However, if an ingress hook (such as a TC/TCX BPF program
   calling bpf_skb_pull_data(skb, 2048)) pulls bytes from frag_list[0]
   into head_skb's linear area beforehand, head_skb ends up with
   0 < data_len < len. Consequently, data_len == len is false, and
   chunk->skb remains the nonlinear head_skb.

3. sctp_inq_pop() parses the first DATA chunk from head_skb and passes
   this nonlinear chunk->skb to sctp_ulpevent_make_rcvmsg()
   (net/sctp/ulpevent.c:728):

     skb_trim(skb, chunk->chunk_end - padding - skb->data);

   Because skb_is_nonlinear(skb) is true, __skb_set_length()
   (include/linux/skbuff.h:3346) triggers WARN_ON(skb_is_nonlinear(skb))
   and returns early without trimming skb->len, leaving the cloned skb
   untrimmed when queued to the socket receive queue (and crashing
   systems running with panic_on_warn=1).

Possible Fix
============

In sctp_rcv(), if an SCTP GSO skb has linear payload data alongside
frag_list (or cannot be treated as a clean "cover letter" skb where
skb->data_len == skb->len after pulling the SCTP header), linearize or
segment it before queuing; alternatively, handle nonlinear skbs safely
before calling skb_trim() in sctp_ulpevent_make_rcvmsg() (e.g., via
pskb_trim() or ensuring chunk->skb is linear).

Reproducer
==========

A standalone ~100-line C reproducer (attaching a 4-insn SCHED_CLS program
calling bpf_skb_pull_data(skb, 2048) to lo via BPF_TCX_INGRESS and
sending an SCTP GSO message over loopback) deterministically triggers the
WARNING immediately on a clean, untainted kernel:

  https://gist.github.com/ilidanZtormrage/3ac261e41d217e2ce1d3880a7ac22bad

Crash Report (from clean standalone reproducer on 7.4.0-rc3)
============================================================

------------[ cut here ]------------
skb_is_nonlinear(skb)
WARNING: include/linux/skbuff.h:3346 at skb_trim+0x153/0x170, CPU#1: tcx_tmp/9402
Modules linked in:
CPU: 1 UID: 0 PID: 9402 Comm: tcx_tmp Not tainted 7.4.0-rc3 #1 PREEMPT(full)
Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.16.3-0-ga6ed6b701f0a-prebuilt.qemu.org 04/01/2014
RIP: 0010:skb_trim+0x153/0x170
Code: 5b 5d 41 5c e9 fe 77 15 f8 e8 99 1f 8f f8 e9 fb fe ff ff e8 8f 1f 8f f8 e9 40 ff ff ff e8 75 20 8f f8 eb d6 e8 de 77 15 f8 90 <0f> 0b 90 e9 ef fe ff ff e8 a0 1f 8f f8 e9 62 ff ff ff e8 96 1f 8f
RSP: 0018:ffffc90010bbf2b0 EFLAGS: 00010293
RAX: 0000000000000000 RBX: ffff888023baa8c0 RCX: 0000000000000000
RDX: ffff8880262f2640 RSI: ffffffff89b0c4f2 RDI: 0000000000000005
RBP: 00000000000003b4 R08: 0000000000000000 R09: 000000000000038e
R10: ffff888028ec2ee3 R11: 0000001801060478 R12: 000000000000038e
R13: ffff888028ec24a8 R14: ffff88804d8de550 R15: 00000000000003c4
FS:  000000002c490380(0000) GS:ffff8880e9262000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 000000002c49e000 CR3: 000000004d768000 CR4: 0000000000752ef0
PKRU: 55555554
Call Trace:
 <TASK>
 sctp_ulpevent_make_rcvmsg+0x417/0xab0
 sctp_ulpq_tail_data+0xc2/0xf70
 sctp_do_sm+0x3b50/0x5e50
 sctp_assoc_bh_rcv+0x392/0x740
 sctp_inq_push+0x25c/0x310
 sctp_backlog_rcv+0x169/0x590
 __release_sock+0x3a4/0x440
 release_sock+0x1e5/0x280
 sctp_wait_for_connect+0x1f3/0x750
 </TASK>

Best regards,
Xinyuan Zhao

