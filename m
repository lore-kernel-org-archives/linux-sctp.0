Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196305;
	b=4T18LEpMJCHA0NDZarS18wMAaFmkySL6cKFyULFMdJYzHoZvLAdcs09rNkTT8NPKygzZ
	 gh77HNxJWDK1O9ucEINs5ShD38rPSsNhOAT9iMdHr7eoMrGK9FnItFm9XFYSSeiDICwmm
	 gir8HVU/1d67wEohaSkxlvU1eUuj6gM3zDy6sYkP4sNEVi48Kd3g9x5slHSQxeOZgooDJ
	 TZgLNOeCXG5WDCH/dlZ1in0VoB5Pha6DPlDASont8zAaY3wePbpNoKBBaS6CWDIejYy4i
	 2Wlv8BYheqWz1TkqSvcSASrHZtmMFZ8uQyDbVqy/E60s4ZJx9PuIUJmNCtBgvlnpJCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mT74IDI6H9gllUiFAUJi7UppoXtUAfqXd3MSd9irDSw=;
	b=xZ8pI19uuzLqSI46ngPIcEg0VnMW11Lx9UzNeNA0i7f1zTI4Ai9gK3wNikdrgZmSAEtB
	 Lqq9TggC/4lSaOX5C5FVpZfpNpzBUbzvUhuDVIb41N5RNc8KX+aaPGNvfrredkivdsp8L
	 ULxzYpPQY+C0FcZdKraUoO7VqVsItX2KMpF2Hpy358fGNxnaPk304Iv60yXrv8pH9BuDs
	 Sw6gJ76H6C2eH1/xotdp3SojeE+h0PtyNi7iViiG5NG4QaDTyypk6B6A6jX0kaDJwPHzO
	 82RCl6Cpk6dwJH2atwE8QS7QxNN0cMt4NlZ9/KlfYUuMUUnzTO5zIadtvar64ZE6o9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vv25DHCD;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0DB6606A6A6
	for <linux-sctp@vger.kernel.org>; Sun, 13 Dec 2026 21:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0DB6606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vv25DHCD
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38699cf08dfso3986349eec.1
        for <linux-sctp@vger.kernel.org>; Sun, 13 Dec 2026 13:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196304; x=1797801104; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mT74IDI6H9gllUiFAUJi7UppoXtUAfqXd3MSd9irDSw=;
        b=Vv25DHCDBSdAxGEYzU+LQLdZ199Cy6bhRcMNuh0Ffj2Z2yIHQ4vm2Jn5aBnXrGTUsd
         aTXb2KQvtf24dK2ds1melPk+6TpUuVFQAGcWxuobVdjbc5h1OqYEqPAVci2cD4k+yChn
         FDKqFsz+luwbxkmUxr83UP+9Fze/XaXJcQa1UPpDi07D2qCb7CA8KxSy7MeRv3qq3LLR
         MWbkOe46OKTOZOGiu51bbjc+bq1qI49UCfeREo2uj5MHL3/y9HRavkd5WczjdOr85dLS
         Jxo3U9w0KpYRrkU2QkIyk65s//nKccZmyz6hZ14PAwhiCPZDJSZWssCKBsDqFhkgbabE
         leMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196304; x=1797801104;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mT74IDI6H9gllUiFAUJi7UppoXtUAfqXd3MSd9irDSw=;
        b=sZjnwW/xBs3fotgYcQ1hTeFgTC67/utgN2zyQqWlda+E+4kT9zC4dse+DoE/OwiR22
         yN8YCtbA0f8LI7vn8JH2ITax9wthlAn3x7brXGCTGdywZUT1fqlR8Dshsb/gA2TdrKSU
         9X4FhlqAmrt0bN5vVbno60jo5wqU/DmY16Nz4dfjAp3BqMApN27B2SM5Wlg/xvCTjOOZ
         rERiNJMzItF54eMZk7MzyjKcVjsTbGhaWKBqP7p9SoT/kWjlOf5q4X62+WRmwa6wUMUc
         cd2v4+z6rTaiPAPok9pomHX6pYeWWmXZlMw1moaRK32lPrqMKtMMv4DRoRWZhhZYu2HG
         FvYw==
X-Forwarded-Encrypted: i=1; AL+hErEkIYeHkcBbU59hxHG3ryrV/F9WyB0Ee6Lc91LpUjvVto815DEMQKvK1O89nMrs+/iMagVcJ53JPF3Y@vger.kernel.org
X-Gm-Message-State: AB4q+uGl7NSqPLJB6GGrp3UnX9/pSSs9CZL7D0EGyiRffKc59InNn7Zm
	EshD3E1ruAgc9qaoIlqu0uMt+DaSgqwN4M+j7ktzZp/wgbl5QXRD5Qy7
X-Gm-Gg: AZFdTZcCJfHa6Zo1fyYyemA3g5obYvJdWL7W7F+P68O6onCJ7CCbz+F99bNPDxaf8xf
	IgYAA/lmDRPDIiYuJ0oO86yvLWF0At82IeSenGoFCAwjPzvYOZ3AmxAffAUNVCVK/8jO3QFa8GZ
	4ItesKeBkMQvyo2S5zqmFsS+BpoLYpIomSp+Q2FoWl/CaMWmp2bFU4yi8jyW854CdGpL1/73coK
	a0L4kg1CSGrmRXJlb868/MSylePgV6An5CdB2MkcNdFxTmsMKyMBwkXU6hjr1c35SzLtpEl9eRj
	KfvYRBLZUFxo3B+wrR0wHddpvK+QdDi0Br7HIxHJeWKYTF3MeyRq5sVeCoHgKpOH6rX+hriE8bZ
	0oPygqfk8udHqqFFJ2xXoz4SLlalHKi+qhWFFFpQh3OhOaD9pTU2QxnxKOorKWrOCmblfUfH/FD
	SPTbi8070J4NTX2kWu1qyFoPxscBqlYtDWbbwE8LQC5jaXtLdFA79BBO8QEucq9lc5vAKhgh2oF
	L32rzQObyBYqSXJeSYbGdYd/ymt/vBHW0UcSUro+pjwbs5NKE4qYFB3s80LLKR2KMb4E4lidde+
	wbhizGvMePsq7IXbTW7mBO3Lv4jhP3bJXfEuBRtKvFgmMQZuROwKUaOkqJEZa1tBcWmTu55pSa2
	XrVTo9xikzsz0dTJSQgfmq2r62fkkZHJ1QmIHlm1NRfkxfnVJkVkEPmeq
X-Received: by 2002:a05:7300:dc0d:b0:389:9662:df38 with SMTP id 5a478bee46e88-389fc804e18mr5165951eec.5.1797196304108;
        Sun, 13 Dec 2026 13:11:44 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm23146750eec.3.2026.12.13.13.11.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:11:43 -0800 (PST)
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
Subject: [PATCH net 8/9] selftests: net: sctp: test RTT measurement after the timed chunk is abandoned
Date: Sun, 13 Dec 2026 13:11:20 -0800
Message-ID: <20261213211121.1036527-9-austin.linux@gmail.com>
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

Add cases to sctp_ifwdtsn in which PR-SCTP abandons the chunk the
client is timing for RTT: a short message whose lifetime runs out
while all of it is in flight, acked by the server's delayed SACK only
afterwards.  The link delay then goes from 50 ms to 150 ms each way,
and after eight more round trips the client's smoothed RTT has to have
risen to at least 1.5 times its old value.  If the abandoned chunk is
still taken to be timed, no later chunk is, and the RTT and RTO stay
where they were.  SCTP_GET_PEER_ADDR_INFO reports the smoothed RTT in
jiffies, not in milliseconds, so the test only compares it with itself.

rtt_abandon runs this with I-DATA and rtt_abandon_data with DATA.

rtt_abandon_t3 has nft drop the message instead, so that T3-rtx finds
it expired, and rtt_abandon_prio drops it and sends a message of higher
priority that doesn't fit in the send buffer with it, so that it is
pruned.

All four run with an RTO.Min of 1 s, above the new round trip, so that
no ping is retransmitted and each gives an RTT sample.  All but
rtt_abandon_prio skip if the message expires before any of it is sent,
as then no chunk of it was timed.  The message rtt_abandon_prio prunes
has no lifetime.

Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 tools/testing/selftests/net/sctp_ifwdtsn.c  | 135 +++++++++++++++++++-
 tools/testing/selftests/net/sctp_ifwdtsn.sh |  36 ++++++
 2 files changed, 166 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/net/sctp_ifwdtsn.c b/tools/testing/selftests/net/sctp_ifwdtsn.c
index dea6eaa2a449..f07421f9b60c 100644
--- a/tools/testing/selftests/net/sctp_ifwdtsn.c
+++ b/tools/testing/selftests/net/sctp_ifwdtsn.c
@@ -20,6 +20,9 @@
  * message has more fragments than the server's TSN map can hold, so it
  * takes more than one FORWARD TSN to skip.
  *
+ * The rtt_abandon tests abandon the chunk the client is timing for RTT,
+ * raise the link delay, and check that the client measures the new RTT.
+ *
  * The reset_pending tests instead leave a partly received PR-SCTP message
  * on each stream, the one on stream 1 in partial delivery, before the
  * reset; the pdapi tests abandon two messages on stream 1, the first one
@@ -59,6 +62,10 @@
 #define MARKER		"marker"
 #define UO_MARKER	"uo-marker"
 #define WARMUP		"warmup"
+#define RTT_PINGS	8	/* RTT samples taken after the delay change */
+#define RTT_DELAY	"150ms"	/* each way, up from 50ms */
+#define RTT_RTO		1000	/* ms, above the new RTT, so no ping is resent */
+#define RTT_PRIO_LEN	20000	/* half the send buffer in rtt_abandon_prio */
 #define PD_LEN		20000	/* message in partial delivery on stream 1 */
 #define UNSENT_LEN	20000	/* unsent_tail message: 20 fragments */
 /* unsent_tail_long message: more fragments than the 4096 TSN map */
@@ -86,6 +93,14 @@ struct test {
 	bool no_intl;		/* DATA instead of I-DATA */
 	int ttl;		/* PR-SCTP lifetime if not UNSENT_TTL */
 	int rto;		/* RTO.Initial and RTO.Min if not 300 ms */
+	int rtt_abandon;	/* abandon the chunk timed for RTT, see below */
+};
+
+/* Where the chunk timed for RTT is abandoned. */
+enum {
+	RTT_SACK = 1,	/* the SACK acking it finds it expired */
+	RTT_T3,		/* T3-rtx finds it expired */
+	RTT_PRIO,	/* pruned for a message of higher priority */
 };
 
 static const struct test tests[] = {
@@ -114,6 +129,11 @@ static const struct test tests[] = {
 	{ .name = "unsent_tail_long_data", .small_len = UNSENT_LONG_LEN,
 	  .uo_marker = true, .unsent_tail = true, .no_intl = true,
 	  .ttl = UNSENT_LONG_TTL, .rto = UNSENT_LONG_RTO },
+	{ .name = "rtt_abandon", .rtt_abandon = RTT_SACK, .rto = RTT_RTO },
+	{ .name = "rtt_abandon_data", .rtt_abandon = RTT_SACK, .no_intl = true,
+	  .rto = RTT_RTO },
+	{ .name = "rtt_abandon_t3", .rtt_abandon = RTT_T3, .rto = RTT_RTO },
+	{ .name = "rtt_abandon_prio", .rtt_abandon = RTT_PRIO, .rto = RTT_RTO },
 };
 
 static const struct test *t;
@@ -218,8 +238,9 @@ static int sctp_socket(void)
 }
 
 /* @pr: 0 for a reliable message, else the PR-SCTP policy, with a lifetime
- * of UNSENT_TTL for SCTP_PR_SCTP_TTL and one retransmission for
- * SCTP_PR_SCTP_RTX.
+ * of UNSENT_TTL for SCTP_PR_SCTP_TTL, one retransmission for
+ * SCTP_PR_SCTP_RTX, and for SCTP_PR_SCTP_PRIO a priority that lets a
+ * message on stream 0 prune one on stream 1.
  */
 static void send_msg(int fd, int sid, bool uo, const void *buf, size_t len,
 		     int pr)
@@ -256,8 +277,12 @@ static void send_msg(int fd, int sid, bool uo, const void *buf, size_t len,
 		cm->cmsg_len = CMSG_LEN(sizeof(*pi));
 		pi = (struct sctp_prinfo *)CMSG_DATA(cm);
 		pi->pr_policy = pr;
-		pi->pr_value = pr == SCTP_PR_SCTP_TTL ?
-			       (t->ttl ?: UNSENT_TTL) : 1;
+		if (pr == SCTP_PR_SCTP_TTL)
+			pi->pr_value = t->ttl ?: UNSENT_TTL;
+		else if (pr == SCTP_PR_SCTP_PRIO)
+			pi->pr_value = sid + 1;
+		else
+			pi->pr_value = 1;
 	}
 
 	if (sendmsg(fd, &msg, 0) != (ssize_t)len)
@@ -598,6 +623,94 @@ static bool release_hold(void)
 	return true;
 }
 
+/* The client's smoothed RTT to the server, in jiffies. */
+static int client_srtt(int fd)
+{
+	struct sctp_paddrinfo pi = {};
+	socklen_t len = sizeof(pi);
+	struct sockaddr_in *sin = (struct sockaddr_in *)&pi.spinfo_address;
+
+	sin->sin_family = AF_INET;
+	sin->sin_port = htons(SRV_PORT);
+	inet_pton(AF_INET, SRV_ADDR, &sin->sin_addr);
+	if (getsockopt(fd, SOL_SCTP, SCTP_GET_PEER_ADDR_INFO, &pi, &len) < 0)
+		die("SCTP_GET_PEER_ADDR_INFO");
+	return pi.spinfo_srtt;
+}
+
+/* Set the netem delay on veth0 in the server's netns and in @netns. */
+static bool set_delay(const char *netns, const char *delay)
+{
+	const char *fmt = "tc %s %s qdisc change dev veth0 root netem delay %s";
+	char cmd[256];
+
+	snprintf(cmd, sizeof(cmd), fmt, "", "", delay);
+	if (!system(cmd)) {
+		snprintf(cmd, sizeof(cmd), fmt, "-n", netns, delay);
+		if (!system(cmd))
+			return true;
+	}
+	printf("failed to change the link delay\n");
+	return false;
+}
+
+/* After the chunk being timed is abandoned, the client has to time later
+ * chunks and pick up the higher RTT.
+ */
+static int test_rtt_abandon(int cfd, const char *netns,
+			    const unsigned char *small)
+{
+	int i, srtt, new_srtt, policy = SCTP_PR_SCTP_TTL;
+
+	switch (t->rtt_abandon) {
+	case RTT_SACK:	/* acked only after the lifetime runs out */
+	case RTT_T3:	/* nft drops it, so no SACK comes before T3-rtx */
+		send_msg(cfd, 1, false, small, 3 * MAXSEG, SCTP_PR_SCTP_TTL);
+		break;
+	case RTT_PRIO:
+		/* nft drops the first, and the second doesn't fit in the
+		 * send buffer with it.
+		 */
+		policy = SCTP_PR_SCTP_PRIO;
+		send_msg(cfd, 1, false, small, RTT_PRIO_LEN, policy);
+		send_msg(cfd, 0, false, small, RTT_PRIO_LEN, policy);
+		break;
+	}
+	if (!wait_abandoned_policy(cfd, 1, policy, true) ||
+	    !wait_acked(cfd)) {
+		printf("client: message was not abandoned\n");
+		return KSFT_FAIL;
+	}
+	/* Only a chunk that was sent can have been timed.  A message with
+	 * a lifetime can expire first; the prioritized one can't.
+	 */
+	if (!wait_abandoned_policy(cfd, 1, policy, false)) {
+		printf("client: message was abandoned before it was sent\n");
+		return t->rtt_abandon == RTT_PRIO ? KSFT_FAIL : KSFT_SKIP;
+	}
+	srtt = client_srtt(cfd);
+	if (!set_delay(netns, RTT_DELAY))
+		return KSFT_FAIL;
+	for (i = 0; i < RTT_PINGS; i++) {
+		send_msg(cfd, 0, false, MARKER, sizeof(MARKER), 0);
+		if (!wait_acked(cfd)) {
+			printf("client: data not acked\n");
+			return KSFT_FAIL;
+		}
+	}
+	/* spinfo_srtt is in jiffies, so compare it with itself: the new
+	 * round trip is three times the old, and the pings take the SRTT
+	 * to over twice its old value.
+	 */
+	new_srtt = client_srtt(cfd);
+	printf("srtt %d before the delay change, %d after\n", srtt, new_srtt);
+	if (new_srtt <= srtt || 2 * new_srtt < 3 * srtt) {
+		printf("client did not measure the new RTT\n");
+		return KSFT_FAIL;
+	}
+	return KSFT_PASS;
+}
+
 static int client_socket(const char *netns)
 {
 	int self, other, fd;
@@ -649,7 +762,7 @@ int main(int argc, char **argv)
 		       sizeof(t->pd_point), "SCTP_PARTIAL_DELIVERY_POINT");
 		subscribe(lfd, SCTP_PARTIAL_DELIVERY_EVENT);
 	}
-	if (t->unsent_tail) {
+	if (t->unsent_tail || t->rtt_abandon) {
 		/* One SACK for the first flight, so that none of it is still
 		 * in flight when the message is abandoned.
 		 */
@@ -668,6 +781,11 @@ int main(int argc, char **argv)
 	cfd = client_socket(argv[1]);
 	if (t->unsent_tail)
 		subscribe(cfd, SCTP_SEND_FAILED_EVENT);
+	if (t->rtt_abandon == RTT_PRIO) {
+		i = RTT_PRIO_LEN;
+		if (setsockopt(cfd, SOL_SOCKET, SO_SNDBUFFORCE, &i, sizeof(i)))
+			die("SO_SNDBUFFORCE");
+	}
 	if (t->small_len > PD_LEN) {
 		/* Room for the whole message, and for a SEND_FAILED event,
 		 * with its data, for each fragment.
@@ -749,6 +867,13 @@ int main(int argc, char **argv)
 			printf("client: messages were not abandoned\n");
 			return KSFT_FAIL;
 		}
+	} else if (t->rtt_abandon) {
+		send_msg(cfd, 0, false, WARMUP, sizeof(WARMUP), 0);
+		if (!wait_acked(cfd)) {
+			printf("client: warmup not acked\n");
+			return KSFT_FAIL;
+		}
+		return test_rtt_abandon(cfd, argv[1], small);
 	} else if (t->unsent_tail) {
 		/* The first flight is acked after the lifetime runs out,
 		 * and the rest of the message is never sent.
diff --git a/tools/testing/selftests/net/sctp_ifwdtsn.sh b/tools/testing/selftests/net/sctp_ifwdtsn.sh
index 3922007199db..bbdbb0e2e243 100755
--- a/tools/testing/selftests/net/sctp_ifwdtsn.sh
+++ b/tools/testing/selftests/net/sctp_ifwdtsn.sh
@@ -28,6 +28,10 @@ ALL_TESTS="
 	test_unsent_tail_data
 	test_unsent_tail_long
 	test_unsent_tail_long_data
+	test_rtt_abandon
+	test_rtt_abandon_data
+	test_rtt_abandon_t3
+	test_rtt_abandon_prio
 "
 
 # nft matches on the first chunk of a packet: chunk type at byte 12 of the
@@ -252,6 +256,38 @@ test_unsent_tail_long_data()
 		"expired message longer than the TSN map is skipped (DATA)"
 }
 
+# A PR-SCTP message is abandoned while the client is timing one of its
+# chunks for RTT. The client must time later chunks, and pick up the
+# higher RTT after the link delay goes up.
+test_rtt_abandon()
+{
+	NETEM_DELAY=50ms run_helper rtt_abandon \
+		"RTT is measured after the timed chunk is abandoned"
+}
+
+test_rtt_abandon_data()
+{
+	NETEM_DELAY=50ms run_helper rtt_abandon_data \
+		"RTT is measured after the timed chunk is abandoned (DATA)"
+}
+
+# The same, with nft dropping the message so that T3-rtx abandons it.
+test_rtt_abandon_t3()
+{
+	NETEM_DELAY=50ms run_helper rtt_abandon_t3 \
+		"RTT is measured after T3-rtx abandons the timed chunk" \
+		"$NFT_SCTP $NFT_CHUNK_IDATA $NFT_SID1 drop"
+}
+
+# The same, with the message pruned for one of higher priority when the
+# send buffer is full.
+test_rtt_abandon_prio()
+{
+	NETEM_DELAY=50ms run_helper rtt_abandon_prio \
+		"RTT is measured after the timed chunk is pruned" \
+		"$NFT_SCTP $NFT_CHUNK_IDATA $NFT_SID1 drop"
+}
+
 require_command nft
 require_command tc
 modprobe -q sctp
-- 
2.47.3

