Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196304;
	b=n0JjPavgBhuAfBhRmnr9nWVNNaZCu1PkkuzX0yV0yWNbyRJcqXwMbKepmJekJR85s+x2
	 HujZH90GzWKmPgzmWJiG02t66c/1+v3VZVI8P6VlDPqt1Nq6SHZC4KJlvizWrvhsbDUPO
	 7OhqTieRT/uYM0c0+kVm/keR5jiALtE9CVN8aLxAXUr0ljSeUMnp6x0eApehP6F+5IOmP
	 im9VQD72VnkohpdXETs7w3LpYJfleuNCbr0BuPfNs5F4adRP0wY1TW2vlqX0qLgB74gFy
	 sw6yslXLKbkDOC34nZ4+lFOd4BUTJQAiDzD6s17jhPNMuV2BE8XcUu50BaaCar/aOTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HDlRgMeRI9z9o1Zwky6bNtVxn0SbzcYD9+JCqaJhD38=;
	b=mAvyB647bt10ApsFILyaGiROzFEjZofJc8z6amJvLdBGIwqpoIonocvv77W89XDzRwTQ
	 Z8PW2cfg4G7wjtpTUohtiZC0aPIWSAWo2+f1ZKswsX3LFhOKqOi/c3hTcKLTpkYrZXFDT
	 ZmgMCEsSOUzTqplmTQ31UM5bQc0EbQXNjl+MdYRTHQGrsJkJI7+tMPb3M8ykXi4BeQW95
	 H62SMlS6bJ1T8KfjYR9qHeGmP5F79NjbWPnrYfskHATcPa8FOwPAPeOyXGlwwMdsun/G5
	 Ee06BKiZine/4rJNQm7WKgsU8U1fhVQz5xJh90e3tSAFxETWyCIxn9UPJQu/XI7A/UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9BVusKc;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA40606A68B
	for <linux-sctp@vger.kernel.org>; Sun, 13 Dec 2026 21:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FA40606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9BVusKc
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38699cf08dfso3986340eec.1
        for <linux-sctp@vger.kernel.org>; Sun, 13 Dec 2026 13:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196303; x=1797801103; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HDlRgMeRI9z9o1Zwky6bNtVxn0SbzcYD9+JCqaJhD38=;
        b=u9BVusKcjdQpbc1xKnt1Pt1VZMGltsGL8HUIYNyS11VJ/Wp1EjzCYA49L3E6TI5WB5
         Iu752JC/s08EsYHRZ8TL9CgGo3mj5bp5cL1J2WWC/C1ujyBCleu5Ot/UkdWIjqInEq+C
         8vdPD+SEyZlMQRoUQzMHstJ8tJoV72WrXlmJJRdy9SOal59TrTJhBiEm5PT/0LbyCIqF
         cYgQyLpvC/hJn7zBjMxNPdCyROYTFUZREamQFcN1yiMRYkAMWTs/HAFJvS068DD3nIK9
         g0nYANTXiM9soQlMJ1eXgjhGcq+aIZ092gGnZWjwRgLYq2pBbisOryxVZicUAqviToer
         MSfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196303; x=1797801103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HDlRgMeRI9z9o1Zwky6bNtVxn0SbzcYD9+JCqaJhD38=;
        b=iiYS0uAQ5npKohS28A7bGV4DIUbsfmkwWhZ0pDR+/aZjoTrNthxbbHnvpypSaUAqkb
         CertuqdzAWN7Q35fJKjunHNiBMi8pxZL/Nuts3dEYCII0A9GXaaZR/Lm02N2rE6t6HQD
         PWhm+Py+xldtil/xdJRY6zs3ZZMywbLlQIYhqh+jBBVKPiW2TKC2qGutsFhPPtkYkKU2
         6sGg1cu1ZOhsVskAXBiVaLzPv76l6rqO+0vxuNvjlK35fqABnr6DBVMBGTaQRTNkjVIl
         3ES5LPm7upWS5/cNnbWu/hlFQHYLyiLAZPPV09Nuv8+F+Yh1wOVERXzIfaAyS7sQVAki
         lRgg==
X-Forwarded-Encrypted: i=1; AL+hErHsgd1is7WMDPvpIMNu4sNaLbV1sMEQEMxtu6DNp6DoqEgmw6oJXj7sdHExGVdCVqGiDFYktnavC1Vo@vger.kernel.org
X-Gm-Message-State: APuU4Z/EylM0sjFfs4rk6FJYTSk4O04HoawVF4xd6SB6BDBDKBn9ht1m
	4qEirp1EEaxBfh9JKRkjMm5csYZfVNNBHNuhYJn6LKSLezzBT6k6hXgO
X-Gm-Gg: AZFdTZcv9iOvaeKbJphQ6haFsXEMc5+q1XCWpKYpUFKYKO6z+nT6eGVflEYxrzaUzLc
	rtC9dv6zliL7aKgWyrKlWAHlt/WlLYp+rePxV0c5xDGkWrlF0qbBD99SdCw6tLlU2e4PYrlOPEx
	ScIDi9/sOo7qdZbtlAdV1xTq3SBZksbpBKX+nnHeBCb0AA3XOPkNQDIn20/OJuCqXXxIvgRuYlu
	gssoTTxA9G3evOpmJo4O4pf6VZO3qv37cLJyOnARTIr8JNvEUF45Np5X82vQdyo5qFIrylVt/tx
	qIMAiaLBrIqOMM1pbFoRGEY7mLcbC9u+7DTt+dWGGXFhpoMx+ffD6h7Hrp4yScrtgE3lcrnZu5W
	ve5i9Kn2CoagemkiETTAPh1GwHqmhj5oK1SwjhbIAWhR4QTJOBxmto9MGtCNqaG8/4tYZARzKhT
	SeWIqFdm+lWtUkl3wdImK/HhKZ5POQPL45vpXJlaWX8oN0Hz071bHel9N8YV9iRm/xbTPy/iY9u
	cTiS1IhwdHefMHRRZ0AfQIWW45F0GSkkcFec0pTCFi1rbGy530VeAAyl2cdxiOIZnZJbQjhAYds
	ztRMPt7YPUafwiqeiKSdnxBxw5xrVF8Qy18WeNdV6hzjNigz97tXy52cYxqdyOfMIHB/L5PlTdm
	t7EzoFyvzNM46t9VHWRK4tnWBIDnT7mecizXwzBtAedBS9k6XMQ61knhoFA==
X-Received: by 2002:a05:7300:d705:b0:386:b0f2:fb1a with SMTP id 5a478bee46e88-389fc93a7b8mr5002677eec.18.1797196303226;
        Sun, 13 Dec 2026 13:11:43 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm23146750eec.3.2026.12.13.13.11.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:11:42 -0800 (PST)
From: Austin Schuh <austin.linux@gmail.com>
To: Xin Long <lucien.xin@gmail.com>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Austin Schuh <austin.linux@gmail.com>
Subject: [PATCH net 7/9] selftests: net: sctp: test an expired message that was only partly sent
Date: Sun, 13 Dec 2026 13:11:19 -0800
Message-ID: <20261213211121.1036527-8-austin.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213211121.1036527-1-austin.linux@gmail.com>
References: <20261213211121.1036527-1-austin.linux@gmail.com>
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

Add cases to sctp_ifwdtsn with a PR-SCTP message whose lifetime runs
out after its first fragments were sent and acked, while the rest are
still queued behind the congestion window.  The sender drops the
rest without sending them, so it has to skip the message with a
FORWARD TSN; otherwise the receiver keeps the fragments it has and
waits for the rest forever, and the next message on the stream is
never delivered.

The server acks the whole first flight with one delayed SACK, so none
of it is in flight when the sender finds the lifetime has run out.
Chunks in flight would be abandoned and skipped either way.  The first
DATA of an association is acked at once, so a short message on another
stream goes first.

unsent_tail runs this with I-DATA and unsent_tail_data with DATA.

The client also checks that its SCTP_SEND_FAILED events report the
fragments it never sent as unsent.

unsent_tail_long and unsent_tail_long_data do the same with a 4.5 MB
message, more fragments than the receiver's TSN map holds, so the
sender has to skip it with more than one FORWARD TSN.  Building the
message takes a while, so these run with a longer lifetime and round
trip, and an RTO above the round trip so that the SACK, not T3-rtx,
finds the message expired.  The cases skip if the message expires
before any of it is sent and nothing else failed.

Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 tools/testing/selftests/net/sctp_ifwdtsn.c  | 232 ++++++++++++++++----
 tools/testing/selftests/net/sctp_ifwdtsn.sh |  36 ++-
 2 files changed, 227 insertions(+), 41 deletions(-)

diff --git a/tools/testing/selftests/net/sctp_ifwdtsn.c b/tools/testing/selftests/net/sctp_ifwdtsn.c
index 23ae508d8523..dea6eaa2a449 100644
--- a/tools/testing/selftests/net/sctp_ifwdtsn.c
+++ b/tools/testing/selftests/net/sctp_ifwdtsn.c
@@ -13,6 +13,13 @@
  *           the nft rule drops (part of) it, so it gets abandoned
  *   marker: short ordered message on stream 0
  *
+ * The unsent_tail tests instead send one PR-SCTP message on stream 1 with
+ * a lifetime that runs out while the client still has most of it queued,
+ * then an ordered marker on stream 1. The client has to report the
+ * fragments it never sent as unsent. In the unsent_tail_long tests the
+ * message has more fragments than the server's TSN map can hold, so it
+ * takes more than one FORWARD TSN to skip.
+ *
  * The reset_pending tests instead leave a partly received PR-SCTP message
  * on each stream, the one on stream 1 in partial delivery, before the
  * reset; the pdapi tests abandon two messages on stream 1, the first one
@@ -51,7 +58,14 @@
 #define TIMEOUT_MS	5000
 #define MARKER		"marker"
 #define UO_MARKER	"uo-marker"
+#define WARMUP		"warmup"
 #define PD_LEN		20000	/* message in partial delivery on stream 1 */
+#define UNSENT_LEN	20000	/* unsent_tail message: 20 fragments */
+/* unsent_tail_long message: more fragments than the 4096 TSN map */
+#define UNSENT_LONG_LEN	(4500 * MAXSEG)
+#define UNSENT_TTL	30	/* ms, well below the 100 ms round trip */
+#define UNSENT_LONG_TTL	700	/* ms, with a 1 s round trip */
+#define UNSENT_LONG_RTO	2000	/* ms, so no T3-rtx before the first SACK */
 
 struct test {
 	const char *name;
@@ -60,12 +74,18 @@ struct test {
 	bool small_uo;		/* send small unordered */
 	int pd_point;		/* server SCTP_PARTIAL_DELIVERY_POINT */
 	bool expect_pd_abort;	/* PD on stream 1 must be aborted */
-	bool uo_marker;		/* then send an unordered marker on 1 */
+	bool uo_marker;		/* then send a marker on 1, unordered
+				 * unless unsent_tail
+				 */
 	bool reset;		/* SSN/TSN association reset after big */
 	int reset_pending;	/* reset with data pending, requested by
 				 * 1: the server, 2: the client
 				 */
 	bool pdapi;		/* two messages skipped on stream 1 */
+	bool unsent_tail;	/* small expires partly sent */
+	bool no_intl;		/* DATA instead of I-DATA */
+	int ttl;		/* PR-SCTP lifetime if not UNSENT_TTL */
+	int rto;		/* RTO.Initial and RTO.Min if not 300 ms */
 };
 
 static const struct test tests[] = {
@@ -84,6 +104,16 @@ static const struct test tests[] = {
 	  .expect_pd_abort = true },
 	{ .name = "pdapi_uo", .pdapi = true, .small_uo = true, .pd_point = 2000,
 	  .expect_pd_abort = true },
+	{ .name = "unsent_tail", .small_len = UNSENT_LEN, .uo_marker = true,
+	  .unsent_tail = true },
+	{ .name = "unsent_tail_data", .small_len = UNSENT_LEN, .uo_marker = true,
+	  .unsent_tail = true, .no_intl = true },
+	{ .name = "unsent_tail_long", .small_len = UNSENT_LONG_LEN,
+	  .uo_marker = true, .unsent_tail = true, .ttl = UNSENT_LONG_TTL,
+	  .rto = UNSENT_LONG_RTO },
+	{ .name = "unsent_tail_long_data", .small_len = UNSENT_LONG_LEN,
+	  .uo_marker = true, .unsent_tail = true, .no_intl = true,
+	  .ttl = UNSENT_LONG_TTL, .rto = UNSENT_LONG_RTO },
 };
 
 static const struct test *t;
@@ -144,6 +174,12 @@ static int sctp_socket(void)
 	};
 	int fd, val;
 
+	if (t->rto) {
+		rto.srto_initial = t->rto;
+		rto.srto_min = t->rto;
+		rto.srto_max = 2 * t->rto;
+	}
+
 	fd = socket(AF_INET, SOCK_STREAM, IPPROTO_SCTP);
 	if (fd < 0) {
 		perror("socket");
@@ -160,11 +196,13 @@ static int sctp_socket(void)
 	setopt(fd, SCTP_PEER_ADDR_PARAMS, &pp, sizeof(pp),
 	       "SCTP_PEER_ADDR_PARAMS");
 	set_assoc_opt(fd, SCTP_PR_SUPPORTED, 1, "SCTP_PR_SUPPORTED");
-	val = 2;
-	setopt(fd, SCTP_FRAGMENT_INTERLEAVE, &val, sizeof(val),
-	       "SCTP_FRAGMENT_INTERLEAVE");
-	set_assoc_opt(fd, SCTP_INTERLEAVING_SUPPORTED, 1,
-		      "SCTP_INTERLEAVING_SUPPORTED");
+	if (!t->no_intl) {
+		val = 2;
+		setopt(fd, SCTP_FRAGMENT_INTERLEAVE, &val, sizeof(val),
+		       "SCTP_FRAGMENT_INTERLEAVE");
+		set_assoc_opt(fd, SCTP_INTERLEAVING_SUPPORTED, 1,
+			      "SCTP_INTERLEAVING_SUPPORTED");
+	}
 	if (t->reset) {
 		set_assoc_opt(fd, SCTP_RECONFIG_SUPPORTED, 1,
 			      "SCTP_RECONFIG_SUPPORTED");
@@ -179,8 +217,12 @@ static int sctp_socket(void)
 	return fd;
 }
 
+/* @pr: 0 for a reliable message, else the PR-SCTP policy, with a lifetime
+ * of UNSENT_TTL for SCTP_PR_SCTP_TTL and one retransmission for
+ * SCTP_PR_SCTP_RTX.
+ */
 static void send_msg(int fd, int sid, bool uo, const void *buf, size_t len,
-		     bool pr)
+		     int pr)
 {
 	union {
 		char buf[CMSG_SPACE(sizeof(struct sctp_sndinfo)) +
@@ -207,18 +249,15 @@ static void send_msg(int fd, int sid, bool uo, const void *buf, size_t len,
 	si->snd_flags = uo ? SCTP_UNORDERED : 0;
 
 	if (pr) {
-		/* Abandon once the chunk would need a second retransmission:
-		 * only a chunk that is lost again after being retransmitted
-		 * qualifies, so abandonment does not depend on timing.
-		 */
 		msg.msg_controllen += CMSG_SPACE(sizeof(*pi));
 		cm = CMSG_NXTHDR(&msg, cm);
 		cm->cmsg_level = IPPROTO_SCTP;
 		cm->cmsg_type = SCTP_PRINFO;
 		cm->cmsg_len = CMSG_LEN(sizeof(*pi));
 		pi = (struct sctp_prinfo *)CMSG_DATA(cm);
-		pi->pr_policy = SCTP_PR_SCTP_RTX;
-		pi->pr_value = 1;
+		pi->pr_policy = pr;
+		pi->pr_value = pr == SCTP_PR_SCTP_TTL ?
+			       (t->ttl ?: UNSENT_TTL) : 1;
 	}
 
 	if (sendmsg(fd, &msg, 0) != (ssize_t)len)
@@ -238,31 +277,47 @@ static long long now_ms(void)
 	return ts.tv_sec * 1000LL + ts.tv_nsec / 1000000;
 }
 
-/* Wait until the client has abandoned @n sent messages. */
-static bool wait_abandoned(int fd, unsigned int n)
+/* When to give up waiting, allowing for a T3-rtx backoff at a longer RTO. */
+static long long deadline(void)
 {
-	long long end = now_ms() + TIMEOUT_MS;
+	return now_ms() + TIMEOUT_MS + 2 * t->rto;
+}
+
+/* Wait until the client has abandoned @n messages under @policy, counting
+ * the ones abandoned before they were sent as well if @unsent.
+ */
+static bool wait_abandoned_policy(int fd, unsigned int n, int policy,
+				  bool unsent)
+{
+	long long end = deadline();
 	struct sctp_prstatus ps;
 	socklen_t len;
 
 	while (now_ms() < end) {
 		memset(&ps, 0, sizeof(ps));
-		ps.sprstat_policy = SCTP_PR_SCTP_RTX;
+		ps.sprstat_policy = policy;
 		len = sizeof(ps);
 		if (getsockopt(fd, SOL_SCTP, SCTP_PR_ASSOC_STATUS, &ps,
 			       &len) < 0)
 			die("SCTP_PR_ASSOC_STATUS");
-		if (ps.sprstat_abandoned_sent >= n)
+		if (ps.sprstat_abandoned_sent +
+		    (unsent ? ps.sprstat_abandoned_unsent : 0) >= n)
 			return true;
 		usleep(10000);
 	}
 	return false;
 }
 
+/* Wait until the client has abandoned @n sent messages. */
+static bool wait_abandoned(int fd, unsigned int n)
+{
+	return wait_abandoned_policy(fd, n, SCTP_PR_SCTP_RTX, false);
+}
+
 /* Wait for a notification of @type on @fd, discarding anything else. */
 static bool wait_event(int fd, int type)
 {
-	long long end = now_ms() + TIMEOUT_MS;
+	long long end = deadline();
 	union {
 		char data[256];
 		union sctp_notification sn;
@@ -293,12 +348,48 @@ static bool wait_event(int fd, int type)
 	return false;
 }
 
+/* Count the SCTP_SEND_FAILED_EVENTs of one message by whether each
+ * fragment was sent. They are queued together, when the message is freed.
+ */
+static void count_send_failed(int fd, int *sent, int *unsent)
+{
+	long long end = deadline();
+	union {
+		char data[4096];
+		union sctp_notification sn;
+	} buf;
+	int flags = 0;
+
+	*sent = 0;
+	*unsent = 0;
+	for (;;) {
+		struct pollfd pfd = { .fd = fd, .events = POLLIN };
+		struct iovec iov = { buf.data, sizeof(buf.data) };
+		struct msghdr msg = { .msg_iov = &iov, .msg_iovlen = 1 };
+		long long left = end - now_ms();
+
+		if (!flags && (left <= 0 || poll(&pfd, 1, left) <= 0))
+			break;
+		if (recvmsg(fd, &msg, flags) <= 0)
+			break;
+		if (!(msg.msg_flags & MSG_NOTIFICATION) ||
+		    buf.sn.sn_header.sn_type != SCTP_SEND_FAILED_EVENT)
+			continue;
+		if (buf.sn.sn_send_failed_event.ssf_flags == SCTP_DATA_UNSENT)
+			(*unsent)++;
+		else
+			(*sent)++;
+		/* The rest are queued already. */
+		flags = MSG_DONTWAIT;
+	}
+}
+
 /* Request an SSN/TSN association reset. The sender refuses while it still
  * has data queued or in flight, so retry until that has been acked.
  */
 static void reset_assoc(int fd)
 {
-	long long end = now_ms() + TIMEOUT_MS;
+	long long end = deadline();
 	sctp_assoc_t id = 0;
 
 	while (setsockopt(fd, SOL_SCTP, SCTP_RESET_ASSOC, &id, sizeof(id))) {
@@ -314,7 +405,7 @@ static void reset_assoc(int fd)
  */
 static bool wait_acked(int fd)
 {
-	long long end = now_ms() + TIMEOUT_MS;
+	long long end = deadline();
 	struct sctp_status st;
 	socklen_t len;
 
@@ -369,6 +460,8 @@ static void check_msg(struct server_state *s, int sid)
 	size_t i;
 
 	s->len[sid] = 0;
+	if (sid == 0 && len == sizeof(WARMUP) && !memcmp(m, WARMUP, len))
+		return;
 	if (sid == 0 && len == sizeof(MARKER) && !memcmp(m, MARKER, len)) {
 		s->marker = true;
 		return;
@@ -389,7 +482,7 @@ static void check_msg(struct server_state *s, int sid)
 	} else if (sid == 1 && len > sizeof(UO_MARKER) &&
 		   !memcmp(m + len - sizeof(UO_MARKER), UO_MARKER,
 			   sizeof(UO_MARKER))) {
-		printf("unordered marker appended to the abandoned message\n");
+		printf("marker on stream 1 appended to the abandoned message\n");
 	} else if (sid == 1 && t->small_len) {
 		printf("abandoned message delivered (%zu bytes)\n", len);
 	} else {
@@ -402,7 +495,7 @@ static void check_msg(struct server_state *s, int sid)
 static bool server_recv(int fd, struct server_state *s,
 			bool (*done)(const struct server_state *s))
 {
-	long long end = now_ms() + TIMEOUT_MS;
+	long long end = deadline();
 	static union {
 		char buf[CMSG_SPACE(sizeof(struct sctp_rcvinfo))];
 		struct cmsghdr align;
@@ -490,7 +583,7 @@ static bool got_big(const struct server_state *s)
 
 static bool got_all(const struct server_state *s)
 {
-	return ((s->big || t->pdapi) && s->marker &&
+	return ((s->big || t->pdapi || t->unsent_tail) && s->marker &&
 		(!t->uo_marker || s->uo_marker) &&
 		(!t->expect_pd_abort || s->pd_aborts[1])) || s->errors;
 }
@@ -534,7 +627,7 @@ int main(int argc, char **argv)
 	struct server_state s = {};
 	unsigned char *big, *small;
 	int lfd, sfd, cfd, i;
-	bool ok;
+	bool ok, skip = false;
 	long rxq;
 
 	if (argc != 3) {
@@ -556,10 +649,34 @@ int main(int argc, char **argv)
 		       sizeof(t->pd_point), "SCTP_PARTIAL_DELIVERY_POINT");
 		subscribe(lfd, SCTP_PARTIAL_DELIVERY_EVENT);
 	}
+	if (t->unsent_tail) {
+		/* One SACK for the first flight, so that none of it is still
+		 * in flight when the message is abandoned.
+		 */
+		struct sctp_sack_info si = {
+			.sack_assoc_id = SCTP_FUTURE_ASSOC,
+			.sack_delay = 10,
+			.sack_freq = 64,
+		};
+
+		setopt(lfd, SCTP_DELAYED_SACK, &si, sizeof(si),
+		       "SCTP_DELAYED_SACK");
+	}
 	if (bind(lfd, (struct sockaddr *)&sa, sizeof(sa)) || listen(lfd, 1))
 		die("bind/listen");
 
 	cfd = client_socket(argv[1]);
+	if (t->unsent_tail)
+		subscribe(cfd, SCTP_SEND_FAILED_EVENT);
+	if (t->small_len > PD_LEN) {
+		/* Room for the whole message, and for a SEND_FAILED event,
+		 * with its data, for each fragment.
+		 */
+		i = 4 * t->small_len;
+		if (setsockopt(cfd, SOL_SOCKET, SO_SNDBUFFORCE, &i, sizeof(i)) ||
+		    setsockopt(cfd, SOL_SOCKET, SO_RCVBUFFORCE, &i, sizeof(i)))
+			die("SO_SNDBUFFORCE/SO_RCVBUFFORCE");
+	}
 	set_assoc_opt(cfd, SCTP_MAXSEG, MAXSEG, "SCTP_MAXSEG");
 	/* Round robin, so that the small message is sent between fragments
 	 * of the big one.
@@ -581,14 +698,14 @@ int main(int argc, char **argv)
 		die("accept");
 
 	big = malloc(BIG_LEN);
-	small = malloc(PD_LEN);
+	small = malloc(t->small_len > PD_LEN ? t->small_len : PD_LEN);
 	s.buf[0] = malloc(BUF_LEN);
 	s.buf[1] = malloc(BUF_LEN);
 	if (!big || !small || !s.buf[0] || !s.buf[1])
 		die("malloc");
 	for (i = 0; i < BIG_LEN; i++)
 		big[i] = pattern(i);
-	memset(small, 's', PD_LEN);
+	memset(small, 's', t->small_len > PD_LEN ? t->small_len : PD_LEN);
 
 	if (t->reset_pending) {
 		/* A message partly received on stream 0, not in partial
@@ -597,8 +714,8 @@ int main(int argc, char **argv)
 		 * every I-FORWARD-TSN, so both are still pending on the
 		 * server when the reset is done.
 		 */
-		send_msg(cfd, 0, false, small, 2500, true);
-		send_msg(cfd, 1, false, small, PD_LEN, true);
+		send_msg(cfd, 0, false, small, 2500, SCTP_PR_SCTP_RTX);
+		send_msg(cfd, 1, false, small, PD_LEN, SCTP_PR_SCTP_RTX);
 		if (!wait_abandoned(cfd, 2)) {
 			printf("client: messages were not abandoned\n");
 			return KSFT_FAIL;
@@ -617,7 +734,7 @@ int main(int argc, char **argv)
 		/* MIDs start again from 0, so big reuses the MID of the
 		 * message left on stream 0 and must not be mixed with it.
 		 */
-		send_msg(cfd, 0, false, big, BIG_LEN, false);
+		send_msg(cfd, 0, false, big, BIG_LEN, 0);
 	} else if (t->pdapi) {
 		/* Two messages on stream 1, the first one in partial
 		 * delivery. nft drops a fragment of each and holds back
@@ -626,17 +743,34 @@ int main(int argc, char **argv)
 		 * I-FORWARD-TSN naming both messages, below the marker's
 		 * TSN.
 		 */
-		send_msg(cfd, 1, t->small_uo, small, PD_LEN, true);
-		send_msg(cfd, 1, t->small_uo, small, 3000, true);
+		send_msg(cfd, 1, t->small_uo, small, PD_LEN, SCTP_PR_SCTP_RTX);
+		send_msg(cfd, 1, t->small_uo, small, 3000, SCTP_PR_SCTP_RTX);
 		if (!wait_abandoned(cfd, 2)) {
 			printf("client: messages were not abandoned\n");
 			return KSFT_FAIL;
 		}
+	} else if (t->unsent_tail) {
+		/* The first flight is acked after the lifetime runs out,
+		 * and the rest of the message is never sent.
+		 */
+		/* The first DATA chunk of an association is acked right
+		 * away, so get it out of the way first.
+		 */
+		send_msg(cfd, 0, false, WARMUP, sizeof(WARMUP), 0);
+		if (!wait_acked(cfd)) {
+			printf("client: warmup not acked\n");
+			return KSFT_FAIL;
+		}
+		send_msg(cfd, 1, false, small, t->small_len, SCTP_PR_SCTP_TTL);
+		if (!wait_abandoned_policy(cfd, 1, SCTP_PR_SCTP_TTL, true)) {
+			printf("client: message was not abandoned\n");
+			return KSFT_FAIL;
+		}
 	} else {
-		send_msg(cfd, 0, t->big_uo, big, BIG_LEN, false);
+		send_msg(cfd, 0, t->big_uo, big, BIG_LEN, 0);
 		if (t->small_len)
 			send_msg(cfd, 1, t->small_uo, small, t->small_len,
-				 true);
+				 SCTP_PR_SCTP_RTX);
 	}
 
 	if (t->reset && !t->reset_pending) {
@@ -649,14 +783,15 @@ int main(int argc, char **argv)
 			return KSFT_FAIL;
 		}
 	}
-	send_msg(cfd, 0, false, MARKER, sizeof(MARKER), false);
+	send_msg(cfd, 0, false, MARKER, sizeof(MARKER), 0);
 
-	if (t->small_len && !wait_abandoned(cfd, 1)) {
+	if (t->small_len && !t->unsent_tail && !wait_abandoned(cfd, 1)) {
 		printf("client: small message was not abandoned\n");
 		return KSFT_FAIL;
 	}
 	if (t->uo_marker)
-		send_msg(cfd, 1, true, UO_MARKER, sizeof(UO_MARKER), false);
+		send_msg(cfd, 1, !t->unsent_tail, UO_MARKER,
+			 sizeof(UO_MARKER), 0);
 
 	ok = server_recv(sfd, &s, got_all);
 	if (!wait_acked(cfd)) {
@@ -665,12 +800,27 @@ int main(int argc, char **argv)
 	}
 	rxq = assoc_rx_queue();
 
-	if (!s.big && !t->pdapi)
+	if (t->unsent_tail) {
+		int sent, unsent;
+
+		count_send_failed(cfd, &sent, &unsent);
+		if (!sent && unsent) {
+			/* Skip, unless the other checks fail. */
+			printf("client: message expired before any of it was sent\n");
+			skip = true;
+		} else if (!sent || !unsent) {
+			printf("client: %d fragments reported sent, %d unsent\n",
+			       sent, unsent);
+			ok = false;
+		}
+	}
+
+	if (!s.big && !t->pdapi && !t->unsent_tail)
 		printf("big message not delivered intact\n");
 	if (!s.marker)
 		printf("marker not delivered\n");
 	if (t->uo_marker && !s.uo_marker)
-		printf("unordered marker not delivered as its own message\n");
+		printf("marker on stream 1 not delivered as its own message\n");
 	if (s.pd_aborts[0] || (s.pd_aborts[1] && !t->expect_pd_abort)) {
 		printf("unexpected partial delivery abort\n");
 		ok = false;
@@ -695,5 +845,7 @@ int main(int argc, char **argv)
 		ok = false;
 	}
 
-	return ok && !s.errors ? KSFT_PASS : KSFT_FAIL;
+	if (!ok || s.errors)
+		return KSFT_FAIL;
+	return skip ? KSFT_SKIP : KSFT_PASS;
 }
diff --git a/tools/testing/selftests/net/sctp_ifwdtsn.sh b/tools/testing/selftests/net/sctp_ifwdtsn.sh
index e745d67b3b79..3922007199db 100755
--- a/tools/testing/selftests/net/sctp_ifwdtsn.sh
+++ b/tools/testing/selftests/net/sctp_ifwdtsn.sh
@@ -24,6 +24,10 @@ ALL_TESTS="
 	test_reset_pending_cli
 	test_pdapi
 	test_pdapi_uo
+	test_unsent_tail
+	test_unsent_tail_data
+	test_unsent_tail_long
+	test_unsent_tail_long_data
 "
 
 # nft matches on the first chunk of a packet: chunk type at byte 12 of the
@@ -69,7 +73,7 @@ setup()
 		setup_cmd ip -n "$ns" link set veth0 gso_max_size 1500 up ||
 			return
 		setup_cmd tc -n "$ns" qdisc add dev veth0 root netem \
-			delay 50ms || return
+			delay "${NETEM_DELAY:-50ms}" || return
 		setup_cmd ip netns exec "$ns" sysctl -wq \
 			net.sctp.intl_enable=1 net.sctp.prsctp_enable=1 \
 			net.sctp.reconf_enable=1 || return
@@ -218,6 +222,36 @@ test_pdapi_uo()
 		"$NFT_PDAPI"
 }
 
+# A PR-SCTP message whose lifetime runs out after its first fragments were
+# sent and acked: the rest are never sent, so the client must skip the
+# message with a FORWARD TSN. Otherwise the server waits for it forever,
+# and the next message on its stream is never delivered.
+test_unsent_tail()
+{
+	run_helper unsent_tail \
+		"expired message is skipped when only partly sent"
+}
+
+test_unsent_tail_data()
+{
+	run_helper unsent_tail_data \
+		"expired message is skipped when only partly sent (DATA)"
+}
+
+# The same with more fragments than the server's TSN map holds: a FORWARD
+# TSN past the map is dropped, so the client has to skip them in steps.
+test_unsent_tail_long()
+{
+	NETEM_DELAY=500ms run_helper unsent_tail_long \
+		"expired message longer than the TSN map is skipped"
+}
+
+test_unsent_tail_long_data()
+{
+	NETEM_DELAY=500ms run_helper unsent_tail_long_data \
+		"expired message longer than the TSN map is skipped (DATA)"
+}
+
 require_command nft
 require_command tc
 modprobe -q sctp
-- 
2.47.3

