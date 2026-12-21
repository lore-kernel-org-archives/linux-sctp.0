Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812165;
	b=oC/124pEVcCNGGAgFbxtCFneZbEu1cIuT0l7W+NB7Cu+cf0u/Hd+bMOd7hV6si5k0imM
	 hU83Lbzfh614mtjnB+Be0VbF3Wg7Um2bnmbX6PB2Vz3puhcxIOLGWx92eS1X6LSI0hHOI
	 U/y5dM0fa4ILMIqhku68qFuSxMZEqREgxcfOHbeGjFQjBZdCo/axgDKpf3Kh2l5nB5uRB
	 J+Vu3kg0CaxCTiLdQQaWCQJCndrZhYX8tIlcpTN1NznVUuj/L4qe0S6SIaZNYpUlctSN1
	 KelHkJSSTPHo8g14RCKW3kOcaWIkpoNMwc17lSTypGMQyh9lG6dmPRV+e33y2qDAgoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6Mow0PJ3ZqVWexyoJIlyuMvSFf8SL19tYpI6e/FuXu0=;
	b=C8Q2QTpVy/AtuHiPNxdRTc+gzPf2Mxj/dskqMYrQpomYjLlZy/S4QkfYgP9pa9stuRCb
	 0t+xA7FGD9bOgjhs0T4lG9daLwKPLlibTQVdXozxNoNYN6KIj3N5s1RgwPprR68GkSsVV
	 3oglNt1+i4RI+6TP1Qdix6Vttx+Yc/DSAJt4X8HQA0pMx0pIquWX9q/mrVrP8uavh6vl3
	 wEIv/mIXf6O0P3Qu/LHg5Q/GeaNpel1lZ35GUqWurG08e8hQXfHIG5O3CwuCNNywoU1wQ
	 TsyAKFh/AJnjn+x7STIPW7CsN2S3GBZkqGEEX5LFkOWvbBL1s6qS0OuSn6cBU+orjNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kM417Lxk;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF1E606A337
	for <linux-sctp@vger.kernel.org>; Mon, 21 Dec 2026 00:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEF1E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kM417Lxk
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so1703060c88.0
        for <linux-sctp@vger.kernel.org>; Sun, 20 Dec 2026 16:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797812163; x=1798416963; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Mow0PJ3ZqVWexyoJIlyuMvSFf8SL19tYpI6e/FuXu0=;
        b=kM417LxkqpUVpig4EQzSakZJavWnq/Qkdxir3DqAkEzTmoedJJiS5qACfj1PLLWUdk
         iBem7znsmvhEKs5/D1aTD1sHCYSXy/jTZwOEfYeHmd+ddt4VvgHCkZTblZHEA+iGWebD
         SivuKDxdXQxq7MFVKOetUeEryJedJRRSp5838CpiN8qmOHijhHxW4X2qNnOS7ufT/t4g
         beEKjY7PS3qE/Lul2tHxlfJI+Nj83kNXajIcDkPEp9SyS8uPbQJ8KmnCZR1dhTJtWiqr
         rf3nEpHYcWnOXLsMrMP2rOfLA5C9bxwOfwjtzll7mngst1NiEgUzafbg1pFm2tpRUGlg
         uhAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797812163; x=1798416963;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Mow0PJ3ZqVWexyoJIlyuMvSFf8SL19tYpI6e/FuXu0=;
        b=pixlzY393z4w7Lfh2aYwe9pelnnN/QnL/IHopQWVb6Jn0uvdla2gET3xm7wVZgoHMj
         Ol0qFSP6tZfu6kUxOC1iwjBlz+2A4RSownR9yMYLRHLDvuhQ/GpXPoI5JXw7Kd/S9RmB
         rzPZVEM0B3yIBnT5LU6xE/d1Iw1QvqOkC6fZwwqP6a5eeqmQYOoqbhIcKY/eX4TG8RtV
         PXEF/S7TYy6gzerZW7t6FGAjJ2cO2RwBZ+0nQh85buyxx+MamCq9Vc4q6PiP3W2z0SE9
         JAj8Mgi6PvWxbryWDynZdPhKbCLhDkqg5mNoA/5IN8BwjN0pcsfISbIB4B2EKUCNziRd
         5g4Q==
X-Gm-Message-State: AB4q+uHbZRBAH2fxOXDxB32+zQgA71yaE2Iw5XYXAAUvY5zsBaLWA5oz
	y8osaAhHwFIzGN6d4bdIGfPeflRnQ+USgCVyzexrFaQE0sqR1NCn6ETC
X-Gm-Gg: AZFdTZcAB0gWh/FnHs9BYDr6CBXZ+3+8nnpkahbmzQOfK3xtmOkinYrSLUQ9P8w756k
	sd99qZIl5BxrSX6EpRB4Cl4kc97aIl0keXmgkhrInHp91MddoMOqzQmKDkDyoagD7785Gd3r0s0
	JyqH+oPsL0MEzQvMpaBSx+Iu0XVYW1T0p3YRoSOCANNYjlD17/tUTQhmf58700XY6GIDsHjiNBC
	9F3N5ZqY9eHyzicWmOkWr+Gv0eVa7KyuLzZM2cYynmKPTq4+WclJa2QCpJogM3WKZQiCnLR01gE
	/yR/1FV1glYNjJih/v+OEcafhiUSC/krAFjT/tQI19zZ21Ldhrhy1U4Wwp/GJzTqp+/5dQ0cHLt
	fJ+r9kkZNewmaDVOoC3pcXL8xGHtO8uQJmKLJq+G7plSUeu6yL/8yXBiSzHaiCRyRWe8ajPGwpp
	XAMto0t96/K066JmB96qrHRUJtdaVhQHQ+sulTMPMxbKGJjgPBlhCPzeAmEHA7Q6vxE0dVXP1Ga
	iVrWgQ6PWwLQHUJ40O/fD3VI2vtG6mSNfKsmVJxQMZA4QHmctGKpiDiHfvZum0Lybis89PhfuqE
	a9eUqDLeeBLnSg2yQvu4tgrp2Id7BVEr8czgbBm9TL4IEdwRMgRI/gGouLrXZOH9gWKu/HhOIU1
	tM08fUqDN1TVZA/NK8G2ZDomm36+OVIBtsf935y6bNORsmdwKbcAdaxXaPLlEr4syvGgRBLa+2g
	0t9Q==
X-Received: by 2002:a05:701a:cb8a:10b0:1b6:bd6:2e84 with SMTP id a92af1059eb24-1c14ef95871mr5389734c88.13.1797812162994;
        Sun, 20 Dec 2026 16:16:02 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm19239306c88.7.2026.12.20.16.16.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:16:02 -0800 (PST)
From: Austin Schuh <austin.linux@gmail.com>
To: Xin Long <lucien.xin@gmail.com>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>
Cc: linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Austin Schuh <austin.linux@gmail.com>
Subject: [PATCH net v2 8/9] selftests: net: sctp: test RTT measurement after the timed chunk is abandoned
Date: Sun, 20 Dec 2026 16:15:50 -0800
Message-ID: <20261221001551.3139473-9-austin.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221001551.3139473-1-austin.linux@gmail.com>
References: <20261221001551.3139473-1-austin.linux@gmail.com>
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
 tools/testing/selftests/net/sctp_ifwdtsn.c  | 106 +++++++++++++++++++-
 tools/testing/selftests/net/sctp_ifwdtsn.sh |  36 +++++++
 2 files changed, 139 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/sctp_ifwdtsn.c b/tools/testing/selftests/net/sctp_ifwdtsn.c
index bb9a01d8fc1f..a14ae13ea699 100644
--- a/tools/testing/selftests/net/sctp_ifwdtsn.c
+++ b/tools/testing/selftests/net/sctp_ifwdtsn.c
@@ -25,6 +25,9 @@
  * the RTO, so T3-rtx fires while the first fragments are on their way, and
  * the message expires when T3-rtx finds it or on the retransmit queue.
  *
+ * The rtt_abandon tests abandon the chunk the client is timing for RTT,
+ * raise the link delay, and check that the client measures the new RTT.
+ *
  * The reset_skip tests abandon an unordered message on stream 1, reset the
  * streams or the association, and send a new unordered message on stream
  * 1, which takes the abandoned message's MID again.
@@ -68,6 +71,10 @@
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
@@ -108,6 +115,7 @@ struct test {
 	int rto;		/* RTO.Initial and RTO.Min, and twice that
 				 * RTO.Max, if not the defaults
 				 */
+	int rtt_abandon;	/* abandon the chunk timed for RTT, see below */
 };
 
 /* How the unsent_tail message is abandoned. */
@@ -125,6 +133,13 @@ enum {
 	SKIP_ASSOC_SRV,		/* the server resets the association */
 };
 
+/* Where the chunk timed for RTT is abandoned. */
+enum {
+	RTT_SACK = 1,	/* the SACK acking it finds it expired */
+	RTT_T3,		/* T3-rtx finds it expired */
+	RTT_PRIO,	/* pruned for a message of higher priority */
+};
+
 static const struct test tests[] = {
 	{ .name = "ordered", .small_len = 3000 },
 	{ .name = "unordered", .big_uo = true, .small_len = 3000 },
@@ -172,6 +187,11 @@ static const struct test tests[] = {
 	{ .name = "unsent_tail_rtxq_data", .small_len = UNSENT_LEN,
 	  .uo_marker = true, .unsent_tail = TAIL_RTXQ, .no_intl = true,
 	  .ttl = UNSENT_RTXQ_TTL, .rto = UNSENT_RTX_RTO },
+	{ .name = "rtt_abandon", .rtt_abandon = RTT_SACK, .rto = RTT_RTO },
+	{ .name = "rtt_abandon_data", .rtt_abandon = RTT_SACK, .no_intl = true,
+	  .rto = RTT_RTO },
+	{ .name = "rtt_abandon_t3", .rtt_abandon = RTT_T3, .rto = RTT_RTO },
+	{ .name = "rtt_abandon_prio", .rtt_abandon = RTT_PRIO, .rto = RTT_RTO },
 };
 
 static const struct test *t;
@@ -748,6 +768,79 @@ static bool set_delay(const char *netns, const char *delay)
 	return false;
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
+	 * to about twice its old value, as little as exactly twice at
+	 * HZ=100 after rounding, so check for 1.5 times.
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
@@ -801,7 +894,7 @@ int main(int argc, char **argv)
 		       sizeof(t->pd_point), "SCTP_PARTIAL_DELIVERY_POINT");
 		subscribe(lfd, SCTP_PARTIAL_DELIVERY_EVENT);
 	}
-	if (t->unsent_tail) {
+	if (t->unsent_tail || t->rtt_abandon) {
 		/* One SACK for the first flight, so that none of it is still
 		 * in flight when the message is abandoned.
 		 */
@@ -820,8 +913,8 @@ int main(int argc, char **argv)
 	cfd = client_socket(argv[1]);
 	if (t->unsent_tail)
 		subscribe(cfd, SCTP_SEND_FAILED_EVENT);
-	if (t->unsent_tail == TAIL_PRIO) {
-		i = UNSENT_PRIO_BUF;
+	if (t->rtt_abandon == RTT_PRIO || t->unsent_tail == TAIL_PRIO) {
+		i = t->unsent_tail ? UNSENT_PRIO_BUF : RTT_PRIO_LEN;
 		if (setsockopt(cfd, SOL_SOCKET, SO_SNDBUFFORCE, &i, sizeof(i)))
 			die("SO_SNDBUFFORCE");
 	}
@@ -929,6 +1022,13 @@ int main(int argc, char **argv)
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
 		int policy = SCTP_PR_SCTP_TTL;
 
diff --git a/tools/testing/selftests/net/sctp_ifwdtsn.sh b/tools/testing/selftests/net/sctp_ifwdtsn.sh
index bffe3d1abf74..51f42660a3ca 100755
--- a/tools/testing/selftests/net/sctp_ifwdtsn.sh
+++ b/tools/testing/selftests/net/sctp_ifwdtsn.sh
@@ -39,6 +39,10 @@ ALL_TESTS="
 	test_unsent_tail_t3_data
 	test_unsent_tail_rtxq
 	test_unsent_tail_rtxq_data
+	test_rtt_abandon
+	test_rtt_abandon_data
+	test_rtt_abandon_t3
+	test_rtt_abandon_prio
 "
 
 # nft matches on the first chunk of a packet: chunk type at byte 12 of the
@@ -339,6 +343,38 @@ test_unsent_tail_rtxq_data()
 		"message expired on the retransmit queue is skipped (DATA)"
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

