Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812157;
	b=R1a7p2Y945xM3sahTgfs+rmyeo+QnXPz35I+7v4YzokUuSbxaaAWuaReRGzwNCi5Gtbh
	 imV+vA/FAslkC51um0OKumkJaMwpjBbay5bODf+ZaD6OAUKzxJCtvazv7yYn8DXikUxRY
	 qKdLhjtDoO7EsBnKZ7JLXndvqLYG53jaQUJfR8xM6MGIl9T1ORfOZtbgNmkieMosVS8nC
	 5O9uI1+ozXuBwedScQGBXhZoJ0tgbH1PXzKfsVUjZezFraJF+8zGwHZ6efdFhCMDp53S7
	 GmJuog91U9bS3g/o29jj39vXmeVLhEx0LKNFnyd7C99bFbjRTnWK8jVu7swjjSS7PPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/ZnVCIYU5idw/ZslF6cfqdBubfxV9rQyy68PjjN24Tw=;
	b=YAbn+SJgmI0ef7Wh7ebgEDD0cl4mY3b5xuXgXjCJz9Mhdcy7u92PV50/RsBvf3f9E8XE
	 x9gvFIQA4AhHBT3WneRabNhsTjydoZa1raAHNO1kKRNIY8ff8Z5/eyhT0moq1Ib1JbayM
	 73btlomobvTScY2acK1z3cfnpl9F9umo5ZhUGsAugPxTkqvd+TQRkHc3e2od4Yh+r4Jwx
	 b1qFV1VoWmDY94OXE6gTqEl9JGwIna4vGfJGknaVj0DrV7OK6IIDAorZKE49P14BOl9xT
	 hIh7VhR2MVP+Vpm6XFRClAe0hCVkrXoLm50N8VAXkcbtBb02KangCRT7SPfvcKBl6Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=muqgSTAM;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFAA5606A339
	for <linux-sctp@vger.kernel.org>; Mon, 21 Dec 2026 00:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFAA5606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=muqgSTAM
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a3a7cb097so6750498eec.0
        for <linux-sctp@vger.kernel.org>; Sun, 20 Dec 2026 16:15:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797812156; x=1798416956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ZnVCIYU5idw/ZslF6cfqdBubfxV9rQyy68PjjN24Tw=;
        b=muqgSTAMxhr0CkrsuibXvej70TWuPvxbHJloELaRpn31fQ2fYSxcT85NXgQTU0Zq4K
         w6gIcLLI2zT2ACmDOvrAg87KE3cLUCEgmyoCL433M9mHSbO2l5FbUu3khch/NmwX85zD
         k8C6A2NS2GAHKADTT3ZqdmiJD0L0qPicmIR+kJwHsD1ZkLqxF6BP6wR/buij3gqRuexK
         srwLouGbHmtB+Gud+H+aZQACG0Sx/WSNwHhZJkSEIowCVCPl34VzuxlBY8+oWg//1osG
         UheA6Wvj59jEZVcv0x6f6cg062K8yFpRT8UBfrtonacGrALW81iT21nF0ONCe7qLdDh1
         w34w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797812156; x=1798416956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ZnVCIYU5idw/ZslF6cfqdBubfxV9rQyy68PjjN24Tw=;
        b=W+tP/aABdlG83e5CK6vPQR2rT69E5TeMm9PWh18funLTkTVcINFbVxGm++0l7JW4nx
         xvY9h+p65f044BKALhgJ3tV/3Lg4JSr/2CHZXErP/ZVWf35cnoYSpUvovBL7Vzmw+NDJ
         0D0xTa8LiStTYPi4hshqacA4ohUJ46u7l5ImP4ijaGY0Y1VrpJqtMz2M5Y7bwUo8mgfR
         Snt6bbYxY+MVDX2QLdrnh9RTVCG+rewhcYNr6+SR0f65PqzX4C0M5EyRNeznmzaWOdit
         N3eZvlTI0ho9+9hUuMYQqjDKGBIUtAuqMY18Vtx7Aap+3pj2r2YSRJSVOU5/9B800W/y
         bGMw==
X-Gm-Message-State: AB4q+uFnT2vMyF8hB0DL6ELLwiiExGmlZGzi33XSoj6B8MW0le4aDEAD
	FM27u3Y6hAY7t/I6rwJgZxHiEaPdUKYL6AcFx2qIbAVB1hXb03pOUbr+W/4D4z0M
X-Gm-Gg: AZFdTZdqJbSKoyYSFqK8yIMHESWkZKqxgX5snnIZ05Jn3E9gtzv0rmtCa9qCFJ7+V5O
	9x5tjuKq8GT3/pIAs9ngrrVVudsKd23M7bPuG3e5rYVLFJqAjmYZOyI4JdoLKBwO3qCK5dNr/KK
	IgpTKiz3NpyVasFNOJDdtU4oMvZj/SCPN/VOKg60luqtkk/lzS9uir75F8XnrAMbhB/TVJzvibE
	xB4WDu0Vu1DVa1LFpnLLJ/aXbe9od0ycym8zN4a8P/XBj9ej+irjHZbs3w41sLYyt0fJN4K85xv
	I+sj5jvnLvaXlys4oP/bMmxtC8C4cggHf7kS/EZcD+wRTe975HekX0UnsGNgFAHfeU+rEyaiR44
	1/UXpTHGf9iRSjk4/hWIoQ9s+1C8WH4buPvD520xyGjCxM27huLWy12f3nN5oxT1DDcvvSO0vVC
	N+WSI5VAxMwYSYoxajv8pvrNvJRXvbD5z+EKbcV3CL0UJyH4zotGchi4Pfisi1oAAj2u/yA3kw6
	4OjE3Cy3v1ca1nvVFZFKbXml4SGoK/PVWTCyFZ+N7rwAcI5tXU8SS91gPzuE49o+5u9ezVUJE2l
	qgphqvtZxTboCrDkDjLvPlCOry+Ic2ULU1eQqxfCPEDhKpIGtYq4plLw3mT7BI32KXcI6YGS7/s
	VWpZUNQKl6AAZYJQs3s6GxNDe0GSo+cYVzu11vrIlcdeeterYKFN8gE1S7k0tJKjfc+qGpauoa4
	Jwkow=
X-Received: by 2002:a05:7300:6145:b0:386:959c:11ac with SMTP id 5a478bee46e88-38a9cf5b122mr8071803eec.6.1797812155927;
        Sun, 20 Dec 2026 16:15:55 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm19239306c88.7.2026.12.20.16.15.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:15:54 -0800 (PST)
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
Subject: [PATCH net v2 1/9] sctp: send a FORWARD TSN for the unsent rest of an abandoned message
Date: Sun, 20 Dec 2026 16:15:43 -0800
Message-ID: <20261221001551.3139473-2-austin.linux@gmail.com>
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

When a partly sent message expires before its sent fragments are
acknowledged, the SACK that acknowledges them abandons them, as
sctp_check_transmitted() checks for that before the ack.  Their TSNs
are at or below the cumulative TSN, so they don't move the
Advanced.Peer.Ack.Point and no FORWARD TSN is sent.
sctp_outq_flush_data() then frees the rest of the message without TSNs.
The peer waits for the rest forever, holding up the stream, and then
the rest of the association once later messages fill the receive
window.

The same happens when sent fragments are abandoned elsewhere and then
acked: when they are pruned for a message of higher priority, or found
expired on the retransmit queue by __sctp_outq_flush_rtx().  When
sctp_retransmit_mark() abandons them after T3-rtx, a FORWARD TSN goes
out right away, but if it is lost and they arrive, the SACK that acks
them stops it from being sent again.  Either way the unsent rest is
freed without TSNs.

RFC 3758, Section 3.5, A3 says all fragments of a message are abandoned
at the same time.  Do that wherever sent fragments are abandoned.  The
rest of the message already has its SSN or MID, so one TSN above the
cumulative TSN is enough for a FORWARD TSN to skip it: give it to the
first unsent fragment, put that on the abandoned list, and free the
others.  The FORWARD TSN goes out with the next SACK, or right away
after T3-rtx, and again with every SACK until that TSN is acked.  When
the message is pruned, the unsent fragments still count towards the
space pruning frees and in the PRIO statistics, and are still reported
in SCTP_SEND_FAILED events, as when sctp_outq_flush_data() freed them.
And since the fragment now has a TSN, report it as unsent in
SCTP_SEND_FAILED events by whether it was sent rather than by its TSN.

Found by a unit test for the I-DATA support in our userspace SCTP
message bridge application, which hung.  Over loopback, it sends a
512 KiB message with a 400 ms PR-SCTP lifetime to a receiver with a
128 KiB receive buffer that doesn't read for 1.2 s, then a second
message on the same stream.  The receive window holds back the end of
the first message while everything that was sent gets acknowledged, so
when the lifetime runs out the rest is freed unsent.  A packet capture
showed no FORWARD TSN, and the reader blocked forever on the partly
delivered message.  That was on an unmodified distribution 7.1.3
kernel with no packet loss or other fault injection, and a stock
6.12.121 kernel fails the same test every run.

The same happened with the bridge itself between two ARM64 boards: 1 MB
messages at 30 Hz with their real 50 ms lifetime, a 128 KiB receive
buffer, and netem delay 3 ms +/- 3 ms and 1% loss on the sender.  With
the sender on a 6.12.121 vendor kernel, a message stopped partway and
the receiving bridge timed out and reset the association 7 or 8 times a
minute, in 6 of 6 runs; with this patch, in none of 3.

The unsent_tail cases added to sctp_ifwdtsn.sh later in this series
reproduce this on net/main, and further cases do the same with the
message pruned for one of higher priority (unsent_tail_prio), abandoned
by T3-rtx while its first fragments are on their way and the FORWARD
TSN sent then is lost (unsent_tail_t3), and expired on the retransmit
queue (unsent_tail_rtxq).  Without this patch, no FORWARD TSN skips the
message and the next message on the stream is never delivered.  With
it, they pass in 10 of 10 runs.  With any one of the four new calls
taken out, only the cases for its path fail.  The unsent_tail cases
also fail if SCTP_SEND_FAILED events go by the TSN, and the
unsent_tail_prio cases if pruning doesn't count the unsent fragments or
report them in SCTP_SEND_FAILED events.

Fixes: e5f612969c6f ("sctp: abandon the whole msg if one part of a fragmented message is abandoned")
Cc: stable@vger.kernel.org
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 net/sctp/chunk.c    |  3 ++-
 net/sctp/outqueue.c | 62 ++++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 63 insertions(+), 2 deletions(-)

diff --git a/net/sctp/chunk.c b/net/sctp/chunk.c
index 0ed251421cda..c69c4a15393f 100644
--- a/net/sctp/chunk.c
+++ b/net/sctp/chunk.c
@@ -89,7 +89,8 @@ static void sctp_datamsg_destroy(struct sctp_datamsg *msg)
 
 		asoc = chunk->asoc;
 		error = msg->send_error ?: asoc->outqueue.error;
-		sent = chunk->has_tsn ? SCTP_DATA_SENT : SCTP_DATA_UNSENT;
+		/* Abandoned fragments can get a TSN without being sent. */
+		sent = chunk->sent_count ? SCTP_DATA_SENT : SCTP_DATA_UNSENT;
 
 		if (sctp_ulpevent_type_enabled(asoc->subscribe,
 					       SCTP_SEND_FAILED)) {
diff --git a/net/sctp/outqueue.c b/net/sctp/outqueue.c
index 3dafa6e6cab3..2bb803a83c8f 100644
--- a/net/sctp/outqueue.c
+++ b/net/sctp/outqueue.c
@@ -342,6 +342,58 @@ static void sctp_insert_list(struct list_head *head, struct list_head *new)
 		list_add_tail(new, head);
 }
 
+/* RFC 3758 A3: abandon the unsent rest of a message along with what was
+ * sent.  The sent fragments may all be acked by now, and then only a TSN
+ * above the cumulative TSN makes a FORWARD TSN skip the message.  The rest
+ * already has its SSN or MID, so one TSN is enough: give it to the first
+ * unsent fragment and free the others.
+ *
+ * Returns the number of unsent fragments abandoned.  @pruned is for PRIO
+ * pruning, which takes the size of the fragments abandoned off *@pruned.
+ */
+static int sctp_outq_abandon_unsent(struct sctp_outq *q,
+				    struct sctp_datamsg *msg, int *pruned)
+{
+	struct sctp_stream *stream = &q->asoc->stream;
+	struct sctp_chunk *chunk, *tmp;
+	bool skip = false;
+	int n = 0;
+
+	/* Fragments are sent in order: nothing to do if the last one has a
+	 * TSN, or was already freed unsent by another path.
+	 */
+	chunk = list_last_entry(&msg->chunks, struct sctp_chunk, frag_list);
+	if (chunk->has_tsn || list_empty(&chunk->list))
+		return 0;
+
+	if (stream->out_curr == SCTP_SO(stream, sctp_chunk_stream_no(chunk)))
+		stream->out_curr = NULL;
+
+	q->sched->unsched_all(stream);
+	list_for_each_entry_safe(chunk, tmp, &msg->chunks, frag_list) {
+		if (chunk->has_tsn || list_empty(&chunk->list))
+			continue;
+
+		sctp_sched_dequeue_common(q, chunk);
+		n++;
+		sctp_chunk_fail(chunk, 0);
+		if (pruned)
+			*pruned -= chunk->skb->truesize +
+				   sizeof(struct sctp_chunk);
+		if (skip) {
+			sctp_chunk_free(chunk);
+			continue;
+		}
+		sctp_chunk_assign_tsn(chunk);
+		/* Newest TSN, so it goes last. */
+		list_add_tail(&chunk->transmitted_list, &q->abandoned);
+		skip = true;
+	}
+	q->sched->sched_all(stream);
+
+	return n;
+}
+
 static int sctp_prsctp_prune_sent(struct sctp_association *asoc,
 				  struct sctp_sndrcvinfo *sinfo,
 				  struct list_head *queue, int msg_len)
@@ -350,6 +402,7 @@ static int sctp_prsctp_prune_sent(struct sctp_association *asoc,
 
 	list_for_each_entry_safe(chk, temp, queue, transmitted_list) {
 		struct sctp_stream_out *streamout;
+		int unsent;
 
 		if (!chk->msg->abandoned &&
 		    (!SCTP_PR_PRIO_ENABLED(chk->sinfo.sinfo_flags) ||
@@ -360,11 +413,15 @@ static int sctp_prsctp_prune_sent(struct sctp_association *asoc,
 		list_del_init(&chk->transmitted_list);
 		sctp_insert_list(&asoc->outqueue.abandoned,
 				 &chk->transmitted_list);
+		unsent = sctp_outq_abandon_unsent(&asoc->outqueue, chk->msg,
+						  &msg_len);
 
 		streamout = SCTP_SO(&asoc->stream, chk->sinfo.sinfo_stream);
-		asoc->sent_cnt_removable--;
+		asoc->sent_cnt_removable -= 1 + unsent;
 		asoc->abandoned_sent[SCTP_PR_INDEX(PRIO)]++;
 		streamout->ext->abandoned_sent[SCTP_PR_INDEX(PRIO)]++;
+		asoc->abandoned_unsent[SCTP_PR_INDEX(PRIO)] += unsent;
+		streamout->ext->abandoned_unsent[SCTP_PR_INDEX(PRIO)] += unsent;
 
 		if (queue != &asoc->outqueue.retransmit &&
 		    !chk->tsn_gap_acked) {
@@ -466,6 +523,7 @@ void sctp_retransmit_mark(struct sctp_outq *q,
 		if (sctp_chunk_abandoned(chunk)) {
 			list_del_init(lchunk);
 			sctp_insert_list(&q->abandoned, lchunk);
+			sctp_outq_abandon_unsent(q, chunk->msg, NULL);
 
 			/* If this chunk has not been previousely acked,
 			 * stop considering it 'outstanding'.  Our peer
@@ -642,6 +700,7 @@ static int __sctp_outq_flush_rtx(struct sctp_outq *q, struct sctp_packet *pkt,
 			list_del_init(&chunk->transmitted_list);
 			sctp_insert_list(&q->abandoned,
 					 &chunk->transmitted_list);
+			sctp_outq_abandon_unsent(q, chunk->msg, NULL);
 			continue;
 		}
 
@@ -1466,6 +1525,7 @@ static void sctp_check_transmitted(struct sctp_outq *q,
 		if (sctp_chunk_abandoned(tchunk)) {
 			/* Move the chunk to abandoned list. */
 			sctp_insert_list(&q->abandoned, lchunk);
+			sctp_outq_abandon_unsent(q, tchunk->msg, NULL);
 
 			/* If this chunk has not been acked, stop
 			 * considering it as 'outstanding'.
-- 
2.47.3

