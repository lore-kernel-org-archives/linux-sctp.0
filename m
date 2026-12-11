Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009072;
	b=vAokJ65t1/4J8kTCsTQKse9rGpHta2GtJEuAdGa9AIx5/vv5oYKSmG9psA++G3ZerzWl
	 VxOrn29xMqbpQYY+TdUY1qTbtW2/imnn+u+h6G2jbQLq5U+3UL9Chyvi+WtTccbcvZaWb
	 FPdCljcpF9n60kwniER5e7kbh5vfRrF0Ew7T8NVsosXutSjI4mAYnhbIGjrzw5iV8gwwi
	 KMSYeT+tTnldyVqYAyrrkhO29BS79ejJLWAyhvbpjrC5MuAQIHHft/OmUvDZ73YFswUIM
	 KORPKEFzTqPHFTWZrx6rzdzB/XDKt7R2iPMEipb8IN3WbADfFVfMeRsniXHncZVdUUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Jh/oEZrL6BHCDspDCDJ2lDM3r6PitonxxVPGOrdUN+c=;
	b=WqtswfdsbwuKJmO/exWRD33GagyDuPKJs8nBkp0gc0/esKrgHto8IeD/SV29OhaBTC/d
	 kDxDci0/aac8tNoho1NXFdFNw4fPvEKptW2KgD/6Yw9XPwZ59JZ7HeyIIuDrtaUQCPDmT
	 AkP/rEAEbSTMm+06umfnCFPZTPX+XnNFgyj/uONznHVdHmXp0AsH4veik9qCxHty3tnLx
	 HjmxQq6b8tt5v1BuRHWCeJO9wptICGlLOoIDkQaNksAA0YtCf0pklJeyQ+F5mS4MdlJcu
	 0zP1QwH7U9+iSPGDTOOaXvB+d33PWVkefw4Y5DV+5eIbgvaIgBQ896ghEwjjGoneF+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dtq25CPi;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE18606A325
	for <linux-sctp@vger.kernel.org>; Fri, 11 Dec 2026 17:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EE18606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dtq25CPi
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38355b03cb8so1110087eec.0
        for <linux-sctp@vger.kernel.org>; Fri, 11 Dec 2026 09:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797009070; x=1797613870; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jh/oEZrL6BHCDspDCDJ2lDM3r6PitonxxVPGOrdUN+c=;
        b=dtq25CPidcJoAJ7itayxPaJDMC7pVyCO+MLwTsDeiFw777P4jWPuXa3rDmz3v/7v3Y
         VKEk4qXrDTK+FiHPqQnhqqqUMBgy3gsU0lbVF7tXPVDqpVZ9Q/5+wdRfKg3w10vRiN+O
         FB5VE+C5EApVdWGuqXlOTbl6+WDCAVZ/lBwNhUm8bXOKuvb1AfS5xgXQJCRHP4QShFfY
         J4jP41izule3+QRV/+FsrmuWgJ9vCpJddj+VIr/VVG2emmR10BaP79pCoYPe4VL20jf8
         0Q1ke5BEI0WnQcYVmFJ0SmPzykpKnnfyE77nZEhS6eWx5sLQjvs2XknCFyQB1wD/gPiE
         kj5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009070; x=1797613870;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jh/oEZrL6BHCDspDCDJ2lDM3r6PitonxxVPGOrdUN+c=;
        b=LrxrOQL9BCS9llBBD/mWkAChVdeN6artirfzcGqD2kwMNor2J25yToxdH2TJpPiCI5
         x+x2UIk2xEYyRD3wq6kZ6gBmXDXIqpwXc5jsY779odQnb9v7JQs0gePGEOiTSOR/aFjJ
         xgYai4lvBj/R0unKORC0Z9g6sCBpwEPTGE+4md5Iru388fiNBKP9Pcej0b3dFFCWlZc7
         DPIiGYCmyrEKHGtBokB6SFEIAuEQ6Cjelm3B8cUCVzSaYg7CaGzKcGCovqTtsj3NQAyP
         gOBpudApYwwKESvl44/6NB4730q7BAG60bv1Ragy4n9rQJ5UCiepd7+z1zZxixxipFI5
         3PNw==
X-Forwarded-Encrypted: i=1; AL+hErHNO8PwUSrLnlkJqhMdmJQcNtDeFI7yH+KhMGb1NVqa3IysBiCNOqwSgvob2XtOocjjfS/Xi/W6rue8@vger.kernel.org
X-Gm-Message-State: AB4q+uHUIgDZwHsiDL6qYhgioOV/Uq91D/4BoH0bdFdLJOkqVzuHqnoM
	KFYe0HiopdVmDJzHKZu9SNYtK5Mdd1ylsVAYUWcoGmyFLfkVmwX7TNpUH6lAkwcwdbdKPITiM18
	ggmxo9mDTDQ==
X-Received: from dybow9.prod.google.com ([2002:a05:7300:ec09:b0:386:d33:70e9])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:5346:b0:36e:aa5c:7851
 with SMTP id 5a478bee46e88-389e36669b7mr3382675eec.27.1797009069638; Fri, 11
 Dec 2026 09:11:09 -0800 (PST)
Date: Fri, 11 Dec 2026 09:11:06 -0800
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
Message-ID: <20261211171106.2775243-1-irogers@google.com>
Subject: [PATCH net v4] sctp: Fix uninitialized new_value in custom sysctl handlers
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
- In proc_sctp_do_auth() and proc_sctp_do_udp_port(), return early on
  reads (!write) and hold sctp_sysctl_mutex across new_value
  initialization, proc_dointvec(), and the conditional WRITE_ONCE() and
  control-socket update so concurrent writers cannot desynchronize
  net->sctp.{auth_enable,udp_port} from net->sctp.ctl_sock.
- In proc_sctp_do_probe_interval(), return early on reads (!write),
  initialize old_value and new_value via READ_ONCE(), and only update
  the sysctl with WRITE_ONCE() when new_value != old_value.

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
read/write/ignored-write stress (including multi-writer contention on
sctp_sysctl_mutex across auth_enable and udp_port) with no KCSAN or
lockdep reports in SCTP. Also ran tools/testing/selftests/net/sctp_vrf.sh
(all 24 IPv4 and IPv6 tests passed).

Fixes: 4f3fdf3bc59c ("sctp: add check rto_min and rto_max in sysctl")
Fixes: b14878ccb7fa ("net: sctp: cache auth_enable per endpoint")
Fixes: 046c052b475e ("sctp: enable udp tunneling socks")
Fixes: d1e462a7a5f3 ("sctp: add probe_interval in sysctl and sock/asoc/transport")
Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    v4:
      - Serialize proc_sctp_do_auth() writes with sctp_sysctl_mutex
        (matching proc_sctp_do_udp_port()) so concurrent writers cannot
        desynchronize net->sctp.auth_enable and sctp_sk(sk)->ep->auth_enable
        (netdev-ai Sashiko review).
      - Drop Acked-by: Xin Long since proc_sctp_do_auth() changed; fresh
        ack welcome.
      - Re-tested in QEMU with CONFIG_INIT_STACK_NONE=y,
        CONFIG_KCSAN_STRICT=y, CONFIG_PROVE_LOCKING=y (adding multi-writer
        sctp_sysctl_mutex contention stress across auth_enable and udp_port)
        and tools/testing/selftests/net/sctp_vrf.sh (24/24 passed).
    
    v3: https://lore.kernel.org/r/20261207180053.227964-1-irogers@google.com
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

 net/sctp/sysctl.c | 152 +++++++++++++++-------------------------------
 1 file changed, 49 insertions(+), 103 deletions(-)

diff --git a/net/sctp/sysctl.c b/net/sctp/sysctl.c
index 2b94c211427d..1d89cb786be9 100644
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
@@ -485,6 +425,8 @@ static int proc_sctp_do_alpha_beta(const struct ctl_table *ctl, int write,
 	return proc_dointvec_minmax(ctl, write, buffer, lenp, ppos);
 }
 
+static DEFINE_MUTEX(sctp_sysctl_mutex);
+
 static int proc_sctp_do_auth(const struct ctl_table *ctl, int write,
 			     void *buffer, size_t *lenp, loff_t *ppos)
 {
@@ -492,30 +434,30 @@ static int proc_sctp_do_auth(const struct ctl_table *ctl, int write,
 	struct ctl_table tbl;
 	int new_value, ret;
 
+	if (!write)
+		return proc_dointvec(ctl, write, buffer, lenp, ppos);
+
 	memset(&tbl, 0, sizeof(struct ctl_table));
 	tbl.maxlen = sizeof(unsigned int);
+	tbl.data = &new_value;
 
-	if (write)
-		tbl.data = &new_value;
-	else
-		tbl.data = &net->sctp.auth_enable;
-
+	mutex_lock(&sctp_sysctl_mutex);
+	new_value = net->sctp.auth_enable;
 	ret = proc_dointvec(&tbl, write, buffer, lenp, ppos);
-	if (write && ret == 0) {
+	if (ret == 0 && new_value != net->sctp.auth_enable) {
 		struct sock *sk = net->sctp.ctl_sock;
 
-		net->sctp.auth_enable = new_value;
+		WRITE_ONCE(net->sctp.auth_enable, new_value);
 		/* Update the value in the control socket */
 		lock_sock(sk);
 		sctp_sk(sk)->ep->auth_enable = new_value;
 		release_sock(sk);
 	}
+	mutex_unlock(&sctp_sysctl_mutex);
 
 	return ret;
 }
 
-static DEFINE_MUTEX(sctp_sysctl_mutex);
-
 static int proc_sctp_do_udp_port(const struct ctl_table *ctl, int write,
 				 void *buffer, size_t *lenp, loff_t *ppos)
 {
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

