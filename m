Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326890;
	b=SpZXxwdtZOg5V1GDDN5K5HN7ufugURKt0OX+cqrCZnZ8nFT9VTUlK7ZFg05j/z84F2xv
	 WQM/qjqwQDlVurihsVhLeZ0H2bELd7Jdb/NeO9woF2in9juPDHN7VCWk1MplQXPr2z4z9
	 ocD+gJXH2O11H5FM11OiYc1tk7H1TPrUkC6A3QAfrBbFEEKJgl2iH0U5UQwvBzOezboY5
	 x0z4dCKD+MKyV8K+U+of07GEFpGOEcYAyocsiJsAtnKXb1pSG63Yhg8zShwaDYrz6G+23
	 WP92JmZR9ybF3qj5lxW+KGBv/bIQJxlXIJ+pTnufCCkzn1VJdKXF948Nknrel6tPV4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fvq4Yx8iulE4p1OArIzzwG5p8tNx0HjGF2T06jvw29o=;
	b=heuE2ZTxmlNhZ1WpQ0w2RzpRdBDkIFo5oDEBcVcPW8eGaO69d5o3hjf4hfi5GOKkC61t
	 a5sLMtjmtBMI1EfFhMzVS60lrkcmAOHAAHV14Fb1hqcbDnpoOLnLbk0D2q79muU91HABf
	 0qst3KVR/TSip2q3uaav9+8vdty7dzNiPuGgMi2GfcDBov4rs9KyOsq8pQom5vWZyaGRe
	 90P+GgBlbYBahLX4fZMx9PKuf2cBf952s3n9IpBXm9L3vkoVlmZCp+5Ch1Du9WngfUk+m
	 eJiVwSw/uzU/PPvMDttrtFgdq4Irtl+zsCeioHV7MxIIagquGx6NgcpPmkLXC4S1DwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="w/X6j8Z+";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB8BB606A324
	for <linux-sctp@vger.kernel.org>; Sat, 26 Dec 2026 23:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB8BB606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w/X6j8Z+
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a3a7cb097so8189624eec.0
        for <linux-sctp@vger.kernel.org>; Sat, 26 Dec 2026 15:14:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326889; x=1798931689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fvq4Yx8iulE4p1OArIzzwG5p8tNx0HjGF2T06jvw29o=;
        b=w/X6j8Z+Hj8v2V7ntZdJ6bwWdynT0MPu+DwnqL7+3b20851asePkAb4KGEEps5Ibrn
         j9acCLR51DbXb4HQGPBKWGEpsHDWtv5gFiHAlunHDI3YFnun4jOeEyWKeLwVvNOWvU2F
         kLuuWUhMvz4ql51GVTTP2WV0mdX40QzI8dPirgF/DlOKNBWYs7XQtrPXWewEtGpjHMSr
         9SVwogeY4tKK2MekDv8bICNsa8j7UZzmntZIVaxtS1TxEAb2dbJwUfG185IOfVuWLSh8
         uCXQ+4lJZvxaHyqS+WDROeWVJPTU/O1s8BmL/7FltFQ91rPcqAY3sqLAdaV8zA9Hswf6
         rLww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326889; x=1798931689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fvq4Yx8iulE4p1OArIzzwG5p8tNx0HjGF2T06jvw29o=;
        b=T8g4lsqtGr341VsvUF0yuEsuiwk6pVzz9VNAvt+hkt/Bg+7HtFKpF7iUSMIUi5Walq
         9VSEdtOZF7yKE4VS1OYcdPtX7r/xkN5F06Cg2dk8qc7CzF0DYkd0QBWAT5O56bLD3AJE
         6OTOf3YIZ+meYfGktZrmkG4CD+ym101CqHjds5N3dRUJ4oirgpCLG2Ht+pqLuje+cuma
         lWbr6qJKmNEkPWhnahbY9/xOpnEvevWE1+VHCr1dPsGXrL/yAmIbkRYkDTi42XhDVng2
         tEKe3se3dCbGSaWIruERYvk4qTxVV8sABp3wq2LEKwCBzncEatpCeiKvTTHXZChSRnmz
         S21g==
X-Gm-Message-State: AB4q+uFrE1BDXqRtRGMVZn7LxcsZHnpQHCFjQXggNIZjH5PHkge35jpo
	m6K9BH4yxD8HROS9raP4P2RC3Bz+Ol8FtLPR40a3Sx7up5aP3uYcMwul
X-Gm-Gg: AZFdTZeSIO03ZvJpFEWtIMO2Yks6TscCcNkpONNlAXJbVRF+Yp6WgdoN6tKQWoEv0I8
	XqDLhTD8QSHlcc1vEPIDegYY00NL83UMG6BPVtPC+LbM6C1921nkazsui911Lu3Gln6FPz7lbHu
	XgoiHkhwzbNheNeaEU/N1ndh7RFpqc/iYAI1p7BtW3Tcy43N3B1g6jkv9vg82y2C4GiV4mZ4oPW
	cZao+dZpW36Az2BWfOYZUmKP7qdToxiQnv+I5WIDGFFs9eY6WrEJaTVi7fCM0mdEJ8tNUOACoqV
	DpwqAECz2AVHpV/GrK0v3C4339sKGVYefjMDwuBxEOnsJxqQy7YEn4ulmw4Fzt9Cf9Pe5Fxc7Nx
	Uw879isnvQ69bcssMk5vG08H6yuSJk0PmtFR8XedLWBHI/+faumaxaru8rjuA6GrrhVygEnCFSV
	HrofnAmzfhdQB486xrKFUKc/LH1v/49mdD4Tif2kFpYcnEihTCXceBbV8OLlmkOz6bFZIRXotub
	6m1LP9tWFHfq27HbpB8Yk0IlNAfW4WH9IxreMTAsz5+L3wXDl+cWoaphhum+RSiNPSZvGEKw/Pv
	VuYrOWj0vs4+02NQXoPQF93HG+CGqD7ASnqL6ehmQT4S8mm2UGS5vYClh3AXO+uxgIcAXZJivsp
	iEOnL+TQ7R+fPJScGMzJ/fq5VWkE9wqbgNi5CJo0/dASxvepRPS/EAyY3G6tQZsySkQGz+Hwg1T
	9Rtg==
X-Received: by 2002:a05:7300:b58a:b0:38a:24a7:4340 with SMTP id 5a478bee46e88-38b2794c2e7mr22905080eec.28.1798326888433;
        Sat, 26 Dec 2026 15:14:48 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm10252859eec.19.2026.12.26.15.14.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:14:47 -0800 (PST)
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
	Minghui Zhang <zhangminghui01@kylinos.cn>,
	Austin Schuh <austin.linux@gmail.com>
Subject: [PATCH net v3 08/10] selftests: net: sctp: test an expired message that was only partly sent
Date: Sat, 26 Dec 2026 15:14:35 -0800
Message-ID: <20261226231437.304988-9-austin.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226231437.304988-1-austin.linux@gmail.com>
References: <20261226231437.304988-1-austin.linux@gmail.com>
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
of it is in flight when the sender finds the lifetime has run out.  The
FORWARD TSN for chunks abandoned in flight would skip the message too,
unless it is lost, which the unsent_tail_t3 cases below cover.  The
first DATA of an association is acked at once, so a short message on
another stream goes first.

unsent_tail runs this with I-DATA and unsent_tail_data with DATA.

The client also checks that its SCTP_SEND_FAILED events report the
fragments it sent, counted by SCTP_GET_ASSOC_STATS, as sent and the
rest as unsent.

unsent_tail_long and unsent_tail_long_data do the same with a 4.5 MB
message, more fragments than the receiver's TSN map holds.  Building
the message takes a while, so these run with a longer lifetime and
round trip, and an RTO above the round trip so that the SACK, not
T3-rtx, finds the message expired.  The cases skip if the message
expires before any of it is sent and nothing else failed.

unsent_tail_prio and unsent_tail_prio_data abandon the message another
way: with SCTP_PR_SCTP_PRIO, a message of higher priority that doesn't
fit in the send buffer prunes it while its first fragments are in
flight.  They arrive and are acked, so again only a FORWARD TSN can skip
the message.  The client also checks that the PRIO statistics count the
unsent fragments, and that SCTP_SEND_FAILED events report every
fragment, sent or unsent.

unsent_tail_t3 and unsent_tail_rtxq, each with a _data variant, cover
the two retransmission paths.  After the warmup the link delay goes up
so that the round trip is longer than the RTO, and T3-rtx fires while
the first flight is still on its way.  In unsent_tail_t3 the lifetime
has run out by then, so T3-rtx abandons the first flight and sends a
FORWARD TSN at once; nft drops it, and the first flight arrives and is
acked.  The cases skip if nft dropped nothing and nothing else failed.
In unsent_tail_rtxq the lifetime runs out after T3-rtx has moved the
first flight to the retransmit queue, and a send on another stream,
before any SACK, finds it expired there.  Either way the first flight is
acked before any FORWARD TSN for it arrives, so again only a FORWARD TSN
for the unsent rest can skip the message.  These cases check
SCTP_SEND_FAILED events as unsent_tail does.

Also add reset_skip_streams, reset_skip_cli and reset_skip_srv, for the
receiver's memory of skipped messages.  nft drops an unordered message
on stream 1 so that it expires and a FORWARD TSN skips it.  Then the
client resets its outgoing streams, or the client or server resets the
association, and a new unordered message on stream 1 takes the skipped
message's MID again.  It has to be delivered.

Tested-by: Minghui Zhang <zhangminghui01@kylinos.cn>
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 tools/testing/selftests/net/sctp_ifwdtsn.c  | 495 ++++++++++++++++++--
 tools/testing/selftests/net/sctp_ifwdtsn.sh | 125 ++++-
 2 files changed, 573 insertions(+), 47 deletions(-)

diff --git a/tools/testing/selftests/net/sctp_ifwdtsn.c b/tools/testing/selftests/net/sctp_ifwdtsn.c
index 23ae508d8523..bb9a01d8fc1f 100644
--- a/tools/testing/selftests/net/sctp_ifwdtsn.c
+++ b/tools/testing/selftests/net/sctp_ifwdtsn.c
@@ -1,7 +1,8 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
- * Helper for sctp_ifwdtsn.sh: I-FORWARD-TSN handling with SCTP user message
- * interleaving (RFC 8260) and partial reliability (RFC 3758).
+ * Helper for sctp_ifwdtsn.sh: partial reliability (RFC 3758), with SCTP
+ * user message interleaving (RFC 8260) and I-FORWARD-TSN, or in the _data
+ * tests with DATA and FORWARD TSN.
  *
  * Runs both endpoints of one association: the server socket is created in
  * the current network namespace, the client socket in the namespace given
@@ -13,6 +14,21 @@
  *           the nft rule drops (part of) it, so it gets abandoned
  *   marker: short ordered message on stream 0
  *
+ * The unsent_tail tests instead send a warmup on stream 0, then one PR-SCTP
+ * message on stream 1 that is abandoned while the client still has most of
+ * it queued: its lifetime runs out, or in the unsent_tail_prio tests big,
+ * sent right after it, prunes it. Then the marker, and an ordered marker
+ * on stream 1. When the lifetime runs out, the client has to report the
+ * fragments it never sent as unsent. In the unsent_tail_long tests the
+ * message has more fragments than the server's TSN map can hold. In the
+ * unsent_tail_t3 and unsent_tail_rtxq tests the round trip is longer than
+ * the RTO, so T3-rtx fires while the first fragments are on their way, and
+ * the message expires when T3-rtx finds it or on the retransmit queue.
+ *
+ * The reset_skip tests abandon an unordered message on stream 1, reset the
+ * streams or the association, and send a new unordered message on stream
+ * 1, which takes the abandoned message's MID again.
+ *
  * The reset_pending tests instead leave a partly received PR-SCTP message
  * on each stream, the one on stream 1 in partial delivery, before the
  * reset; the pdapi tests abandon two messages on stream 1, the first one
@@ -51,7 +67,24 @@
 #define TIMEOUT_MS	5000
 #define MARKER		"marker"
 #define UO_MARKER	"uo-marker"
+#define WARMUP		"warmup"
 #define PD_LEN		20000	/* message in partial delivery on stream 1 */
+#define UNSENT_LEN	20000	/* unsent_tail message: 20 fragments */
+/* unsent_tail_long message: more fragments than the 4096 TSN map */
+#define UNSENT_LONG_LEN	(4500 * MAXSEG)
+/* unsent_tail_prio send buffer: room for big, but not with small too */
+#define UNSENT_PRIO_BUF	40000
+#define UNSENT_TTL	30	/* ms, well below the 100 ms round trip */
+#define UNSENT_LONG_TTL	700	/* ms, with a 1 s round trip */
+#define UNSENT_LONG_RTO	2000	/* ms, so no T3-rtx before the first SACK */
+/* unsent_tail_t3 and _rtxq: after the warmup, a round trip of over 500 ms
+ * with an RTO of 200 ms, backed off to 400 ms after the first T3-rtx.
+ */
+#define UNSENT_RTX_DELAY "250ms"	/* each way, up from 5ms */
+#define UNSENT_RTX_RTO	200
+#define UNSENT_T3_TTL	100	/* ms, expired at the first T3-rtx */
+#define UNSENT_RTXQ_TTL	280	/* ms, expires on the retransmit queue */
+#define UNSENT_RTXQ_FLUSH 380	/* ms, when a send flushes that queue */
 
 struct test {
 	const char *name;
@@ -60,12 +93,36 @@ struct test {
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
+	int reset_skip;		/* reset after an unordered skip, see below */
 	bool pdapi;		/* two messages skipped on stream 1 */
+	int unsent_tail;	/* small is abandoned partly sent, see below */
+	bool no_intl;		/* DATA instead of I-DATA */
+	int ttl;		/* PR-SCTP lifetime if not UNSENT_TTL */
+	int rto;		/* RTO.Initial and RTO.Min, and twice that
+				 * RTO.Max, if not the defaults
+				 */
+};
+
+/* How the unsent_tail message is abandoned. */
+enum {
+	TAIL_TTL = 1,	/* its lifetime runs out */
+	TAIL_PRIO,	/* pruned for a message of higher priority */
+	TAIL_T3,	/* T3-rtx finds it expired */
+	TAIL_RTXQ,	/* it expires on the retransmit queue */
+};
+
+/* How the streams are reset after an unordered message is skipped. */
+enum {
+	SKIP_STREAMS = 1,	/* the client resets its outgoing streams */
+	SKIP_ASSOC_CLI,		/* the client resets the association */
+	SKIP_ASSOC_SRV,		/* the server resets the association */
 };
 
 static const struct test tests[] = {
@@ -80,10 +137,41 @@ static const struct test tests[] = {
 	  .pd_point = 3000, .expect_pd_abort = true },
 	{ .name = "reset_pending_cli", .reset = true, .reset_pending = 2,
 	  .pd_point = 3000, .expect_pd_abort = true },
+	{ .name = "reset_skip_streams", .reset = true,
+	  .reset_skip = SKIP_STREAMS, .small_len = 1000, .uo_marker = true },
+	{ .name = "reset_skip_cli", .reset = true,
+	  .reset_skip = SKIP_ASSOC_CLI, .small_len = 1000, .uo_marker = true },
+	{ .name = "reset_skip_srv", .reset = true,
+	  .reset_skip = SKIP_ASSOC_SRV, .small_len = 1000, .uo_marker = true },
 	{ .name = "pdapi", .pdapi = true, .pd_point = 2000,
 	  .expect_pd_abort = true },
 	{ .name = "pdapi_uo", .pdapi = true, .small_uo = true, .pd_point = 2000,
 	  .expect_pd_abort = true },
+	{ .name = "unsent_tail", .small_len = UNSENT_LEN, .uo_marker = true,
+	  .unsent_tail = TAIL_TTL },
+	{ .name = "unsent_tail_data", .small_len = UNSENT_LEN, .uo_marker = true,
+	  .unsent_tail = TAIL_TTL, .no_intl = true },
+	{ .name = "unsent_tail_long", .small_len = UNSENT_LONG_LEN,
+	  .uo_marker = true, .unsent_tail = TAIL_TTL, .ttl = UNSENT_LONG_TTL,
+	  .rto = UNSENT_LONG_RTO },
+	{ .name = "unsent_tail_long_data", .small_len = UNSENT_LONG_LEN,
+	  .uo_marker = true, .unsent_tail = TAIL_TTL, .no_intl = true,
+	  .ttl = UNSENT_LONG_TTL, .rto = UNSENT_LONG_RTO },
+	{ .name = "unsent_tail_prio", .small_len = UNSENT_LEN,
+	  .uo_marker = true, .unsent_tail = TAIL_PRIO },
+	{ .name = "unsent_tail_prio_data", .small_len = UNSENT_LEN,
+	  .uo_marker = true, .unsent_tail = TAIL_PRIO, .no_intl = true },
+	{ .name = "unsent_tail_t3", .small_len = UNSENT_LEN, .uo_marker = true,
+	  .unsent_tail = TAIL_T3, .ttl = UNSENT_T3_TTL, .rto = UNSENT_RTX_RTO },
+	{ .name = "unsent_tail_t3_data", .small_len = UNSENT_LEN,
+	  .uo_marker = true, .unsent_tail = TAIL_T3, .no_intl = true,
+	  .ttl = UNSENT_T3_TTL, .rto = UNSENT_RTX_RTO },
+	{ .name = "unsent_tail_rtxq", .small_len = UNSENT_LEN,
+	  .uo_marker = true, .unsent_tail = TAIL_RTXQ, .ttl = UNSENT_RTXQ_TTL,
+	  .rto = UNSENT_RTX_RTO },
+	{ .name = "unsent_tail_rtxq_data", .small_len = UNSENT_LEN,
+	  .uo_marker = true, .unsent_tail = TAIL_RTXQ, .no_intl = true,
+	  .ttl = UNSENT_RTXQ_TTL, .rto = UNSENT_RTX_RTO },
 };
 
 static const struct test *t;
@@ -144,6 +232,12 @@ static int sctp_socket(void)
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
@@ -160,18 +254,22 @@ static int sctp_socket(void)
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
 		set_assoc_opt(fd, SCTP_ENABLE_STREAM_RESET,
-			      SCTP_ENABLE_RESET_ASSOC_REQ,
+			      SCTP_ENABLE_RESET_ASSOC_REQ |
+			      SCTP_ENABLE_RESET_STREAM_REQ,
 			      "SCTP_ENABLE_STREAM_RESET");
 		subscribe(fd, SCTP_ASSOC_RESET_EVENT);
+		subscribe(fd, SCTP_STREAM_RESET_EVENT);
 	}
 	val = 1;
 	setopt(fd, SCTP_RECVRCVINFO, &val, sizeof(val), "SCTP_RECVRCVINFO");
@@ -179,8 +277,13 @@ static int sctp_socket(void)
 	return fd;
 }
 
+/* @pr: 0 for a reliable message, else the PR-SCTP policy, with a lifetime
+ * of the test's ttl, or else UNSENT_TTL, for SCTP_PR_SCTP_TTL, one
+ * retransmission for SCTP_PR_SCTP_RTX, and for SCTP_PR_SCTP_PRIO a
+ * priority that lets a message on stream 0 prune one on stream 1.
+ */
 static void send_msg(int fd, int sid, bool uo, const void *buf, size_t len,
-		     bool pr)
+		     int pr)
 {
 	union {
 		char buf[CMSG_SPACE(sizeof(struct sctp_sndinfo)) +
@@ -207,18 +310,19 @@ static void send_msg(int fd, int sid, bool uo, const void *buf, size_t len,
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
+		if (pr == SCTP_PR_SCTP_TTL)
+			pi->pr_value = t->ttl ?: UNSENT_TTL;
+		else if (pr == SCTP_PR_SCTP_PRIO)
+			pi->pr_value = sid + 1;
+		else
+			pi->pr_value = 1;
 	}
 
 	if (sendmsg(fd, &msg, 0) != (ssize_t)len)
@@ -238,31 +342,58 @@ static long long now_ms(void)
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
 
+/* The number of chunks abandoned unsent under @policy. */
+static unsigned long long abandoned_unsent(int fd, int policy)
+{
+	struct sctp_prstatus ps = { .sprstat_policy = policy };
+	socklen_t len = sizeof(ps);
+
+	if (getsockopt(fd, SOL_SCTP, SCTP_PR_ASSOC_STATUS, &ps, &len) < 0)
+		die("SCTP_PR_ASSOC_STATUS");
+	return ps.sprstat_abandoned_unsent;
+}
+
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
@@ -288,17 +419,72 @@ static bool wait_event(int fd, int type)
 			printf("association reset denied or failed\n");
 			return false;
 		}
+		if (type == SCTP_STREAM_RESET_EVENT &&
+		    sn->sn_strreset_event.strreset_flags &
+		    (SCTP_STREAM_RESET_DENIED | SCTP_STREAM_RESET_FAILED)) {
+			printf("stream reset denied or failed\n");
+			return false;
+		}
 		return true;
 	}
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
+/* The number of ordered DATA or I-DATA chunks sent, not counting
+ * retransmissions.
+ */
+static unsigned long long ordered_chunks_sent(int fd)
+{
+	struct sctp_assoc_stats st = {};
+	socklen_t len = sizeof(st);
+
+	if (getsockopt(fd, SOL_SCTP, SCTP_GET_ASSOC_STATS, &st, &len))
+		die("SCTP_GET_ASSOC_STATS");
+	return st.sas_oodchunks;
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
@@ -308,13 +494,33 @@ static void reset_assoc(int fd)
 	}
 }
 
+/* Reset outgoing stream 1. The sender refuses while it still has data
+ * queued on it, so retry until that has been sent.
+ */
+static void reset_stream_1(int fd)
+{
+	__u32 buf[4] = {};	/* room for the request and one stream */
+	struct sctp_reset_streams *srs = (void *)buf;
+	long long end = deadline();
+
+	srs->srs_flags = SCTP_STREAM_RESET_OUTGOING;
+	srs->srs_number_streams = 1;
+	srs->srs_stream_list[0] = 1;
+	while (setsockopt(fd, SOL_SCTP, SCTP_RESET_STREAMS, srs,
+			  sizeof(*srs) + sizeof(__u16))) {
+		if (errno != EAGAIN || now_ms() >= end)
+			die("SCTP_RESET_STREAMS");
+		usleep(10000);
+	}
+}
+
 /* Wait until all data sent on @fd has been acked. The receiver's
  * cumulative TSN only moves past an abandoned message once it has
  * processed the I-FORWARD-TSN for it.
  */
 static bool wait_acked(int fd)
 {
-	long long end = now_ms() + TIMEOUT_MS;
+	long long end = deadline();
 	struct sctp_status st;
 	socklen_t len;
 
@@ -369,6 +575,8 @@ static void check_msg(struct server_state *s, int sid)
 	size_t i;
 
 	s->len[sid] = 0;
+	if (sid == 0 && len == sizeof(WARMUP) && !memcmp(m, WARMUP, len))
+		return;
 	if (sid == 0 && len == sizeof(MARKER) && !memcmp(m, MARKER, len)) {
 		s->marker = true;
 		return;
@@ -389,7 +597,7 @@ static void check_msg(struct server_state *s, int sid)
 	} else if (sid == 1 && len > sizeof(UO_MARKER) &&
 		   !memcmp(m + len - sizeof(UO_MARKER), UO_MARKER,
 			   sizeof(UO_MARKER))) {
-		printf("unordered marker appended to the abandoned message\n");
+		printf("marker on stream 1 appended to the abandoned message\n");
 	} else if (sid == 1 && t->small_len) {
 		printf("abandoned message delivered (%zu bytes)\n", len);
 	} else {
@@ -402,7 +610,7 @@ static void check_msg(struct server_state *s, int sid)
 static bool server_recv(int fd, struct server_state *s,
 			bool (*done)(const struct server_state *s))
 {
-	long long end = now_ms() + TIMEOUT_MS;
+	long long end = deadline();
 	static union {
 		char buf[CMSG_SPACE(sizeof(struct sctp_rcvinfo))];
 		struct cmsghdr align;
@@ -490,7 +698,9 @@ static bool got_big(const struct server_state *s)
 
 static bool got_all(const struct server_state *s)
 {
-	return ((s->big || t->pdapi) && s->marker &&
+	return ((s->big || t->pdapi || t->reset_skip ||
+		 (t->unsent_tail && t->unsent_tail != TAIL_PRIO)) &&
+		s->marker &&
 		(!t->uo_marker || s->uo_marker) &&
 		(!t->expect_pd_abort || s->pd_aborts[1])) || s->errors;
 }
@@ -505,6 +715,39 @@ static bool release_hold(void)
 	return true;
 }
 
+/* Whether set "hold" is empty, as a rule that deletes the client from it
+ * leaves it once it has matched.
+ */
+static bool hold_empty(void)
+{
+	FILE *f = popen("nft list set ip sctp_test hold", "r");
+	bool found = false;
+	char line[256];
+
+	if (!f)
+		return false;
+	while (fgets(line, sizeof(line), f))
+		if (strstr(line, CLI_ADDR))
+			found = true;
+	return !pclose(f) && !found;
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
 static int client_socket(const char *netns)
 {
 	int self, other, fd;
@@ -534,7 +777,9 @@ int main(int argc, char **argv)
 	struct server_state s = {};
 	unsigned char *big, *small;
 	int lfd, sfd, cfd, i;
-	bool ok;
+	unsigned long long frags_sent = 0;
+	long long start = 0, left;
+	bool ok, skip = false;
 	long rxq;
 
 	if (argc != 3) {
@@ -556,10 +801,39 @@ int main(int argc, char **argv)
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
+	if (t->unsent_tail == TAIL_PRIO) {
+		i = UNSENT_PRIO_BUF;
+		if (setsockopt(cfd, SOL_SOCKET, SO_SNDBUFFORCE, &i, sizeof(i)))
+			die("SO_SNDBUFFORCE");
+	}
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
@@ -581,14 +855,14 @@ int main(int argc, char **argv)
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
@@ -597,8 +871,8 @@ int main(int argc, char **argv)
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
@@ -617,7 +891,30 @@ int main(int argc, char **argv)
 		/* MIDs start again from 0, so big reuses the MID of the
 		 * message left on stream 0 and must not be mixed with it.
 		 */
-		send_msg(cfd, 0, false, big, BIG_LEN, false);
+		send_msg(cfd, 0, false, big, BIG_LEN, 0);
+	} else if (t->reset_skip) {
+		/* nft drops the message, and the server records the
+		 * I-FORWARD-TSN that skips its MID. The client has sent it
+		 * once everything is acked.
+		 */
+		send_msg(cfd, 1, true, small, t->small_len, SCTP_PR_SCTP_RTX);
+		if (!wait_abandoned(cfd, 1) || !wait_acked(cfd)) {
+			printf("client: message was not abandoned\n");
+			return KSFT_FAIL;
+		}
+		if (t->reset_skip == SKIP_STREAMS)
+			reset_stream_1(cfd);
+		else
+			reset_assoc(t->reset_skip == SKIP_ASSOC_SRV ? sfd : cfd);
+		if (!wait_event(cfd, t->reset_skip == SKIP_STREAMS ?
+				SCTP_STREAM_RESET_EVENT :
+				SCTP_ASSOC_RESET_EVENT)) {
+			printf("client: no reset event\n");
+			return KSFT_FAIL;
+		}
+		/* The unordered marker below takes the skipped MID again. */
+		if (!release_hold())
+			return KSFT_FAIL;
 	} else if (t->pdapi) {
 		/* Two messages on stream 1, the first one in partial
 		 * delivery. nft drops a fragment of each and holds back
@@ -626,20 +923,96 @@ int main(int argc, char **argv)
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
+		int policy = SCTP_PR_SCTP_TTL;
+
+		/* The first DATA chunk of an association is acked right
+		 * away, so get it out of the way first.
+		 */
+		send_msg(cfd, 0, false, WARMUP, sizeof(WARMUP), 0);
+		if (!wait_acked(cfd)) {
+			printf("client: warmup not acked\n");
+			return KSFT_FAIL;
+		}
+		/* The warmup left the RTO at its minimum. Now make the round
+		 * trip longer than that.
+		 */
+		if ((t->unsent_tail == TAIL_T3 || t->unsent_tail == TAIL_RTXQ) &&
+		    !set_delay(argv[1], UNSENT_RTX_DELAY))
+			return KSFT_FAIL;
+		if (t->unsent_tail == TAIL_PRIO) {
+			/* big doesn't fit in the send buffer with small, so
+			 * it prunes small while the first flight is in
+			 * flight. That flight arrives and is acked, and the
+			 * rest of small is never sent.
+			 */
+			policy = SCTP_PR_SCTP_PRIO;
+			send_msg(cfd, 1, false, small, t->small_len, policy);
+			send_msg(cfd, 0, false, big, BIG_LEN, policy);
+		} else {
+			/* The first flight is acked after the lifetime runs
+			 * out, and the rest of the message is never sent.
+			 * In the T3 tests, T3-rtx abandons the first flight
+			 * while it is still on its way. nft drops the
+			 * FORWARD TSN sent right then, and the first flight
+			 * arrives and is acked.
+			 */
+			frags_sent = ordered_chunks_sent(cfd);
+			start = now_ms();
+			send_msg(cfd, 1, false, small, t->small_len, policy);
+		}
+		if (t->unsent_tail == TAIL_RTXQ) {
+			/* T3-rtx moved the first flight to the retransmit
+			 * queue and resent one packet of it. The rest
+			 * expires there, and this send, before any SACK,
+			 * finds it expired when it flushes that queue.
+			 */
+			left = start + UNSENT_RTXQ_FLUSH - now_ms();
+			if (left > 0)
+				usleep(left * 1000);
+			frags_sent = ordered_chunks_sent(cfd) - frags_sent;
+			send_msg(cfd, 0, false, WARMUP, sizeof(WARMUP), 0);
+		}
+		if (!wait_abandoned_policy(cfd, 1, policy, true)) {
+			printf("client: message was not abandoned\n");
+			return KSFT_FAIL;
+		}
+		if (t->unsent_tail == TAIL_TTL || t->unsent_tail == TAIL_T3)
+			frags_sent = ordered_chunks_sent(cfd) - frags_sent;
+		/* Pruning counts the unsent fragments too. */
+		if (t->unsent_tail == TAIL_PRIO &&
+		    !wait_abandoned_policy(cfd, 1, policy, false)) {
+			printf("client: no sent fragment was pruned\n");
+			return KSFT_FAIL;
+		}
+		if (t->unsent_tail == TAIL_PRIO &&
+		    abandoned_unsent(cfd, policy) < UNSENT_LEN / MAXSEG / 2) {
+			printf("client: %llu unsent fragments counted as pruned\n",
+			       abandoned_unsent(cfd, policy));
+			return KSFT_FAIL;
+		}
+		/* The send buffer is still full, and any message without
+		 * a priority would prune big too.
+		 */
+		if (t->unsent_tail == TAIL_PRIO &&
+		    (!server_recv(sfd, &s, got_big) || !wait_acked(cfd))) {
+			printf("client: big not delivered and acked\n");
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
 
-	if (t->reset && !t->reset_pending) {
+	if (t->reset && !t->reset_pending && !t->reset_skip) {
 		ok = server_recv(sfd, &s, got_big);
 		if (ok)
 			reset_assoc(sfd);
@@ -649,14 +1022,15 @@ int main(int argc, char **argv)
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
@@ -665,12 +1039,41 @@ int main(int argc, char **argv)
 	}
 	rxq = assoc_rx_queue();
 
-	if (!s.big && !t->pdapi)
+	/* Without the drop, the FORWARD TSN sent at T3-rtx skipped the
+	 * message, and the case tested nothing.
+	 */
+	if (t->unsent_tail == TAIL_T3 && !hold_empty()) {
+		printf("client: nft dropped no FORWARD TSN\n");
+		skip = true;
+	}
+	if (t->unsent_tail) {
+		int frags = t->small_len / MAXSEG;
+		int sent, unsent;
+
+		/* One event per fragment.  Pruning doesn't say how many were
+		 * sent, as big was sent at the same time.
+		 */
+		count_send_failed(cfd, &sent, &unsent);
+		if (!sent && unsent == frags && !frags_sent &&
+		    t->unsent_tail != TAIL_PRIO) {
+			/* Skip, unless the other checks fail. */
+			printf("client: message expired before any of it was sent\n");
+			skip = true;
+		} else if (!sent || !unsent || sent + unsent != frags ||
+			   (t->unsent_tail != TAIL_PRIO && sent != frags_sent)) {
+			printf("client: %d of %d fragments reported sent, %d unsent; %llu sent\n",
+			       sent, frags, unsent, frags_sent);
+			ok = false;
+		}
+	}
+
+	if (!s.big && !t->pdapi && !t->reset_skip &&
+	    (!t->unsent_tail || t->unsent_tail == TAIL_PRIO))
 		printf("big message not delivered intact\n");
 	if (!s.marker)
 		printf("marker not delivered\n");
 	if (t->uo_marker && !s.uo_marker)
-		printf("unordered marker not delivered as its own message\n");
+		printf("marker on stream 1 not delivered as its own message\n");
 	if (s.pd_aborts[0] || (s.pd_aborts[1] && !t->expect_pd_abort)) {
 		printf("unexpected partial delivery abort\n");
 		ok = false;
@@ -683,7 +1086,7 @@ int main(int argc, char **argv)
 		       s.pd_aborts[1], s.pd_seq[1]);
 		ok = false;
 	}
-	if (t->reset && !s.reset_event) {
+	if (t->reset && t->reset_skip != SKIP_STREAMS && !s.reset_event) {
 		printf("server: no association reset event\n");
 		ok = false;
 	}
@@ -695,5 +1098,7 @@ int main(int argc, char **argv)
 		ok = false;
 	}
 
-	return ok && !s.errors ? KSFT_PASS : KSFT_FAIL;
+	if (!ok || s.errors)
+		return KSFT_FAIL;
+	return skip ? KSFT_SKIP : KSFT_PASS;
 }
diff --git a/tools/testing/selftests/net/sctp_ifwdtsn.sh b/tools/testing/selftests/net/sctp_ifwdtsn.sh
index e745d67b3b79..bffe3d1abf74 100755
--- a/tools/testing/selftests/net/sctp_ifwdtsn.sh
+++ b/tools/testing/selftests/net/sctp_ifwdtsn.sh
@@ -1,7 +1,9 @@
 #!/bin/bash
 # SPDX-License-Identifier: GPL-2.0
 #
-# SCTP I-FORWARD-TSN handling with user message interleaving (RFC 8260).
+# SCTP partial reliability (RFC 3758): I-FORWARD-TSN handling with user
+# message interleaving (RFC 8260), and in the _data tests FORWARD TSN with
+# DATA.
 #
 # TOPO: CLI_NS (veth, 10.0.0.2) <---> (veth, 10.0.0.1) SRV_NS
 #
@@ -22,8 +24,21 @@ ALL_TESTS="
 	test_reset
 	test_reset_pending_srv
 	test_reset_pending_cli
+	test_reset_skip_streams
+	test_reset_skip_cli
+	test_reset_skip_srv
 	test_pdapi
 	test_pdapi_uo
+	test_unsent_tail
+	test_unsent_tail_data
+	test_unsent_tail_long
+	test_unsent_tail_long_data
+	test_unsent_tail_prio
+	test_unsent_tail_prio_data
+	test_unsent_tail_t3
+	test_unsent_tail_t3_data
+	test_unsent_tail_rtxq
+	test_unsent_tail_rtxq_data
 "
 
 # nft matches on the first chunk of a packet: chunk type at byte 12 of the
@@ -34,6 +49,7 @@ ALL_TESTS="
 NFT_SCTP="meta l4proto sctp"
 NFT_CHUNK_IDATA="@th,96,8 64"
 NFT_CHUNK_IFWDTSN="@th,96,8 194"
+NFT_CHUNK_FWDTSN="@th,96,8 192"
 NFT_FLAG_B="@th,104,8 & 0x02 == 0x02"
 NFT_FLAG_E="@th,104,8 & 0x01 == 0x01"
 NFT_SID0="@th,160,16 0"
@@ -69,7 +85,7 @@ setup()
 		setup_cmd ip -n "$ns" link set veth0 gso_max_size 1500 up ||
 			return
 		setup_cmd tc -n "$ns" qdisc add dev veth0 root netem \
-			delay 50ms || return
+			delay "${NETEM_DELAY:-50ms}" || return
 		setup_cmd ip netns exec "$ns" sysctl -wq \
 			net.sctp.intl_enable=1 net.sctp.prsctp_enable=1 \
 			net.sctp.reconf_enable=1 || return
@@ -194,6 +210,33 @@ test_reset_pending_cli()
 		"$NFT_PENDING"
 }
 
+# Abandon an unordered message on stream 1, then reset. The reset restarts
+# the unordered MIDs, so the next unordered message on stream 1 takes the
+# skipped MID again, and the server must not drop it as a late fragment of
+# the skipped one. nft drops stream 1's data until the reset is done.
+NFT_SKIP="$NFT_SCTP ip saddr @hold $NFT_CHUNK_IDATA $NFT_SID1 drop"
+
+test_reset_skip_streams()
+{
+	run_helper reset_skip_streams \
+		"stream reset forgets a skipped unordered message" \
+		"$NFT_SKIP"
+}
+
+test_reset_skip_cli()
+{
+	run_helper reset_skip_cli \
+		"association reset by the client forgets a skipped unordered message" \
+		"$NFT_SKIP"
+}
+
+test_reset_skip_srv()
+{
+	run_helper reset_skip_srv \
+		"association reset by the server forgets a skipped unordered message" \
+		"$NFT_SKIP"
+}
+
 # Abandon two messages on a stream, the first one in partial delivery,
 # and let one I-FORWARD-TSN below the highest TSN received skip both. The
 # partial delivery abort must name the first message. I-FORWARD-TSNs are
@@ -218,6 +261,84 @@ test_pdapi_uo()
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
+# The same with more fragments than the server's TSN map holds. The FORWARD
+# TSN, and the messages sent after it, must stay within the map.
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
+# The same with the message pruned for one of higher priority while its
+# first fragments are in flight. They arrive and are acked, so again only
+# a FORWARD TSN can skip the message.
+test_unsent_tail_prio()
+{
+	NETEM_DELAY=50ms run_helper unsent_tail_prio \
+		"pruned message is skipped when only partly sent"
+}
+
+test_unsent_tail_prio_data()
+{
+	NETEM_DELAY=50ms run_helper unsent_tail_prio_data \
+		"pruned message is skipped when only partly sent (DATA)"
+}
+
+# The same with T3-rtx abandoning the message while its first fragments
+# are still on their way. nft drops the one FORWARD TSN sent then, and
+# the fragments arrive and are acked. Only a FORWARD TSN for the unsent
+# rest of the message is then sent again, until it is acked.
+test_unsent_tail_t3()
+{
+	NETEM_DELAY=5ms run_helper unsent_tail_t3 \
+		"message abandoned by T3-rtx is skipped when only partly sent" \
+		"$NFT_SCTP ip saddr @hold $NFT_CHUNK_IFWDTSN delete @hold { ip saddr } drop"
+}
+
+test_unsent_tail_t3_data()
+{
+	NETEM_DELAY=5ms run_helper unsent_tail_t3_data \
+		"message abandoned by T3-rtx is skipped when only partly sent (DATA)" \
+		"$NFT_SCTP ip saddr @hold $NFT_CHUNK_FWDTSN delete @hold { ip saddr } drop"
+}
+
+# The same with the lifetime running out while the first fragments wait
+# on the retransmit queue after T3-rtx. The next send finds them expired
+# there, before they are acked.
+test_unsent_tail_rtxq()
+{
+	NETEM_DELAY=5ms run_helper unsent_tail_rtxq \
+		"message expired on the retransmit queue is skipped"
+}
+
+test_unsent_tail_rtxq_data()
+{
+	NETEM_DELAY=5ms run_helper unsent_tail_rtxq_data \
+		"message expired on the retransmit queue is skipped (DATA)"
+}
+
 require_command nft
 require_command tc
 modprobe -q sctp
-- 
2.47.3

