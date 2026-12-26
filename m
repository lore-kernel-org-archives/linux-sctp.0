Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326892;
	b=UVOFcskJXO9mWRMx0vkOx9SUwjg3NyB1sJX/1Kq5vGl2WxDoqTWFB4KhbZlPJCYSZULV
	 B8Bl1o6fKicKISHrnsNgd9CHDkOWQboKhnVX+GC/a9F8l8/BzJzpgY6DcHetuOcj2Bg7P
	 PtPcd/PQ03PaU6raBbcX1WJFRaj9dMJFjSaH04XIexXGqucibtIKQirXoIg0NC4ijwbfk
	 3EfudhqlT7UohDuS996zb67XyW5H6H+zADWxWEsebgDxqg64MaY1WsNEfvg2xitAK7VMW
	 eIHnkesWYwWvI+PcTuSUdZX/sO9M3qU+RH0GXh3lAM0Qst6itBtiqgsXaO0+M8ntbxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tUIB15FCnNjF/oMBQgZkNIJMsQSHsnXQ/Iwnl6FPYVM=;
	b=jEPCqcV8x9ewwNBa2ILXP6L/UYctqAlaybmLgAQL2hrAKi2Ee+P8XcImC+IA/rxgAhOI
	 RjUwA4s04tQU3H/PQRXXiYhVtiU/HyPI7iCvh4rUezJTFvmw5y9z+00JX9Wp5elrQdUps
	 OOyqyKMrJr/vREjON3jkzP1shw5xioVBPbX0yRLyOtsK/EnBrcMEoUuy8cz1ufS2uwx1H
	 nFshxIzJSu+2yuRPPtBdV2CJtwoPq61DV0h+ZAZJoZ7AR9VZHxkKBT2WjldCdwbZTvMxp
	 S/3WDL5s5gzeBOOZ+G0VM7zz6SOnuS8K2+PoUZEE1ndtTZIlxjJ7EVwyLFzLnbKbSZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QycoUnWX;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83DC260A3831
	for <linux-sctp@vger.kernel.org>; Sat, 26 Dec 2026 23:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83DC260A3831
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QycoUnWX
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a3a7cb097so8189646eec.0
        for <linux-sctp@vger.kernel.org>; Sat, 26 Dec 2026 15:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326891; x=1798931691; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tUIB15FCnNjF/oMBQgZkNIJMsQSHsnXQ/Iwnl6FPYVM=;
        b=QycoUnWXTiVA+4j4F7Yppm7HJ8piQBHcVmYmXQsyXpFbnv0uUpS7i5llqGn0Tv9ioK
         lgauyYZAheJXbBXoMHLr/hgfwN1vHBi0HyqRn827Sq0IJ6E9jZG9rhWAE2JywJ9/i4TW
         z+ugz2zjD2yIhyqVP6Eeq3DJ4NiRMkCgZVx5cY/I5Q3W40sN/DxJ610cj/8Wm1XjT1yA
         G13sKVSzS2Plfa+ftyhDLSDFJXwLhQysdJ90UUEc1+C0tb++WLlQHtAq5poKqdZO8Pjp
         neCukdXvKDOTGd/nd8fqqMKlPPSMf5eVl+nbmlEiUAkthsgehDvc1Kf8KsqNKPs9I17/
         7VFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326891; x=1798931691;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tUIB15FCnNjF/oMBQgZkNIJMsQSHsnXQ/Iwnl6FPYVM=;
        b=MxnxCovZCelgD+Q2w/TXk9+e3cCIAKUAC3yq+h2GekdqOT0G2y+XSX6FVJhQq2UjhS
         ZPChNNgej2wToAL7VwllyCWipymBplLIvDYPQTqDsFT9qkpd3wu/c30hYOSAGYkTri6p
         Ag99kOrEoeKW/gmFD//bNC9SAO86dftcmSlBXAPo8oixdUCT44n608w6fy+Ehry3iMOF
         6wVpjvtqM3qErZf2LWb36gZgF70Rmcd5DQ3CKmC5/BMdRbjHGsmQ7Shk6nSpkKySnDI9
         5r/cNnHrCQlU+cdtF1KR2CapshyNyzqkesP+bmHvMTqUmP8YLwaBgO8sEBCUMP9eU7U8
         OIPA==
X-Gm-Message-State: AB4q+uFfOIyuIt2Tn4catFsg8pZYuHD6IY9kypi9NPERZMrn1dveQE2b
	Dy5Kt3goW/2PnKI5gAE0RUTnHPs6EEyWNfu0/iORV2tvc3TXY/pWukrs
X-Gm-Gg: AZFdTZcgrHjDESwtaGM9WxVwRpJVO6t6JyDzmay7IoiCl8XA0yB0c1oFpzUUYG9lbzl
	sBQmrq3G4h29MntWUGMZccfTxpiiyeJDfc22DupcxzhJb581mV+KK5Q9VEAMgDGg3HvxObz0ocg
	8ShfU86GfMI5mir17dNiODBSX01oqgJbNXGpeZmIxb+9JJPTv0ewqgmag/YcSeFoqaOGsIUbwVe
	+tw22nC/M9xFAZ0KRBH0kkZci6RLnwZXpad61lXeW5UTMUlzDhSaGqJszHY5hORLQvRcAfiPIJQ
	IOqa+XZva9paqo0BN8UFf7WYBj/6COVch83xAFfIulr/YIP4gzdvJ818O1eqs0juu2bFTSiZP/5
	qRLszcOEte8miOLDkeEpoqc7dVQZ8cJQ7JhKyAV4MIJw2wacR6HSL+n8ItwE8uUougVvgoNP9Fs
	3gen2li7tTRQ3h747ggnSyISQXGXhpHnWfEAZyqi6rAXoXr22KKHJhBokwgV/bUBiUi3VD/yHZr
	Ay9cCa+RPiYNIoB+VegTNYkbGNKyPpK2mZ5mvfasrNk0EXUgJEZBiH+hpYD0WqV58FY1eMMkXdY
	UeKTJ88FNID/KgqCkcGclA7raZChZIQK+SJeWH1q0FmqesKdSE/Jo7t4LEp+ZyG6I+cS1GszxGr
	oBOpTeeYunXejhGhb5DEBKd/rV3IAgs9Daj1cXTbCh7RSbM1NhXTc3jMsUu9QaxyUySnUx7gRXQ
	1Q75Y=
X-Received: by 2002:a05:7300:2148:b0:38d:1c2:d945 with SMTP id 5a478bee46e88-38d01c2dae6mr21540283eec.17.1798326890208;
        Sat, 26 Dec 2026 15:14:50 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm10252859eec.19.2026.12.26.15.14.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:14:49 -0800 (PST)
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
Subject: [PATCH net v3 10/10] selftests: net: sctp: feed the receiver exact chunk sequences
Date: Sat, 26 Dec 2026 15:14:37 -0800
Message-ID: <20261226231437.304988-11-austin.linux@gmail.com>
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

Add sctp_inject, a scripted SCTP peer, and cases for the receive path
that depend on the exact order chunks arrive in, which a real sender
and a lossy link only produce by chance: early and late fragments of
messages a FORWARD TSN skipped, which skip is remembered and for how
long, FORWARD TSNs beside a live partial delivery or skipping one, and
when partial delivery of DATA can start, what waits for it, and how it
ends.

The peer does the handshake and sends each chunk in its own packet
over AF_PACKET on a veth whose namespace has no address, so that its
own SCTP stack never sees the association.  The receiver is read after
every step, and a case passes if the reads match, the receiver never
sends an ABORT, partial delivery is aborted as often as expected, and
the receiver holds no data at the end.  The receiver closes with
SO_LINGER at 0, so the association ends with an ABORT, as the peer
never answers a SHUTDOWN.

Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 tools/testing/selftests/net/.gitignore     |   1 +
 tools/testing/selftests/net/Makefile       |   2 +
 tools/testing/selftests/net/sctp_inject.c  | 859 +++++++++++++++++++++
 tools/testing/selftests/net/sctp_inject.sh | 268 +++++++
 4 files changed, 1130 insertions(+)
 create mode 100644 tools/testing/selftests/net/sctp_inject.c
 create mode 100755 tools/testing/selftests/net/sctp_inject.sh

diff --git a/tools/testing/selftests/net/.gitignore b/tools/testing/selftests/net/.gitignore
index dfba4e133210..122ff8f31653 100644
--- a/tools/testing/selftests/net/.gitignore
+++ b/tools/testing/selftests/net/.gitignore
@@ -36,6 +36,7 @@ reuseport_dualstack
 rxtimestamp
 sctp_hello
 sctp_ifwdtsn
+sctp_inject
 sk_bind_sendto_listen
 sk_connect_zero_addr
 sk_so_peek_off
diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 5c9bec88f8cd..d51d7b2b3f7c 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -94,6 +94,7 @@ TEST_PROGS := \
 	run_netsocktests \
 	rxtimestamp.sh \
 	sctp_ifwdtsn.sh \
+	sctp_inject.sh \
 	sctp_vrf.sh \
 	skf_net_off.sh \
 	srv6_csum_complete_test.sh \
@@ -170,6 +171,7 @@ TEST_GEN_FILES := \
 	rxtimestamp \
 	sctp_hello \
 	sctp_ifwdtsn \
+	sctp_inject \
 	skf_net_off \
 	so_netns_cookie \
 	so_rcv_listener \
diff --git a/tools/testing/selftests/net/sctp_inject.c b/tools/testing/selftests/net/sctp_inject.c
new file mode 100644
index 000000000000..8b07fea8c7a3
--- /dev/null
+++ b/tools/testing/selftests/net/sctp_inject.c
@@ -0,0 +1,859 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Helper for sctp_inject.sh: a scripted SCTP peer, to send exact chunk
+ * sequences at the kernel's SCTP receiver.
+ *
+ * The receiver is a SOCK_SEQPACKET socket in the current network namespace,
+ * at SRV_ADDR. The peer sends and receives raw frames on veth0 in the
+ * namespace given on the command line, which has no address, so that its
+ * own SCTP stack never sees the association. Each chunk goes in a packet
+ * of its own, and the receiver is read after every step. A test passes
+ * if the reads match, the receiver never sends an ABORT, partial delivery
+ * is aborted as often as expected, and the receiver holds no data at the
+ * end.
+ *
+ * Notation in the tests below: DATA(tsn, flags, sid, ssn, len),
+ * IDATA(tsn, flags, sid, mid, fsn, len), FWD(cum, sid, ssn), FWD_TSN(cum)
+ * and IFWD(cum, sid, unordered, mid), with TSNs relative to the peer's
+ * initial TSN. A read is its length, negative if it ended a message.
+ *
+ * Usage: sctp_inject <peer netns> <test>
+ * Exit status: 0 pass, 1 fail, 4 skip.
+ */
+#include <endian.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <poll.h>
+#include <sched.h>
+#include <stdbool.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <arpa/inet.h>
+#include <linux/if_packet.h>
+#include <net/ethernet.h>
+#include <net/if.h>
+#include <netinet/in.h>
+#include <sys/ioctl.h>
+#include <sys/socket.h>
+#include <linux/sctp.h>
+
+#include "kselftest.h"
+
+#ifndef SOL_SCTP
+#define SOL_SCTP	132
+#endif
+
+#define SRV_ADDR	"10.0.0.1"
+#define PEER_ADDR	"10.0.0.2"
+#define SRV_PORT	5000
+#define PEER_PORT	5001
+#define PEER_TAG	0x11223344
+#define PEER_TSN	1000
+#define PD_POINT	1000
+#define FRAG		1200	/* payload of a fragment */
+#define LAST		100	/* payload of a last fragment or whole message */
+#define STEP_MS		30
+#define MAX_READS	16
+#define MAX_STEPS	8
+#define NO_SID		0xffff	/* a FORWARD TSN that names no stream */
+
+#define F_E		0x01
+#define F_B		0x02
+#define F_U		0x04
+
+#define CHUNK_DATA	0
+#define CHUNK_INIT	1
+#define CHUNK_INIT_ACK	2
+#define CHUNK_SACK	3
+#define CHUNK_ABORT	6
+#define CHUNK_COOKIE	10
+#define CHUNK_COOKIE_ACK 11
+#define CHUNK_IDATA	64
+#define CHUNK_FWD	192
+#define CHUNK_IFWD	194
+
+enum step_type { STEP_END, DATA, IDATA, FWD, IFWD, RESTART };
+
+struct step {
+	enum step_type type;
+	uint32_t tsn;		/* cumulative TSN for FWD and IFWD */
+	uint8_t flags;		/* the unordered flag for IFWD */
+	uint16_t sid;
+	uint32_t seq;		/* SSN or MID */
+	uint32_t fsn;
+	int len;
+};
+
+struct test {
+	const char *name;
+	bool intl;		/* negotiate I-DATA */
+	struct step steps[MAX_STEPS];
+	int reads[MAX_READS];	/* expected; 0 ends the list */
+	int any_reads;		/* or: this many bytes, last read ending it */
+	int pd_aborts;		/* expected partial delivery aborts */
+};
+
+#define S_DATA(t, f, s, n, l)	  { DATA, t, f, s, n, 0, l }
+#define S_IDATA(t, f, s, m, n, l) { IDATA, t, f, s, m, n, l }
+#define S_FWD(c, s, n)		  { FWD, c, 0, s, n, 0, 0 }
+#define S_FWD_TSN(c)		  { FWD, c, 0, NO_SID, 0, 0, 0 }
+#define S_IFWD(c, s, u, m)	  { IFWD, c, u, s, m, 0, 0 }
+#define S_RESTART		  { RESTART }	/* new tag and TSNs */
+
+static const struct test tests[] = {
+	/* The middle of a skipped ordered message arrives after the
+	 * FORWARD TSN. It is late, not a protocol violation. The first
+	 * fragment is past the partial delivery point, so the skip aborts
+	 * its partial delivery.
+	 */
+	{ .name = "late_ordered_data",
+	  .steps = { S_DATA(0, F_B, 1, 0, FRAG), S_FWD(0, 1, 0),
+		     S_DATA(2, 0, 1, 0, FRAG), S_DATA(1, F_B | F_E, 0, 0, LAST),
+		     S_DATA(3, F_B | F_E, 1, 1, LAST) },
+	  .reads = { FRAG, -LAST, -LAST }, .pd_aborts = 1 },
+	{ .name = "late_ordered_idata", .intl = true,
+	  .steps = { S_IDATA(0, F_B, 1, 0, 0, FRAG), S_IFWD(0, 1, 0, 0),
+		     S_IDATA(2, 0, 1, 0, 2, FRAG),
+		     S_IDATA(1, F_B | F_E, 0, 0, 0, LAST),
+		     S_IDATA(3, F_B | F_E, 1, 1, 0, LAST) },
+	  .reads = { FRAG, -LAST, -LAST }, .pd_aborts = 1 },
+	/* Fragments of a skipped message that arrived before the FORWARD
+	 * TSN, above its cumulative TSN, must go with the skip. Once the
+	 * late ones move the cumulative TSN past them, nothing else frees
+	 * them, and the next message can't start a partial delivery.
+	 */
+	{ .name = "early_ordered_data",
+	  .steps = { S_DATA(3, 0, 1, 0, FRAG), S_FWD(1, 1, 0),
+		     S_DATA(2, 0, 1, 0, FRAG), S_DATA(4, F_E, 1, 0, LAST),
+		     S_DATA(5, F_B, 2, 0, FRAG), S_DATA(6, F_E, 2, 0, LAST) },
+	  .reads = { FRAG, -LAST } },
+	/* Late fragments of a skipped unordered message must be dropped,
+	 * also after another message on the stream.
+	 */
+	{ .name = "late_unordered_idata", .intl = true,
+	  .steps = { S_IDATA(0, F_U | F_B, 1, 0, 0, FRAG),
+		     S_IFWD(0, 1, 1, 0),
+		     S_IDATA(1, F_U | F_B | F_E, 1, 1, 0, LAST),
+		     S_IDATA(2, F_U, 1, 0, 1, FRAG),
+		     S_IDATA(3, F_U | F_E, 1, 0, 2, LAST) },
+	  .reads = { FRAG, -LAST }, .pd_aborts = 1 },
+	/* An older I-FORWARD-TSN arriving after a newer one doesn't make
+	 * the receiver forget the newer skip: a late fragment of MID 5 is
+	 * still dropped.
+	 */
+	{ .name = "unordered_skip_highest", .intl = true,
+	  .steps = { S_IFWD(1, 1, 1, 5), S_IFWD(0, 1, 1, 3),
+		     S_IDATA(2, F_U, 1, 5, 1, FRAG),
+		     S_IDATA(3, F_U | F_B | F_E, 1, 6, 0, LAST) },
+	  .reads = { -LAST } },
+	/* The skip is still remembered just short of that distance. */
+	{ .name = "unordered_skip_remembered", .intl = true,
+	  .steps = { S_IFWD(0, 1, 1, 0),
+		     S_IDATA(1, F_U | F_B | F_E, 1, (1U << 30) - 1, 0, LAST),
+		     S_IDATA(2, F_U | F_E, 1, 0, 1, LAST) },
+	  .reads = { -LAST } },
+	/* A skipped unordered MID can be sent again 2^32 messages later,
+	 * so the skip is forgotten once the stream is 2^30 messages past
+	 * it, the shortest distance that does so.  MID 0 is then delivered,
+	 * not dropped as a late fragment.
+	 */
+	{ .name = "unordered_skip_expires", .intl = true,
+	  .steps = { S_IFWD(0, 1, 1, 0),
+		     S_IDATA(1, F_U | F_B | F_E, 1, 1U << 30, 0, LAST),
+		     S_IDATA(2, F_U | F_B | F_E, 1, 0, 0, LAST) },
+	  .reads = { -LAST, -LAST } },
+	/* A FORWARD TSN about an earlier message, sent twice, must not
+	 * abort the partial delivery of a live one.
+	 */
+	{ .name = "fwdtsn_beside_live_pd",
+	  .steps = { S_DATA(1, F_B, 1, 0, FRAG), S_DATA(2, 0, 1, 0, FRAG),
+		     S_FWD(0, 0, 0), S_DATA(3, 0, 1, 0, FRAG), S_FWD(0, 0, 0),
+		     S_DATA(4, F_E, 1, 0, LAST) },
+	  .any_reads = 3 * FRAG + LAST },
+	/* A FORWARD TSN that skips the rest of a message in partial
+	 * delivery must abort it, once. An unordered message can only be
+	 * skipped by TSN: this one names an abandoned message on another
+	 * stream.
+	 */
+	{ .name = "fwdtsn_skips_unordered_pd",
+	  .steps = { S_DATA(0, F_U | F_B, 1, 0, FRAG), S_FWD(2, 2, 0),
+		     S_DATA(3, F_U | F_B | F_E, 1, 0, LAST) },
+	  .reads = { FRAG, -LAST }, .pd_aborts = 1 },
+	/* A sender that frees the unsent rest of an abandoned message
+	 * without TSNs skips it up to the last fragment it sent. The next
+	 * TSN is then the first fragment of the next message.
+	 */
+	{ .name = "fwdtsn_reaches_unordered_pd",
+	  .steps = { S_DATA(0, F_U | F_B, 1, 0, FRAG), S_FWD_TSN(0),
+		     S_DATA(1, F_U | F_B, 1, 0, FRAG),
+		     S_DATA(2, F_U | F_E, 1, 0, LAST) },
+	  .reads = { FRAG, FRAG, -LAST }, .pd_aborts = 1 },
+	/* The same when more than one fragment was handed over: the
+	 * cumulative TSN reaches the first one, and the rest was freed.
+	 */
+	{ .name = "fwdtsn_reaches_pd_start",
+	  .steps = { S_DATA(0, F_U | F_B, 1, 0, FRAG),
+		     S_DATA(1, F_U, 1, 0, FRAG), S_FWD_TSN(0),
+		     S_DATA(2, F_U | F_B | F_E, 1, 0, LAST) },
+	  .reads = { FRAG, FRAG, -LAST }, .pd_aborts = 1 },
+	/* An ordered one is skipped by TSN and named. */
+	{ .name = "fwdtsn_skips_ordered_pd",
+	  .steps = { S_DATA(0, F_B, 1, 0, FRAG), S_FWD(1, 1, 0),
+		     S_DATA(2, F_B | F_E, 1, 1, LAST) },
+	  .reads = { FRAG, -LAST }, .pd_aborts = 1 },
+	/* The same when the FORWARD TSN reaches only the first of the
+	 * fragments handed over.
+	 */
+	{ .name = "fwdtsn_names_ordered_pd",
+	  .steps = { S_DATA(0, F_B, 1, 0, FRAG), S_DATA(1, 0, 1, 0, FRAG),
+		     S_FWD(0, 1, 0), S_DATA(2, F_B | F_E, 1, 1, LAST) },
+	  .reads = { FRAG, FRAG, -LAST }, .pd_aborts = 1 },
+	/* A peer can also name the message without its cumulative TSN
+	 * reaching it, against RFC 3758. Partial delivery must still end,
+	 * or the next message waits behind it.
+	 */
+	{ .name = "fwdtsn_names_pd_only",
+	  .steps = { S_DATA(0, F_B | F_E, 2, 0, LAST),
+		     S_DATA(1, F_B, 1, 0, FRAG), S_FWD(0, 1, 0),
+		     S_DATA(2, F_B | F_E, 1, 1, LAST) },
+	  .reads = { -LAST, FRAG, -LAST }, .pd_aborts = 1 },
+	/* Partial delivery of SSN 1 must wait for SSN 0, here a whole
+	 * message that fills the gap below it.
+	 */
+	{ .name = "pd_waits_for_whole",
+	  .steps = { S_DATA(1, F_B, 1, 1, FRAG),
+		     S_DATA(0, F_B | F_E, 1, 0, LAST),
+		     S_DATA(2, 0, 1, 1, FRAG), S_DATA(3, F_E, 1, 1, LAST) },
+	  .reads = { -LAST, 2 * FRAG, -LAST } },
+	/* The same when the message below is fragmented: it can't be
+	 * reassembled during partial delivery.
+	 */
+	{ .name = "pd_waits_for_fragmented",
+	  .steps = { S_DATA(2, F_B, 1, 1, FRAG), S_DATA(0, F_B, 1, 0, FRAG),
+		     S_DATA(1, F_E, 1, 0, LAST), S_DATA(3, F_E, 1, 1, LAST) },
+	  .reads = { -(FRAG + LAST), -(FRAG + LAST) } },
+	{ .name = "pd_other_stream",
+	  .steps = { S_DATA(1, F_B, 2, 0, FRAG), S_DATA(2, F_E, 2, 0, LAST),
+		     S_DATA(0, F_B | F_E, 1, 0, LAST) },
+	  .reads = { -(FRAG + LAST), -LAST } },
+	{ .name = "pd_unordered",
+	  .steps = { S_DATA(1, F_U | F_B, 1, 0, FRAG),
+		     S_DATA(2, F_U | F_E, 1, 0, LAST),
+		     S_DATA(0, F_B | F_E, 1, 0, LAST) },
+	  .reads = { -(FRAG + LAST), -LAST } },
+	{ .name = "pd_after_fwdtsn",
+	  .steps = { S_DATA(1, F_B, 1, 1, FRAG), S_FWD(0, 1, 0),
+		     S_DATA(2, 0, 1, 1, FRAG), S_DATA(3, F_E, 1, 1, LAST) },
+	  .reads = { 2 * FRAG, -LAST } },
+	/* A message with a later SSN must not be handed over first. */
+	{ .name = "pd_ssn_ahead",
+	  .steps = { S_DATA(0, F_B, 1, 1, FRAG), S_DATA(1, 0, 1, 1, FRAG),
+		     S_DATA(3, F_B | F_E, 1, 0, LAST),
+		     S_DATA(2, F_E, 1, 1, LAST) },
+	  .reads = { -LAST, -(2 * FRAG + LAST) } },
+	/* Partial delivery must go on once a whole message fills the gap
+	 * before it.
+	 */
+	{ .name = "pd_after_gap",
+	  .steps = { S_DATA(1, F_B, 2, 0, FRAG),
+		     S_DATA(0, F_B | F_E, 1, 0, LAST),
+		     S_DATA(2, 0, 2, 0, FRAG), S_DATA(3, F_E, 2, 0, LAST) },
+	  .reads = { -LAST, 2 * FRAG, -LAST } },
+	/* A whole fragmented message that a FORWARD TSN releases from the
+	 * ordering lobby must wait for the partial delivery on another
+	 * stream, not be read as its end.
+	 */
+	{ .name = "pd_lobby_reaped",
+	  .steps = { S_DATA(0, F_B, 2, 1, LAST), S_DATA(1, F_E, 2, 1, LAST),
+		     S_DATA(2, F_B, 1, 0, FRAG), S_FWD(1, 2, 0),
+		     S_DATA(3, F_E, 1, 0, LAST) },
+	  .reads = { FRAG, -LAST, -(2 * LAST) } },
+	/* Messages that waited in the lobby during partial delivery go
+	 * first when it ends, in order.
+	 */
+	{ .name = "pd_lobby_first",
+	  .steps = { S_DATA(0, F_B, 1, 0, FRAG),
+		     S_DATA(3, F_B | F_E, 2, 0, LAST),
+		     S_DATA(4, F_B, 2, 1, FRAG), S_DATA(5, F_E, 2, 1, LAST),
+		     S_DATA(1, 0, 1, 0, FRAG), S_DATA(2, F_E, 1, 0, LAST) },
+	  .reads = { FRAG, FRAG, -LAST, -LAST, -(FRAG + LAST) } },
+	/* A restart frees the rest of the message in partial delivery.
+	 * Messages after it, whole or fragmented, must not wait for it.
+	 */
+	{ .name = "restart_ends_pd",
+	  .steps = { S_DATA(0, F_B, 1, 0, FRAG), S_RESTART,
+		     S_DATA(0, F_B | F_E, 1, 0, LAST),
+		     S_DATA(1, F_B, 1, 1, FRAG), S_DATA(2, F_E, 1, 1, LAST) },
+	  .reads = { FRAG, -LAST, FRAG, -LAST }, .pd_aborts = 1 },
+	{ .name = "restart_ends_pd_idata", .intl = true,
+	  .steps = { S_IDATA(0, F_B, 1, 0, 0, FRAG), S_RESTART,
+		     S_IDATA(0, F_B | F_E, 1, 0, 0, LAST),
+		     S_IDATA(1, F_B, 1, 1, 0, FRAG),
+		     S_IDATA(2, F_E, 1, 1, 0, LAST) },
+	  .reads = { FRAG, -LAST, FRAG, -LAST }, .pd_aborts = 1 },
+};
+
+static const struct test *t;
+
+static int pkt_fd, ifindex;
+static uint8_t peer_mac[ETH_ALEN];
+static uint8_t srv_mac[ETH_ALEN];
+static uint32_t srv_tag;
+static uint32_t peer_tag = PEER_TAG;
+static uint32_t peer_tsn = PEER_TSN;	/* step TSNs count from here */
+static int aborts;
+
+struct reads {
+	int len[MAX_READS];
+	int n;
+	int bytes;
+	bool eor;		/* the last read ended a message */
+	int pd_aborts;
+	int pd_bad;		/* other partial delivery events */
+};
+
+static void die(const char *what)
+{
+	fprintf(stderr, "%s: %s\n", what, strerror(errno));
+	exit(KSFT_FAIL);
+}
+
+static uint32_t crc32c(const uint8_t *p, size_t len)
+{
+	uint32_t crc = ~0U;
+	int i;
+
+	while (len--) {
+		crc ^= *p++;
+		for (i = 0; i < 8; i++)
+			crc = crc & 1 ? (crc >> 1) ^ 0x82f63b78 : crc >> 1;
+	}
+	return ~crc;
+}
+
+static uint16_t ip_csum(const void *buf, int len)
+{
+	const uint16_t *p = buf;
+	uint32_t sum = 0;
+
+	for (; len > 1; len -= 2)
+		sum += *p++;
+	while (sum >> 16)
+		sum = (sum & 0xffff) + (sum >> 16);
+	return ~sum;
+}
+
+static void put16(uint8_t *p, uint16_t v)
+{
+	v = htons(v);
+	memcpy(p, &v, 2);
+}
+
+static void put32(uint8_t *p, uint32_t v)
+{
+	v = htonl(v);
+	memcpy(p, &v, 4);
+}
+
+static uint16_t get16(const uint8_t *p)
+{
+	uint16_t v;
+
+	memcpy(&v, p, 2);
+	return ntohs(v);
+}
+
+static uint32_t get32(const uint8_t *p)
+{
+	uint32_t v;
+
+	memcpy(&v, p, 4);
+	return ntohl(v);
+}
+
+/* Send one SCTP packet carrying @len bytes of chunks, padded already. */
+static void send_pkt(uint32_t tag, const uint8_t *chunks, size_t len)
+{
+	uint8_t buf[ETH_HLEN + 20 + 12 + 2048] = {};
+	struct sockaddr_ll sll = {
+		.sll_family = AF_PACKET,
+		.sll_ifindex = ifindex,
+		.sll_halen = ETH_ALEN,
+	};
+	uint8_t *ip = buf + ETH_HLEN;
+	uint8_t *sh = ip + 20;
+
+	if (len > sizeof(buf) - (sh + 12 - buf))
+		die("chunk too long");
+	memcpy(buf, srv_mac, ETH_ALEN);
+	memcpy(buf + ETH_ALEN, peer_mac, ETH_ALEN);
+	put16(buf + 2 * ETH_ALEN, ETH_P_IP);
+
+	ip[0] = 0x45;
+	put16(ip + 2, 20 + 12 + len);
+	ip[6] = 0x40;		/* DF */
+	ip[8] = 64;
+	ip[9] = IPPROTO_SCTP;
+	inet_pton(AF_INET, PEER_ADDR, ip + 12);
+	inet_pton(AF_INET, SRV_ADDR, ip + 16);
+	memcpy(ip + 10, &(uint16_t){ ip_csum(ip, 20) }, 2);
+
+	put16(sh, PEER_PORT);
+	put16(sh + 2, SRV_PORT);
+	put32(sh + 4, tag);
+	memcpy(sh + 12, chunks, len);
+	/* The CRC32c is stored little endian. */
+	memcpy(sh + 8, &(uint32_t){ htole32(crc32c(sh, 12 + len)) }, 4);
+
+	memcpy(sll.sll_addr, srv_mac, ETH_ALEN);
+	if (sendto(pkt_fd, buf, sh + 12 + len - buf, 0,
+		   (struct sockaddr *)&sll, sizeof(sll)) < 0)
+		die("sendto");
+}
+
+/* Receive the chunks of one SCTP packet from the receiver, or return 0
+ * once @ms pass without one.
+ */
+static int recv_pkt(uint8_t *chunks, size_t size, int ms)
+{
+	struct pollfd pfd = { .fd = pkt_fd, .events = POLLIN };
+	uint8_t buf[ETH_HLEN + 20 + 12 + 4096];
+
+	while (poll(&pfd, 1, ms) > 0) {
+		uint8_t *ip = buf + ETH_HLEN;
+		struct sockaddr_ll sll;
+		socklen_t slen = sizeof(sll);
+		ssize_t n;
+		int ihl, len;
+
+		n = recvfrom(pkt_fd, buf, sizeof(buf), 0,
+			     (struct sockaddr *)&sll, &slen);
+		/* Skip the peer's own packets. */
+		if (n < ETH_HLEN + 20 + 12 ||
+		    sll.sll_pkttype == PACKET_OUTGOING ||
+		    get16(buf + 2 * ETH_ALEN) != ETH_P_IP ||
+		    ip[9] != IPPROTO_SCTP)
+			continue;
+		ihl = (ip[0] & 0xf) * 4;
+		len = n - ETH_HLEN - ihl - 12;
+		if (len < 0 || (size_t)len > size)
+			continue;
+		memcpy(chunks, ip + ihl + 12, len);
+		return len;
+	}
+	return 0;
+}
+
+/* Count any ABORT among the chunks the receiver sent. */
+static void note_chunks(const uint8_t *c, int len)
+{
+	int off = 0;
+
+	while (off + 4 <= len) {
+		int clen = get16(c + off + 2);
+
+		if (clen < 4)
+			break;
+		if (c[off] == CHUNK_ABORT) {
+			printf("receiver sent an ABORT\n");
+			aborts++;
+		}
+		off += (clen + 3) & ~3;
+	}
+}
+
+static int pad4(int len)
+{
+	return (len + 3) & ~3;
+}
+
+static bool handshake(void);
+
+static void send_step(const struct step *s)
+{
+	uint8_t c[2048];
+	int len = 0;
+
+	memset(c, 0x5a, sizeof(c));
+	switch (s->type) {
+	case STEP_END:
+		return;
+	case RESTART:
+		/* A new INIT tag makes the COOKIE ECHO a restart. */
+		peer_tag++;
+		peer_tsn += 0x10000;
+		if (!handshake())
+			die("restart");
+		return;
+	case DATA:
+		len = 16 + s->len;
+		c[0] = CHUNK_DATA;
+		c[1] = s->flags;
+		put16(c + 2, len);
+		put32(c + 4, peer_tsn + s->tsn);
+		put16(c + 8, s->sid);
+		put16(c + 10, s->seq);
+		put32(c + 12, 0);
+		break;
+	case IDATA:
+		len = 20 + s->len;
+		c[0] = CHUNK_IDATA;
+		c[1] = s->flags;
+		put16(c + 2, len);
+		put32(c + 4, peer_tsn + s->tsn);
+		put16(c + 8, s->sid);
+		put16(c + 10, 0);
+		put32(c + 12, s->seq);
+		/* The PPID in a first fragment, the FSN in the others. */
+		put32(c + 16, s->fsn);
+		break;
+	case FWD:
+		len = s->sid == NO_SID ? 8 : 12;
+		c[0] = CHUNK_FWD;
+		c[1] = 0;
+		put16(c + 2, len);
+		put32(c + 4, peer_tsn + s->tsn);
+		if (s->sid != NO_SID) {
+			put16(c + 8, s->sid);
+			put16(c + 10, s->seq);
+		}
+		break;
+	case IFWD:
+		len = 16;
+		c[0] = CHUNK_IFWD;
+		c[1] = 0;
+		put16(c + 2, len);
+		put32(c + 4, peer_tsn + s->tsn);
+		put16(c + 8, s->sid);
+		put16(c + 10, s->flags ? 1 : 0);
+		put32(c + 12, s->seq);
+		break;
+	}
+	memset(c + len, 0, pad4(len) - len);
+	send_pkt(srv_tag, c, pad4(len));
+}
+
+/* Every partial delivery here is on stream 1. Without I-DATA, the event
+ * always says stream 0.
+ */
+static void note_pdapi(const struct sctp_pdapi_event *pe, struct reads *r)
+{
+	if (pe->pdapi_indication != SCTP_PARTIAL_DELIVERY_ABORTED ||
+	    (t->intl && pe->pdapi_stream != 1)) {
+		printf("unexpected partial delivery event %u on stream %u\n",
+		       pe->pdapi_indication, pe->pdapi_stream);
+		r->pd_bad++;
+		return;
+	}
+	printf("partial delivery aborted\n");
+	r->pd_aborts++;
+}
+
+/* Bytes the receiver still holds for the association: unread, or kept in
+ * its reassembly and ordering queues.
+ */
+static long assoc_rx_queue(void)
+{
+	/* 7 columns, TX_QUEUE, RX_QUEUE, UID, INODE, LPORT */
+	const char *fmt = "%*s %*s %*s %*s %*s %*s %*s %*u %lu %*s %*s %d";
+	unsigned long rxq;
+	char line[512];
+	long ret = -1;
+	FILE *f;
+	int lport;
+
+	f = fopen("/proc/net/sctp/assocs", "r");
+	if (!f)
+		return -1;
+	while (fgets(line, sizeof(line), f)) {
+		if (sscanf(line, fmt, &rxq, &lport) == 2 && lport == SRV_PORT)
+			ret = rxq;
+	}
+	fclose(f);
+	return ret;
+}
+
+/* Read everything the receiver has, then note what it sent the peer. */
+static void drain(int rfd, struct reads *r)
+{
+	static uint8_t buf[1 << 16];
+	uint8_t c[4096];
+	int n;
+
+	usleep(STEP_MS * 1000);
+	for (;;) {
+		struct iovec iov = { buf, sizeof(buf) };
+		struct msghdr msg = { .msg_iov = &iov, .msg_iovlen = 1 };
+		ssize_t len = recvmsg(rfd, &msg, MSG_DONTWAIT);
+
+		if (len < 0)
+			break;
+		if (msg.msg_flags & MSG_NOTIFICATION) {
+			union sctp_notification *sn = (void *)buf;
+
+			if (sn->sn_header.sn_type ==
+			    SCTP_PARTIAL_DELIVERY_EVENT)
+				note_pdapi(&sn->sn_pdapi_event, r);
+			continue;
+		}
+		if (r->n < MAX_READS)
+			r->len[r->n] = msg.msg_flags & MSG_EOR ? -len : len;
+		r->n++;
+		r->bytes += len;
+		r->eor = msg.msg_flags & MSG_EOR;
+	}
+	while ((n = recv_pkt(c, sizeof(c), 1)) > 0)
+		note_chunks(c, n);
+}
+
+static int receiver_socket(void)
+{
+	struct sockaddr_in sin = {
+		.sin_family = AF_INET,
+		.sin_port = htons(SRV_PORT),
+	};
+	struct sctp_assoc_value av = {
+		.assoc_id = SCTP_FUTURE_ASSOC,
+		.assoc_value = t->intl,
+	};
+	struct sctp_paddrparams pp = {
+		.spp_assoc_id = SCTP_FUTURE_ASSOC,
+		.spp_flags = SPP_HB_DISABLE,
+	};
+	struct sctp_event ev = {
+		.se_assoc_id = SCTP_FUTURE_ASSOC,
+		.se_type = SCTP_PARTIAL_DELIVERY_EVENT,
+		.se_on = 1,
+	};
+	struct linger lin = { .l_onoff = 1, .l_linger = 0 };
+	int fd, val;
+
+	fd = socket(AF_INET, SOCK_SEQPACKET, IPPROTO_SCTP);
+	if (fd < 0) {
+		perror("socket");
+		exit(errno == EPROTONOSUPPORT ? KSFT_SKIP : KSFT_FAIL);
+	}
+	val = 2;
+	if (setsockopt(fd, SOL_SCTP, SCTP_FRAGMENT_INTERLEAVE, &val,
+		       sizeof(val)))
+		die("SCTP_FRAGMENT_INTERLEAVE");
+	if (setsockopt(fd, SOL_SCTP, SCTP_INTERLEAVING_SUPPORTED, &av,
+		       sizeof(av))) {
+		perror("SCTP_INTERLEAVING_SUPPORTED");
+		exit(KSFT_FAIL);
+	}
+	val = PD_POINT;
+	if (setsockopt(fd, SOL_SCTP, SCTP_PARTIAL_DELIVERY_POINT, &val,
+		       sizeof(val)))
+		die("SCTP_PARTIAL_DELIVERY_POINT");
+	if (setsockopt(fd, SOL_SCTP, SCTP_PEER_ADDR_PARAMS, &pp, sizeof(pp)))
+		die("SCTP_PEER_ADDR_PARAMS");
+	if (setsockopt(fd, SOL_SCTP, SCTP_EVENT, &ev, sizeof(ev)))
+		die("SCTP_EVENT");
+	val = 1 << 20;
+	setsockopt(fd, SOL_SOCKET, SO_RCVBUF, &val, sizeof(val));
+	/* The peer never answers a SHUTDOWN, so end with an ABORT instead. */
+	if (setsockopt(fd, SOL_SOCKET, SO_LINGER, &lin, sizeof(lin)))
+		die("SO_LINGER");
+	inet_pton(AF_INET, SRV_ADDR, &sin.sin_addr);
+	if (bind(fd, (struct sockaddr *)&sin, sizeof(sin)) || listen(fd, 1))
+		die("bind/listen");
+	return fd;
+}
+
+/* Wait for a packet from the receiver whose first chunk is @type. */
+static int expect_chunk(uint8_t type, uint8_t *c, size_t size)
+{
+	int n, tries;
+
+	for (tries = 0; tries < 10; tries++) {
+		n = recv_pkt(c, size, 500);
+		if (n >= 4 && c[0] == type)
+			return n;
+	}
+	printf("no chunk of type %u from the receiver\n", type);
+	return -1;
+}
+
+/* INIT, INIT ACK, COOKIE ECHO, COOKIE ACK. */
+static bool handshake(void)
+{
+	uint8_t c[2048];
+	int n, off, len;
+
+	memset(c, 0, sizeof(c));
+	c[0] = CHUNK_INIT;
+	put32(c + 4, peer_tag);
+	put32(c + 8, 1 << 20);		/* a_rwnd */
+	put16(c + 12, 4);		/* outbound streams */
+	put16(c + 14, 4);		/* inbound streams */
+	put32(c + 16, peer_tsn);
+	off = 20;
+	put16(c + off, 0xc000);		/* Forward-TSN-Supported */
+	put16(c + off + 2, 4);
+	off += 4;
+	/* Supported Extensions */
+	put16(c + off, 0x8008);
+	c[off + 4] = CHUNK_FWD;
+	len = 5;
+	if (t->intl) {
+		c[off + 5] = CHUNK_IDATA;
+		c[off + 6] = CHUNK_IFWD;
+		len = 7;
+	}
+	put16(c + off + 2, len);
+	off += pad4(len);
+	put16(c + 2, off);
+	send_pkt(0, c, off);
+
+	n = expect_chunk(CHUNK_INIT_ACK, c, sizeof(c));
+	if (n < 20)
+		return false;
+	srv_tag = get32(c + 4);
+	len = get16(c + 2);
+	for (off = 20; off + 4 <= len && off + 4 <= n;
+	     off += pad4(get16(c + off + 2))) {
+		int plen = get16(c + off + 2);
+
+		if (plen < 4 || off + plen > n)
+			break;
+		if (get16(c + off) == 7) {	/* State Cookie */
+			uint8_t echo[2048];
+
+			if (pad4(plen) > (int)sizeof(echo))
+				break;
+			echo[0] = CHUNK_COOKIE;
+			echo[1] = 0;
+			put16(echo + 2, plen);
+			memcpy(echo + 4, c + off + 4, plen - 4);
+			memset(echo + plen, 0, pad4(plen) - plen);
+			send_pkt(srv_tag, echo, pad4(plen));
+			return expect_chunk(CHUNK_COOKIE_ACK, c,
+					    sizeof(c)) > 0;
+		}
+	}
+	printf("no State Cookie in the INIT ACK\n");
+	return false;
+}
+
+/* Open the packet socket on veth0 in @netns. */
+static void peer_socket(const char *netns)
+{
+	struct sockaddr_ll sll = {
+		.sll_family = AF_PACKET,
+		.sll_protocol = htons(ETH_P_IP),
+	};
+	int self, other, fd;
+	struct ifreq ifr = {};
+	char path[256];
+
+	snprintf(path, sizeof(path), "/run/netns/%s", netns);
+	self = open("/proc/self/ns/net", O_RDONLY);
+	other = open(path, O_RDONLY);
+	if (self < 0 || other < 0)
+		die("open netns");
+	if (setns(other, CLONE_NEWNET))
+		die("setns");
+
+	pkt_fd = socket(AF_PACKET, SOCK_RAW, htons(ETH_P_IP));
+	if (pkt_fd < 0)
+		die("AF_PACKET socket");
+	strcpy(ifr.ifr_name, "veth0");
+	if (ioctl(pkt_fd, SIOCGIFINDEX, &ifr))
+		die("SIOCGIFINDEX");
+	ifindex = ifr.ifr_ifindex;
+	if (ioctl(pkt_fd, SIOCGIFHWADDR, &ifr))
+		die("SIOCGIFHWADDR");
+	memcpy(peer_mac, ifr.ifr_hwaddr.sa_data, ETH_ALEN);
+	sll.sll_ifindex = ifindex;
+	if (bind(pkt_fd, (struct sockaddr *)&sll, sizeof(sll)))
+		die("bind AF_PACKET");
+
+	if (setns(self, CLONE_NEWNET))
+		die("setns");
+	close(other);
+	close(self);
+
+	/* The receiver's MAC, from veth0 in this namespace. */
+	fd = socket(AF_INET, SOCK_DGRAM, 0);
+	strcpy(ifr.ifr_name, "veth0");
+	if (fd < 0 || ioctl(fd, SIOCGIFHWADDR, &ifr))
+		die("receiver SIOCGIFHWADDR");
+	memcpy(srv_mac, ifr.ifr_hwaddr.sa_data, ETH_ALEN);
+	close(fd);
+}
+
+static bool check_reads(const struct reads *r)
+{
+	int i, n = 0;
+
+	if (t->any_reads) {
+		if (r->bytes == t->any_reads && r->eor)
+			return true;
+		printf("read %d bytes%s, expected %d ending a message\n",
+		       r->bytes, r->eor ? " ending a message" : "",
+		       t->any_reads);
+		return false;
+	}
+	while (n < MAX_READS && t->reads[n])
+		n++;
+	if (r->n == n && !memcmp(r->len, t->reads, n * sizeof(int)))
+		return true;
+	printf("reads:");
+	for (i = 0; i < r->n && i < MAX_READS; i++)
+		printf(" %d", r->len[i]);
+	printf(", expected:");
+	for (i = 0; i < n; i++)
+		printf(" %d", t->reads[i]);
+	printf("\n");
+	return false;
+}
+
+int main(int argc, char **argv)
+{
+	struct reads r = {};
+	int i, rfd;
+	long rxq;
+	bool ok;
+
+	if (argc != 3) {
+		fprintf(stderr, "usage: %s <peer netns> <test>\n", argv[0]);
+		return KSFT_FAIL;
+	}
+	for (i = 0; i < (int)ARRAY_SIZE(tests); i++)
+		if (!strcmp(argv[2], tests[i].name))
+			t = &tests[i];
+	if (!t) {
+		fprintf(stderr, "unknown test %s\n", argv[2]);
+		return KSFT_FAIL;
+	}
+
+	rfd = receiver_socket();
+	peer_socket(argv[1]);
+	if (!handshake())
+		return KSFT_FAIL;
+	drain(rfd, &r);
+
+	for (i = 0; i < MAX_STEPS && t->steps[i].type != STEP_END; i++) {
+		send_step(&t->steps[i]);
+		drain(rfd, &r);
+	}
+
+	ok = check_reads(&r);
+	if (aborts)
+		ok = false;
+	if (r.pd_aborts != t->pd_aborts || r.pd_bad) {
+		printf("%d partial delivery aborts, expected %d\n",
+		       r.pd_aborts, t->pd_aborts);
+		ok = false;
+	}
+	rxq = assoc_rx_queue();
+	if (rxq != 0) {
+		printf("receiver holds %ld bytes\n", rxq);
+		ok = false;
+	}
+	return ok ? KSFT_PASS : KSFT_FAIL;
+}
diff --git a/tools/testing/selftests/net/sctp_inject.sh b/tools/testing/selftests/net/sctp_inject.sh
new file mode 100755
index 000000000000..84e9b8c95864
--- /dev/null
+++ b/tools/testing/selftests/net/sctp_inject.sh
@@ -0,0 +1,268 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# SCTP receive path, fed exact chunk sequences by a scripted peer: late
+# fragments of skipped messages, and partial delivery with DATA.
+#
+# TOPO: PEER_NS (veth0, no address) <---> (veth0, 10.0.0.1) SRV_NS
+#
+# sctp_inject runs the receiver in SRV_NS and sends raw frames on veth0 in
+# PEER_NS, which has no address, so that its own SCTP stack stays out of
+# the way. See there for the sequences.
+
+source lib.sh
+
+ALL_TESTS="
+	test_late_ordered_data
+	test_late_ordered_idata
+	test_early_ordered_data
+	test_late_unordered_idata
+	test_unordered_skip_highest
+	test_unordered_skip_remembered
+	test_unordered_skip_expires
+	test_fwdtsn_beside_live_pd
+	test_fwdtsn_skips_unordered_pd
+	test_fwdtsn_reaches_unordered_pd
+	test_fwdtsn_reaches_pd_start
+	test_fwdtsn_skips_ordered_pd
+	test_fwdtsn_names_ordered_pd
+	test_fwdtsn_names_pd_only
+	test_pd_waits_for_whole
+	test_pd_waits_for_fragmented
+	test_pd_other_stream
+	test_pd_unordered
+	test_pd_after_fwdtsn
+	test_pd_ssn_ahead
+	test_pd_after_gap
+	test_pd_lobby_reaped
+	test_pd_lobby_first
+	test_restart_ends_pd
+	test_restart_ends_pd_idata
+"
+
+# Run a setup command. The config file enables everything used here, so a
+# failure fails the test, with the command and its output as the reason.
+setup_cmd()
+{
+	local out
+
+	out=$("$@" 2>&1) && return
+	check_err 1 "$*: $out"
+	return 1
+}
+
+setup()
+{
+	local mac
+
+	if ! setup_ns PEER_NS SRV_NS; then
+		RET=$ksft_skip
+		retmsg="cannot create network namespaces"
+		return 1
+	fi
+	defer cleanup_all_ns
+
+	setup_cmd ip -n "$SRV_NS" link add veth0 type veth peer name veth0 \
+		netns "$PEER_NS" || return
+	setup_cmd ip -n "$SRV_NS" addr add 10.0.0.1/24 dev veth0 || return
+	setup_cmd ip -n "$SRV_NS" link set veth0 up || return
+	setup_cmd ip -n "$PEER_NS" link set veth0 up || return
+	# The peer has no address to answer ARP with.
+	mac=$(ip -n "$PEER_NS" -br link show veth0 | awk '{ print $3 }')
+	setup_cmd ip -n "$SRV_NS" neigh add 10.0.0.2 lladdr "$mac" \
+		dev veth0 || return
+	setup_cmd ip netns exec "$SRV_NS" sysctl -wq net.sctp.intl_enable=1 \
+		net.sctp.prsctp_enable=1 || return
+}
+
+# $1: test name for sctp_inject, $2: description
+run_helper()
+{
+	RET=0
+	retmsg=
+	if ! setup; then
+		log_test "$2"
+		return
+	fi
+	ip netns exec "$SRV_NS" ./sctp_inject "$PEER_NS" "$1"
+	RET=$?
+	[ "$RET" -eq "$ksft_skip" ] || [ "$RET" -eq 0 ] || RET=$ksft_fail
+	log_test "$2"
+}
+
+# A fragment of a skipped message can arrive after the FORWARD TSN that
+# skips it. It must be dropped: neither taken as a protocol violation, nor
+# held by the receiver.
+test_late_ordered_data()
+{
+	run_helper late_ordered_data "late fragment of a skipped message"
+}
+
+test_late_ordered_idata()
+{
+	run_helper late_ordered_idata \
+		"late fragment of a skipped message (I-DATA)"
+}
+
+# Fragments of the skipped message that arrived before the FORWARD TSN, above
+# its cumulative TSN, must go too, or they hold up the next partial delivery.
+test_early_ordered_data()
+{
+	run_helper early_ordered_data "early fragment of a skipped message"
+}
+
+test_late_unordered_idata()
+{
+	run_helper late_unordered_idata \
+		"late fragments of a skipped unordered message (I-DATA)"
+}
+
+test_unordered_skip_highest()
+{
+	run_helper unordered_skip_highest \
+		"newer unordered skip is kept (I-DATA)"
+}
+
+test_unordered_skip_remembered()
+{
+	run_helper unordered_skip_remembered \
+		"skipped unordered MID is remembered (I-DATA)"
+}
+
+# The skip is forgotten long before its MID can be used again.
+test_unordered_skip_expires()
+{
+	run_helper unordered_skip_expires \
+		"skipped unordered MID can be used again (I-DATA)"
+}
+
+# A FORWARD TSN about an earlier message must not abort the partial
+# delivery of a live one, even when it is sent again.
+test_fwdtsn_beside_live_pd()
+{
+	run_helper fwdtsn_beside_live_pd \
+		"FORWARD TSN keeps a live partial delivery"
+}
+
+# A FORWARD TSN that does skip the message in partial delivery must abort
+# it, once.
+test_fwdtsn_skips_unordered_pd()
+{
+	run_helper fwdtsn_skips_unordered_pd \
+		"FORWARD TSN aborts the unordered partial delivery it skips"
+}
+
+# The same when the FORWARD TSN only reaches the last fragment delivered,
+# as from a sender that freed the rest without TSNs.
+test_fwdtsn_reaches_unordered_pd()
+{
+	run_helper fwdtsn_reaches_unordered_pd \
+		"FORWARD TSN at the last fragment aborts partial delivery"
+}
+
+test_fwdtsn_reaches_pd_start()
+{
+	run_helper fwdtsn_reaches_pd_start \
+		"FORWARD TSN at the first fragment aborts partial delivery"
+}
+
+test_fwdtsn_skips_ordered_pd()
+{
+	run_helper fwdtsn_skips_ordered_pd \
+		"FORWARD TSN aborts the ordered partial delivery it skips"
+}
+
+# The same when the FORWARD TSN names the message but stops below the
+# fragments handed over.
+test_fwdtsn_names_ordered_pd()
+{
+	run_helper fwdtsn_names_ordered_pd \
+		"FORWARD TSN reaching the first fragment handed over aborts partial delivery"
+}
+
+test_fwdtsn_names_pd_only()
+{
+	run_helper fwdtsn_names_pd_only \
+		"FORWARD TSN naming the message below it aborts partial delivery"
+}
+
+# Partial delivery of an ordered message must not start before the
+# messages ahead of it on its stream, and must go on once they arrive.
+test_pd_waits_for_whole()
+{
+	run_helper pd_waits_for_whole \
+		"partial delivery waits for a whole message ahead"
+}
+
+test_pd_waits_for_fragmented()
+{
+	run_helper pd_waits_for_fragmented \
+		"partial delivery waits for a fragmented message ahead"
+}
+
+test_pd_other_stream()
+{
+	run_helper pd_other_stream \
+		"partial delivery beside a gap on another stream"
+}
+
+test_pd_unordered()
+{
+	run_helper pd_unordered "unordered message beside a gap"
+}
+
+test_pd_after_fwdtsn()
+{
+	run_helper pd_after_fwdtsn \
+		"partial delivery once a FORWARD TSN fills the gap"
+}
+
+test_pd_ssn_ahead()
+{
+	run_helper pd_ssn_ahead "message is not handed over ahead of its SSN"
+}
+
+test_pd_after_gap()
+{
+	run_helper pd_after_gap \
+		"partial delivery goes on after a whole message fills the gap"
+}
+
+test_pd_lobby_reaped()
+{
+	run_helper pd_lobby_reaped \
+		"message released by a FORWARD TSN waits for partial delivery"
+}
+
+# Messages that waited in the lobby during partial delivery are
+# delivered before what the reassembly queue then releases.
+test_pd_lobby_first()
+{
+	run_helper pd_lobby_first \
+		"lobby is delivered first when partial delivery ends"
+}
+
+# A restart frees the message in partial delivery, so it must end it, or
+# the messages after the restart wait for it forever.
+test_restart_ends_pd()
+{
+	run_helper restart_ends_pd "a restart ends partial delivery"
+}
+
+test_restart_ends_pd_idata()
+{
+	run_helper restart_ends_pd_idata \
+		"a restart ends partial delivery (I-DATA)"
+}
+
+modprobe -q sctp
+if [ ! -d /proc/net/sctp ]; then
+	echo "SKIP: SCTP not available"
+	exit "$ksft_skip"
+fi
+
+trap defer_scopes_cleanup EXIT
+
+tests_run
+
+exit "$EXIT_STATUS"
-- 
2.47.3

