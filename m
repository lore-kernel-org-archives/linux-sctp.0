Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819310;
	b=kOk09+xfSOCHnAc7cS6W5lvf6CckiKwZGCjZzErm5xCB5DikFLviRLadUEITPuxfXBhX
	 xaBHOvBUCGeBz5uBbA3AEZHGN+cV1I2PGnWtRR3duun+dTBgtzKIUFIQkF9w1dLb/HQhz
	 ooPq2iY58mPFj9+J3O6Qxokp6YyK5caJa+3duuuhYZaA35X8y+qQ8LfLIaX/Sx7tbXCRA
	 bCL8Q1Hxlv1S9cAXslroJpitQ8tZocf3T5O9bQR9kurOhrfiKINM3ShmB6sCprCW3Kv8L
	 vQ71Da2et0WKiXzERVHOKCUZWXRX+lrF5EFtFW4+zIyHdFRr1CC4hHIt7Up0aGDOsNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819310;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=B9LOf79yRUDOIU8RaAlOiLhDYn2l/Ql998BUpu3Nsn0=;
	b=MOiWxCC8fZn/fir2AcR+Q1i9cqBgcZ5XNPNmA82+7smxkE5LxNPekjQODyij7Cj1Gts4
	 rpGJMRkhVSuT9XCu1WFP67xVUEoa5Qcvs9HzRLY4NlRXPE+jCKmHb+yHMUVuXp5AVax9l
	 zT/6Crmr/4QcZUqA6f11DVLgxegNJ9nUgTVQrrYmMu4Q1ST7WmiwkKzMjwTPI76YZhNRl
	 nT0xfIHCiSeM5CUjvHL0k/b7Fa0oQz3dq8J16DD2PLN2mmNDjQK0+N2LDqdZF/BN9SVEV
	 wcxspQ+D4ctrhe20fWA/j2iLt8Wh2I0LY5jdpnTvW2704IBbv1q2N2PG5ebjinuUPAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=S4FTlkT7;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5464C606A32D;
	Wed,  9 Dec 2026 12:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5464C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=S4FTlkT7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=B9
	LOf79yRUDOIU8RaAlOiLhDYn2l/Ql998BUpu3Nsn0=; b=S4FTlkT7zD+9XINDLn
	3ZcNaaRSaZ/Z7MKiaAYPzhUPkEryRVGpDY2mAQE4zrHhtD1YsyKIRS6Q/z5Fq2ak
	HpZoHvMLDwIhQrOSx3aWBdH/OEGHtInt3oq75pLBHJl/5KEZqX0hohvJwYyCiEQI
	qT4qykO8V7UsbgI3gWgrnXJE0=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDnD+5FSRlrwGMxOg--.29599S2;
	Wed, 09 Dec 2026 20:27:49 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net v2] sctp: validate SACK gap-ack block ranges
Date: Wed,  9 Dec 2026 12:27:48 +0000
Message-Id: <20261209122748.3833098-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <willemb.269cbda263ff@google.com>
References: <179613469562.187341.14965162957276514602.1796134695.3-1-shawnq1@163.com> <179635072618.3146.12542354371056584235@kernel.org> <willemb.269cbda263ff@google.com>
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
X-CM-TRANSID:_____wDnD+5FSRlrwGMxOg--.29599S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxtFWkurW7uF1rKrWrKr1DAwb_yoW3WFy5pa
	98Kr4FkFs7JF4xXayS9r48Cr4fCw4kJa43GF17Kwnayay3GrySgry0yw4Yyr1qyrZ5uasr
	ZF4Ygw13Gr15Ga7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UArchUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzwaEkmsZSUbL8gAA3b

sctp: validate SACK gap-ack block ranges

A peer can send a SACK with Gap Ack Blocks that make
sctp_sack_update_unack_data() subtract more than the 16-bit outstanding DATA
count. A zero start or inverted range can do that directly; overlapping,
out-of-order, or unsent TSNs also violate assumptions used to process the
blocks.

Validate the complete gap list before queueing the SACK for outqueue
processing. If any block is malformed or extends beyond the highest TSN sent,
ignore all gap information for that SACK while continuing to process its
cumulative TSN Ack and a_rwnd. Keep the existing rejection of a cumulative TSN
Ack beyond next_tsn.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---

Changes in v2:
- Ignore the entire malformed gap list while continuing to process the SACK's
  cumulative TSN Ack and advertised receiver window.
- Carry the validated Gap Ack Block count through all outqueue consumers.
- Fix the reproduction script to apply the downloaded fix.patch.

Testing on commit 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046:
- Built baseline and patched x86-64 kernels with CONFIG_IP_SCTP=y and CONFIG_TUN=y.
- Ran eight SACK modes on both kernels under QEMU TCG (16 runs total).
- Patched malformed-gap cases kept the association established, processed valid
  cumulative acknowledgements and a_rwnd, and recorded no packet discard.
- Valid-gap and no-gap controls retained their expected unacknowledged DATA
  counts. All guests powered off without a kernel warning, oops, BUG, or panic.

Reproduction: https://gist.github.com/shaos26/08241891ab01c14e900a41e9b09cb4b4

 include/net/sctp/structs.h |  2 ++
 net/sctp/outqueue.c        | 30 ++++++++++++++++++------------
 net/sctp/sm_statefuns.c    | 25 ++++++++++++++++++++++++-
 3 files changed, 44 insertions(+), 13 deletions(-)

diff --git a/include/net/sctp/structs.h b/include/net/sctp/structs.h
index b21f23b736fd2..66f86df74c184 100644
--- a/include/net/sctp/structs.h
+++ b/include/net/sctp/structs.h
@@ -599,4 +599,6 @@ struct sctp_chunk {
 	struct sctp_chunkhdr *chunk_hdr;
 	struct sctphdr *sctp_hdr;
+	/* Gap Ack Blocks accepted for SACK processing. */
+	__u16 sack_gap_ack_blocks;
 
 	/* This needs to be recoverable for SCTP_SEND_FAILED events. */
diff --git a/net/sctp/outqueue.c b/net/sctp/outqueue.c
index 3dafa6e6cab3b..20acd7cdfc8c2 100644
--- a/net/sctp/outqueue.c
+++ b/net/sctp/outqueue.c
@@ -40,5 +40,6 @@
 
 /* Declare internal functions here.  */
-static int sctp_acked(struct sctp_sackhdr *sack, __u32 tsn);
+static int sctp_acked(struct sctp_sackhdr *sack, int gap_ack_blocks,
+		      __u32 tsn);
 static void sctp_check_transmitted(struct sctp_outq *q,
 				   struct list_head *transmitted_queue,
@@ -46,4 +47,5 @@ static void sctp_check_transmitted(struct sctp_outq *q,
 				   union sctp_addr *saddr,
 				   struct sctp_sackhdr *sack,
+				   int gap_ack_blocks,
 				   __u32 *highest_new_tsn);
 
@@ -1228,5 +1230,6 @@ static void sctp_outq_flush(struct sctp_outq *q, int rtx_timeout, gfp_t gfp)
 /* Update unack_data based on the incoming SACK chunk */
 static void sctp_sack_update_unack_data(struct sctp_association *assoc,
-					struct sctp_sackhdr *sack)
+					struct sctp_sackhdr *sack,
+					int gap_ack_blocks)
 {
 	union sctp_sack_variable *frags;
@@ -1237,5 +1240,5 @@ static void sctp_sack_update_unack_data(struct sctp_association *assoc,
 
 	frags = (union sctp_sack_variable *)(sack + 1);
-	for (i = 0; i < ntohs(sack->num_gap_ack_blocks); i++) {
+	for (i = 0; i < gap_ack_blocks; i++) {
 		unack_data -= ((ntohs(frags[i].gab.end) -
 				ntohs(frags[i].gab.start) + 1));
@@ -1276,6 +1279,6 @@ int sctp_outq_sack(struct sctp_outq *q, struct sctp_chunk *chunk)
 
 	sack_ctsn = ntohl(sack->cum_tsn_ack);
-	gap_ack_blocks = ntohs(sack->num_gap_ack_blocks);
-	asoc->stats.gapcnt += gap_ack_blocks;
+	gap_ack_blocks = chunk->sack_gap_ack_blocks;
+	asoc->stats.gapcnt += ntohs(sack->num_gap_ack_blocks);
 	/*
 	 * SFR-CACC algorithm:
@@ -1332,5 +1335,6 @@ int sctp_outq_sack(struct sctp_outq *q, struct sctp_chunk *chunk)
 	 * and free those chunks that we can.
 	 */
-	sctp_check_transmitted(q, &q->retransmit, NULL, NULL, sack, &highest_new_tsn);
+	sctp_check_transmitted(q, &q->retransmit, NULL, NULL, sack,
+			       gap_ack_blocks, &highest_new_tsn);
 
 	/* Run through the transmitted queue.
@@ -1342,4 +1346,5 @@ int sctp_outq_sack(struct sctp_outq *q, struct sctp_chunk *chunk)
 		sctp_check_transmitted(q, &transport->transmitted,
 				       transport, &chunk->source, sack,
+				       gap_ack_blocks,
 				       &highest_new_tsn);
 		/*
@@ -1369,5 +1374,5 @@ int sctp_outq_sack(struct sctp_outq *q, struct sctp_chunk *chunk)
 
 	/* Update unack_data field in the assoc. */
-	sctp_sack_update_unack_data(asoc, sack);
+	sctp_sack_update_unack_data(asoc, sack, gap_ack_blocks);
 
 	ctsn = asoc->ctsn_ack_point;
@@ -1442,4 +1447,5 @@ static void sctp_check_transmitted(struct sctp_outq *q,
 				   union sctp_addr *saddr,
 				   struct sctp_sackhdr *sack,
+				   int gap_ack_blocks,
 				   __u32 *highest_new_tsn_in_sack)
 {
@@ -1482,5 +1488,5 @@ static void sctp_check_transmitted(struct sctp_outq *q,
 
 		tsn = ntohl(tchunk->subh.data_hdr->tsn);
-		if (sctp_acked(sack, tsn)) {
+		if (sctp_acked(sack, gap_ack_blocks, tsn)) {
 			/* If this queue is the retransmit queue, the
 			 * retransmit timer has already reclaimed
@@ -1774,9 +1780,10 @@ static void sctp_mark_missing(struct sctp_outq *q,
 
 /* Is the given TSN acked by this packet?  */
-static int sctp_acked(struct sctp_sackhdr *sack, __u32 tsn)
+static int sctp_acked(struct sctp_sackhdr *sack, int gap_ack_blocks,
+		      __u32 tsn)
 {
 	__u32 ctsn = ntohl(sack->cum_tsn_ack);
 	union sctp_sack_variable *frags;
-	__u16 tsn_offset, blocks;
+	__u16 tsn_offset;
 	int i;
 
@@ -1797,7 +1804,6 @@ static int sctp_acked(struct sctp_sackhdr *sack, __u32 tsn)
 
 	frags = (union sctp_sack_variable *)(sack + 1);
-	blocks = ntohs(sack->num_gap_ack_blocks);
 	tsn_offset = tsn - ctsn;
-	for (i = 0; i < blocks; ++i) {
+	for (i = 0; i < gap_ack_blocks; ++i) {
 		if (tsn_offset >= ntohs(frags[i].gab.start) &&
 		    tsn_offset <= ntohs(frags[i].gab.end))
diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
index 6a4205de0aa69..4cd00e4483e7a 100644
--- a/net/sctp/sm_statefuns.c
+++ b/net/sctp/sm_statefuns.c
@@ -3458,5 +3458,8 @@ enum sctp_disposition sctp_sf_eat_sack_6_2(struct net *net,
 	struct sctp_chunk *chunk = arg;
 	struct sctp_sackhdr *sackh;
-	__u32 ctsn;
+	union sctp_sack_variable *frags;
+	__u32 ctsn, max_offset, last_end = 0;
+	__u16 num_blocks, i, start, end;
+	bool bad_gap_ack_blocks = false;
 
 	if (!sctp_vtag_verify(chunk, asoc))
@@ -3498,4 +3501,24 @@ enum sctp_disposition sctp_sf_eat_sack_6_2(struct net *net,
 	}
 
+	/*
+	 * The outqueue expects Gap Ack Blocks in ascending, non-overlapping
+	 * order.  If the list cannot be used safely, ignore its gap information
+	 * while still processing the cumulative TSN Ack and a_rwnd.
+	 */
+	frags = (union sctp_sack_variable *)(sackh + 1);
+	num_blocks = ntohs(sackh->num_gap_ack_blocks);
+	max_offset = asoc->next_tsn - ctsn - 1;
+	for (i = 0; i < num_blocks; i++) {
+		start = ntohs(frags[i].gab.start);
+		end = ntohs(frags[i].gab.end);
+		if (!start || start > end || end > max_offset ||
+		    (i && start <= last_end))
+			bad_gap_ack_blocks = true;
+		last_end = end;
+	}
+	if (bad_gap_ack_blocks)
+		num_blocks = 0;
+	chunk->sack_gap_ack_blocks = num_blocks;
+
 	/* Return this SACK for further processing.  */
 	sctp_add_cmd_sf(commands, SCTP_CMD_PROCESS_SACK, SCTP_CHUNK(chunk));
pw-bot: cr

