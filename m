Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666461;
	b=e3fBPMxkc/WNiyrwxnz45a6/aP3+KB8wKuhIdTba0z0+Wd/HC96GNnYFR5dQN8dmUhJ6
	 y+0ZvWJ2za6pobrARXHqbyzFZmf6xOJ5BOzNc+lTpYofPPuo50qAW9lkiZya6Zt2VLXxc
	 6CG/7CufPZ0SRvoecyV1zvr3wawzl0Fw5oIh3/XmSIgpx4Im1OOL2811k8075T5iqLfy/
	 VBHRfP0rc852UESGpd7MGCGsHcCDkzCsv4m9A8MponILwtaoC6jjCbQKDND6VYQF78t2c
	 /pofaTgjpl5ej1pclYeyZ6mYAbiA4S1WIYgjsYasN8hhkudXVBUy7FdeY604vrLSS3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Cckig1fTqXVmfJO0oOlFbCOFa+MNFPfEkLq+7WFAwXI=;
	b=ZhHBItb0z4cT0HmBdGlRnO72+/8hlq06VrcknyQiKiVLjsWHbRPsLzFlUbLz1coFAUql
	 dgho5ssobjHQKcWazik92D3HtlSsrQEa2iuPsmJC6uOLxRVkjUuExTOz7u0nzO72uYc1P
	 VICiKbKjWic/cL6S+1ekJcvb8L+Yroy2dC+fqsllc9rMQPUjOwu050Z+h6An6EEIav7Jq
	 YmUAJgTMuUvYDW/dZ5ux3O4dLOcd5TqM1Gth+kLjACksB0Y+Ht3XbDfFobYDKVRRRKQri
	 EuchoNcS8rbEORH8N7ClEvZwlsL6lXBc2cDZGgu7rIpzFaNirUQ9brpy6SlgnoyNnCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bKv4iSOj;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81EB606A33A
	for <linux-sctp@vger.kernel.org>; Mon,  7 Dec 2026 18:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B81EB606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bKv4iSOj
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so96020eec.0
        for <linux-sctp@vger.kernel.org>; Mon, 07 Dec 2026 10:01:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796666460; x=1797271260; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cckig1fTqXVmfJO0oOlFbCOFa+MNFPfEkLq+7WFAwXI=;
        b=bKv4iSOjGskI2tKeoKX41kVwO+sgI/LCQBC2GkcWXVb4hbsdpJnnQEI9Yq3U6//AlG
         DGVLBGx7PS/0nW27rR+PSWVHhSYioVU36Zu+wCoXeLePLEPKlvy/+FUfXZkNM3Dh/ppW
         aFxH/2ad60Mntla9Wlcv0lh3KxJNVa/r8o+5ueSxPYa9OZ0qqiaz8yNfWK84AIFGmb8T
         IomRvcCpxqiEmYuNxdGfTAaxiymVPWXQ1dyxhlXu7gCrKgFVzUGHmtR/E72qiaIlu7X7
         GBDlZRCUx/WNXltc4Kq1JXbeVmJ+9zv971lhFgOcwt3mXtT6JFS+wNc5K9JEFvnpQaQh
         aSKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666460; x=1797271260;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cckig1fTqXVmfJO0oOlFbCOFa+MNFPfEkLq+7WFAwXI=;
        b=W0JLOc2sTWQp1mSD92wm/7Pq6tGycyMGxb8o9/+PjvaFqEhm5ceXfqWqYodwQk6eoT
         P3IQFx9PL29sns5zax3bGfHxGZzpmDIgPyRH7q2N/6IuNXgAGTwpt4a4XBcfeVRvaxn7
         UQ5fcMfGGlNDKz2lU4bZyIEK121IVsIfD2eIut26bitaUHgONg/T3/t2X43ldhP8YmNE
         gFv1IIINdWTWtfx1W2p1IaXFAJ+BbtbvQPBQiHYbUu3RQFDl0xqI1z//mwaVpp85Tr9n
         xk/y2FzdXD2Et+xpVy9vTpzLwJSB9rtW9OW5rW0o1mI499GQlKm91QitRLyNeh3YWnaI
         /9Eg==
X-Forwarded-Encrypted: i=1; AL+hErFkYDhX4e/tAF8RDJltEL4WTbHiO+GzBUOeOymb6cGXRuYau3ewssqPwdUyO35TYA4wDJiwXBReUGHq@vger.kernel.org
X-Gm-Message-State: AB4q+uFq7HFwvO1nftsItrJRtaNrFqFnUTScIPvUnxdFhSpXoyTz9oyH
	RIvwPOrcwoJ3gTNc/21JEj9s1/fH30ADNws7qByy8L7Dnb8j7LlNYTR+aHO8NTwQiT++5gK7Suq
	ZGpvr81nIDg==
X-Received: from dybts15.prod.google.com ([2002:a05:7300:f58f:b0:381:e4bb:7fb7])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:e9d5:10b0:386:d466:51f1
 with SMTP id 5a478bee46e88-389abec5a7fmr237200eec.4.1796666459489; Mon, 07
 Dec 2026 10:00:59 -0800 (PST)
Date: Mon,  7 Dec 2026 10:00:53 -0800
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207180053.227964-1-irogers@google.com>
Subject: [PATCH net v3] sctp: Fix uninitialized new_value in custom sysctl handlers
From: Ian Rogers <irogers@google.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, Xin Long <lucien.xin@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

proc_sctp_do_rto_min(), proc_sctp_do_rto_max(), proc_sctp_do_auth(),
proc_sctp_do_udp_port(), and proc_sctp_do_probe_interval() point
tbl.data at an uninitialized stack variable new_value before calling
proc_dointvec() on writes.

proc_dointvec() can return 0 without writing to tbl.data, for example on
a zero-length write (*lenp == 0) or a write at a non-zero file offset
ignored by proc_first_pos_non_zero_ignore(). What happens next depends
on stack auto-initialization:

- With the default CONFIG_INIT_STACK_ALL_ZERO=y, new_value is 0, so a
  zero-length or non-zero-offset write silently resets settings to 0:
  proc_sctp_do_auth() sets auth_enable to 0 (disabling SCTP-AUTH),
  proc_sctp_do_udp_port() passes its SYSCTL_ZERO lower bound, sets
  udp_port to 0, and calls sctp_udp_sock_stop() (tearing down active
  SCTP-over-UDP tunnel sockets), and proc_sctp_do_probe_interval() sets
  probe_interval to 0 (disabling PLPMTUD probing). rto_min and rto_max
  return -EINVAL because 0 is below their lower bound.
- With CONFIG_INIT_STACK_NONE=y, proc_sctp_do_auth() stores
  uninitialized stack bytes into net->sctp.auth_enable and
  sctp_sk(sk)->ep->auth_enable (leaking them on the next read), while
  the other four handlers return -EINVAL or apply stack garbage if it
  happens to fall in range.

Address all five handlers without introducing data races or stale
writebacks on ignored writes:
- Replace proc_sctp_do_rto_min() and proc_sctp_do_rto_max() with
  proc_dointvec_minmax(), which validates against extra1/extra2 and
  leaves the target unchanged on ignored writes.
- In proc_sctp_do_auth() and proc_sctp_do_probe_interval(), return early
  on reads (!write), initialize old_value and new_value via READ_ONCE(),
  and only update the sysctl with WRITE_ONCE() when new_value !=
  old_value.
- In proc_sctp_do_udp_port(), return early on reads (!write) and hold
  sctp_sysctl_mutex across new_value = net->sctp.udp_port and
  proc_dointvec(), writing back with WRITE_ONCE() only when new_value
  changed.

Converting other readers of these net->sctp fields outside sysctl.c to
READ_ONCE() is left for a separate change.

Discovered via Clang's -Wconditional-uninitialized on an x86_64
allyesconfig build; Gemini assisted with triaging the warning, drafting
the fix and commit message, and writing the QEMU test scripts. Without
this patch on an unmodified kernel booted in QEMU (built with
CONFIG_INIT_STACK_NONE=y, no kernel modifications or error injection), a
zero-length write:

  fd = os.open("/proc/sys/net/sctp/auth_enable", os.O_WRONLY)
  os.write(fd, b"")

corrupted auth_enable from 0 to -29894, and the same zero-length write
or os.pwrite(fd, b"1\n", 1) returned -EINVAL on rto_min, rto_max,
udp_port, and plpmtud_probe_interval.

Build-tested with LLVM=1 W=1 (-Werror) and -Wconditional-uninitialized.
Runtime-tested in QEMU with CONFIG_INIT_STACK_NONE=y,
CONFIG_KCSAN_STRICT=y, and CONFIG_PROVE_LOCKING=y: all five sysctls
preserve their values across zero-length and non-zero-offset writes,
reject out-of-range and negative inputs, and pass concurrent
read/write/ignored-write stress with no KCSAN or lockdep reports in
SCTP. Also ran tools/testing/selftests/net/sctp_vrf.sh (all 24 IPv4 and
IPv6 tests passed).

Fixes: 4f3fdf3bc59c ("sctp: add check rto_min and rto_max in sysctl")
Fixes: b14878ccb7fa ("net: sctp: cache auth_enable per endpoint")
Fixes: 046c052b475e ("sctp: enable udp tunneling socks")
Fixes: d1e462a7a5f3 ("sctp: add probe_interval in sysctl and sock/asoc/transport")
Acked-by: Xin Long <lucien.xin@gmail.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    v3:
      - Describe the default CONFIG_INIT_STACK_ALL_ZERO=y impact (silent
        zeroing of auth_enable and probe_interval, and UDP tunnel teardown
        via sctp_udp_sock_stop() on udp_port) per netdev-ai Sashiko review.
      - Carry Acked-by: Xin Long and add Daniel Borkmann to CC (blamed
        Fixes: co-author flagged by NIPA cc_maintainers).
      - No code changes from v2.
    
    v2: https://lore.kernel.org/r/20261201174440.1437470-1-irogers@google.com
      - Replace proc_sctp_do_rto_min() and proc_sctp_do_rto_max() with
        proc_dointvec_minmax() (Xin Long).
      - Return early on reads (!write), use READ_ONCE()/WRITE_ONCE() with
        new_value != old_value gating in proc_sctp_do_auth() and
        proc_sctp_do_probe_interval(), and hold sctp_sysctl_mutex across
        new_value initialization and proc_dointvec() in
        proc_sctp_do_udp_port() (Willem de Bruijn, Xin Long).
      - Reproduced the unpatched stack leak/-EINVAL in QEMU with
        CONFIG_INIT_STACK_NONE=y and verified the fix under
        CONFIG_KCSAN_STRICT=y, CONFIG_PROVE_LOCKING=y, and
        tools/testing/selftests/net/sctp_vrf.sh.
    
    v1: https://lore.kernel.org/r/20261119170342.1508789-1-irogers@google.com

 net/sctp/sysctl.c | 150 +++++++++++++++-------------------------------
 1 file changed, 48 insertions(+), 102 deletions(-)

diff --git a/net/sctp/sysctl.c b/net/sctp/sysctl.c
index 2b94c211427d..51ab1df526d9 100644
--- a/net/sctp/sysctl.c
+++ b/net/sctp/sysctl.c
@@ -45,10 +45,6 @@ static unsigned long max_autoclose_max =
 
 static int proc_sctp_do_hmac_alg(const struct ctl_table *ctl, int write,
 				 void *buffer, size_t *lenp, loff_t *ppos);
-static int proc_sctp_do_rto_min(const struct ctl_table *ctl, int write,
-				void *buffer, size_t *lenp, loff_t *ppos);
-static int proc_sctp_do_rto_max(const struct ctl_table *ctl, int write, void *buffer,
-				size_t *lenp, loff_t *ppos);
 static int proc_sctp_do_udp_port(const struct ctl_table *ctl, int write, void *buffer,
 				 size_t *lenp, loff_t *ppos);
 static int proc_sctp_do_alpha_beta(const struct ctl_table *ctl, int write,
@@ -98,7 +94,7 @@ static const struct ctl_table sctp_net_table[] = {
 		.data		= &init_net.sctp.rto_min,
 		.maxlen		= sizeof(unsigned int),
 		.mode		= 0644,
-		.proc_handler	= proc_sctp_do_rto_min,
+		.proc_handler	= proc_dointvec_minmax,
 		.extra1         = SYSCTL_ONE,
 		.extra2         = &init_net.sctp.rto_max
 	},
@@ -107,7 +103,7 @@ static const struct ctl_table sctp_net_table[] = {
 		.data		= &init_net.sctp.rto_max,
 		.maxlen		= sizeof(unsigned int),
 		.mode		= 0644,
-		.proc_handler	= proc_sctp_do_rto_max,
+		.proc_handler	= proc_dointvec_minmax,
 		.extra1         = &init_net.sctp.rto_min,
 		.extra2         = &timer_max
 	},
@@ -419,62 +415,6 @@ static int proc_sctp_do_hmac_alg(const struct ctl_table *ctl, int write,
 	return proc_dostring(&tbl, 0, buffer, lenp, ppos);
 }
 
-static int proc_sctp_do_rto_min(const struct ctl_table *ctl, int write,
-				void *buffer, size_t *lenp, loff_t *ppos)
-{
-	struct net *net = container_of(ctl->data, struct net, sctp.rto_min);
-	unsigned int min = *(unsigned int *) ctl->extra1;
-	unsigned int max = *(unsigned int *) ctl->extra2;
-	struct ctl_table tbl;
-	int ret, new_value;
-
-	memset(&tbl, 0, sizeof(struct ctl_table));
-	tbl.maxlen = sizeof(unsigned int);
-
-	if (write)
-		tbl.data = &new_value;
-	else
-		tbl.data = &net->sctp.rto_min;
-
-	ret = proc_dointvec(&tbl, write, buffer, lenp, ppos);
-	if (write && ret == 0) {
-		if (new_value > max || new_value < min)
-			return -EINVAL;
-
-		net->sctp.rto_min = new_value;
-	}
-
-	return ret;
-}
-
-static int proc_sctp_do_rto_max(const struct ctl_table *ctl, int write,
-				void *buffer, size_t *lenp, loff_t *ppos)
-{
-	struct net *net = container_of(ctl->data, struct net, sctp.rto_max);
-	unsigned int min = *(unsigned int *) ctl->extra1;
-	unsigned int max = *(unsigned int *) ctl->extra2;
-	struct ctl_table tbl;
-	int ret, new_value;
-
-	memset(&tbl, 0, sizeof(struct ctl_table));
-	tbl.maxlen = sizeof(unsigned int);
-
-	if (write)
-		tbl.data = &new_value;
-	else
-		tbl.data = &net->sctp.rto_max;
-
-	ret = proc_dointvec(&tbl, write, buffer, lenp, ppos);
-	if (write && ret == 0) {
-		if (new_value > max || new_value < min)
-			return -EINVAL;
-
-		net->sctp.rto_max = new_value;
-	}
-
-	return ret;
-}
-
 static int proc_sctp_do_alpha_beta(const struct ctl_table *ctl, int write,
 				   void *buffer, size_t *lenp, loff_t *ppos)
 {
@@ -489,22 +429,24 @@ static int proc_sctp_do_auth(const struct ctl_table *ctl, int write,
 			     void *buffer, size_t *lenp, loff_t *ppos)
 {
 	struct net *net = container_of(ctl->data, struct net, sctp.auth_enable);
+	int old_value, new_value, ret;
 	struct ctl_table tbl;
-	int new_value, ret;
+
+	if (!write)
+		return proc_dointvec(ctl, write, buffer, lenp, ppos);
+
+	old_value = READ_ONCE(net->sctp.auth_enable);
+	new_value = old_value;
 
 	memset(&tbl, 0, sizeof(struct ctl_table));
 	tbl.maxlen = sizeof(unsigned int);
-
-	if (write)
-		tbl.data = &new_value;
-	else
-		tbl.data = &net->sctp.auth_enable;
+	tbl.data = &new_value;
 
 	ret = proc_dointvec(&tbl, write, buffer, lenp, ppos);
-	if (write && ret == 0) {
+	if (ret == 0 && new_value != old_value) {
 		struct sock *sk = net->sctp.ctl_sock;
 
-		net->sctp.auth_enable = new_value;
+		WRITE_ONCE(net->sctp.auth_enable, new_value);
 		/* Update the value in the control socket */
 		lock_sock(sk);
 		sctp_sk(sk)->ep->auth_enable = new_value;
@@ -525,36 +467,37 @@ static int proc_sctp_do_udp_port(const struct ctl_table *ctl, int write,
 	struct ctl_table tbl;
 	int ret, new_value;
 
+	if (!write)
+		return proc_dointvec(ctl, write, buffer, lenp, ppos);
+
 	memset(&tbl, 0, sizeof(struct ctl_table));
 	tbl.maxlen = sizeof(unsigned int);
+	tbl.data = &new_value;
 
-	if (write)
-		tbl.data = &new_value;
-	else
-		tbl.data = &net->sctp.udp_port;
-
+	mutex_lock(&sctp_sysctl_mutex);
+	new_value = net->sctp.udp_port;
 	ret = proc_dointvec(&tbl, write, buffer, lenp, ppos);
-	if (write && ret == 0) {
-		struct sock *sk = net->sctp.ctl_sock;
-
-		if (new_value > max || new_value < min)
-			return -EINVAL;
-
-		mutex_lock(&sctp_sysctl_mutex);
-		net->sctp.udp_port = new_value;
-		sctp_udp_sock_stop(net);
-		if (new_value) {
-			ret = sctp_udp_sock_start(net);
-			if (ret)
-				net->sctp.udp_port = 0;
+	if (ret == 0) {
+		if (new_value > max || new_value < min) {
+			ret = -EINVAL;
+		} else if (new_value != net->sctp.udp_port) {
+			struct sock *sk = net->sctp.ctl_sock;
+
+			WRITE_ONCE(net->sctp.udp_port, new_value);
+			sctp_udp_sock_stop(net);
+			if (new_value) {
+				ret = sctp_udp_sock_start(net);
+				if (ret)
+					WRITE_ONCE(net->sctp.udp_port, 0);
+			}
+
+			/* Update the value in the control socket */
+			lock_sock(sk);
+			sctp_sk(sk)->udp_port = htons(net->sctp.udp_port);
+			release_sock(sk);
 		}
-
-		/* Update the value in the control socket */
-		lock_sock(sk);
-		sctp_sk(sk)->udp_port = htons(net->sctp.udp_port);
-		release_sock(sk);
-		mutex_unlock(&sctp_sysctl_mutex);
 	}
+	mutex_unlock(&sctp_sysctl_mutex);
 
 	return ret;
 }
@@ -564,23 +507,26 @@ static int proc_sctp_do_probe_interval(const struct ctl_table *ctl, int write,
 {
 	struct net *net = container_of(ctl->data, struct net,
 				       sctp.probe_interval);
+	int old_value, new_value, ret;
 	struct ctl_table tbl;
-	int ret, new_value;
+
+	if (!write)
+		return proc_dointvec(ctl, write, buffer, lenp, ppos);
+
+	old_value = READ_ONCE(net->sctp.probe_interval);
+	new_value = old_value;
 
 	memset(&tbl, 0, sizeof(struct ctl_table));
 	tbl.maxlen = sizeof(unsigned int);
-
-	if (write)
-		tbl.data = &new_value;
-	else
-		tbl.data = &net->sctp.probe_interval;
+	tbl.data = &new_value;
 
 	ret = proc_dointvec(&tbl, write, buffer, lenp, ppos);
-	if (write && ret == 0) {
+	if (ret == 0) {
 		if (new_value && new_value < SCTP_PROBE_TIMER_MIN)
 			return -EINVAL;
 
-		net->sctp.probe_interval = new_value;
+		if (new_value != old_value)
+			WRITE_ONCE(net->sctp.probe_interval, new_value);
 	}
 
 	return ret;
-- 
2.56.1.987.g2ec0ab4260-goog

