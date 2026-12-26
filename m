Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326886;
	b=gjcxr4Qx3PN52jgQL8/WWpOWwlcrqatGeObU5mu+sUCgTkSS4N5m4XTD1bWF7D3b4aOc
	 nlqFh8DWfkK8zJh4+8YUMAkzriqs3wN6HWsCkecpZ6MhlntCdnxpNMprKk7bnJRvPMwf2
	 ig2DAV6X55dPdb6+YCm+HZCeHuK9YC2ex+CzwsrgDPF5kcv05Bnm4O6XBASU3EQ7m8mcp
	 qLwrjpbFm56gCB9yLxTRoOfjbbr74aEIlAzY1PqiKrqSYrIUxSqWaNxbDiYep2nOGDa6q
	 5uKA0E8BDlrpS05zX5DrxWk2SjvwO2f7DTR91E2HdS2KhfZIqVAUq3i8PHVh5ocmpuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zBpW+hw1tw5S7I9MVPyE5slmT0Ugl/aF8bnsE0EsS/w=;
	b=uvgpouF253f4TL3i8digx1XEfQQjuC8g4FoZTSYVTSTObzX2l7yzTa9Yga565GwevAFu
	 g+AHedi7Ob2rt5Wio5IUipTo8CLDPjhHZ1lvgA/doTokk0v0g6do6P0N/6BdC8EqqTCFY
	 xOnjKo4JgUOBmod12lDmidR5e40CWNqIz/brMTW7wOFP3XsDGRfjCKjdRzgWquz4Ru3pK
	 tavGdUVL5E60oQ4AKDRTVQtpff+CdasRiLpBhjsBGTSqhwbAsD26tWfKtwi17eBiCc3se
	 fkgnVwNFsDihpr9tLri1P43x2e5W2lYjSvrlx7mrPpj+Bsdpc8Bv/vAMj3GxWcZuyEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DGiytRft;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9EA2606A6A7
	for <linux-sctp@vger.kernel.org>; Sat, 26 Dec 2026 23:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9EA2606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DGiytRft
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38af265f23cso9235206eec.1
        for <linux-sctp@vger.kernel.org>; Sat, 26 Dec 2026 15:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326885; x=1798931685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zBpW+hw1tw5S7I9MVPyE5slmT0Ugl/aF8bnsE0EsS/w=;
        b=DGiytRftFpIeBusZrT5H/HYdGejjTntBx83R7B5icS5B94eeO57HOQ08DD34U+jgoY
         ATiNpxs1NoUaCg32De6v8RWTAlix/zdIpEXJ8XLia/g7zMEBSzDg0DRZ+Nb9iqtIkuqr
         /LkYSFP0N5ALwruT5u+zZbF/LOHXjRRM2SSCnL6xfmwGP8iEfXP62UO1IRqpeZxkuAiF
         nBzKkMq7AWH+09rhfo48vW+XJqlaRNAMtAX5KU80TgwHIRyvtNx8GoGUqrZwoOy3gSAl
         PNdbVhGNW4NQaF84nLxcI+tIdZQ5jt7r8vqE5m3wBstyGuud756G4KmbKOgHfY5lvhPj
         j/CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326885; x=1798931685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zBpW+hw1tw5S7I9MVPyE5slmT0Ugl/aF8bnsE0EsS/w=;
        b=wXHFH/XgAGtDvgnnMhLCTMrBgnUih8EV20WYcPBlcLimEthy4w188knEcqMuWRFKfe
         A+4YfPGBCN3UOs7/dBzpdiO/Fq4C30WhTe1P6oYaZyrA+4fP4LVK9czcJTqiiem/gIwf
         nXw26wRB2UAoPaBpkPZYG180p9b8iQl5dH7Yp4wsCjJiZ/xgsV3+RnPRO6m2hAewtoN2
         jZlrs5dVJ9nmTwUpTEfWAoYNrYYFC5oNyHP9TeU2I6Ekq9ADhYO2+nMI+wJm6Di47Wvu
         rOUsIUxBeAwoXMhAjeNpZAWCePDzOicyLDMk/s8M56LBT38O4d9homUCkk844DVD7e4e
         VqvA==
X-Gm-Message-State: AB4q+uHjZjAz60VphUGjzDBV0gTaqJCq/JDr7q/fnN8yQKzsV7HHcCWm
	6AAjyfRdU5wrBJGRD4733qlU1PBiJkGg8tYXeQZY1y8/KJR3OaKSTqob
X-Gm-Gg: AZFdTZfzoAGBEvGNmnOaWaSL9kbCueYYq9zAA+4f9YG0hpRjLCe2chukqhe3QnD/ZPR
	kP4w3mvJQlcZZU8L+SRd3i+OAZxK0xAd+qIBAVOBf71kjaMCTOGL2uVaAXeqK1hrw8RwD9/lPZZ
	OAVXAW3F8SQ0yECJD6CR56+1m9NPxMGK6W7Gu+s+dsvDLy4YVyyHk+TwF/LYkD6nuFkvopmyUQY
	P8Z9rkqhiWUHx+vu4JfoVOrWuG2DJ1YirmdQo+0v+mKf03CyTeZnQiFLzN+XpEGNiHBPtotQety
	XHpi1kbVzq4mwhzOsBiRPz2tSua1GCUbrj1hoPEcVcutYvpx8Fq43JytaYDwUsffrBBdgGk35Kl
	dxJWJjuYLPup2rwLgIG0pOSQrDLsicG84xVYZYygkCT3wKjPLp3KOQpo1UN13ZnsWNL9RPrsoCY
	lCfLgbgSqta7RVwu55spjB+aug7JrApnqaxh4lgYP5dWsrpaNyDx18yA/Edz/tbb/Kf6SzTXknJ
	aRkSDdFB3WddL/xPzgbc/VY8fISBpi4OMUB/LBdrRTxGUNx+Be0zWpMHX33Vt2qKFMvG855ZN+8
	5Cl/SVfOtmM3Thk3vy+vHKFIsQwNygkULlBxytTl37ycygk3VxLgaofy/r6IrG6QGcbWPqMB91D
	qESSmxLYwWmuHWCFEkSmYsp1Q1brDGRJDK9CwigtCRy2MVVp/cyvPtKAadHmOE02dOVwwmVvpDU
	vdKw==
X-Received: by 2002:a05:7300:2d06:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-38b277ec329mr22344280eec.22.1798326883886;
        Sat, 26 Dec 2026 15:14:43 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm10252859eec.19.2026.12.26.15.14.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:14:43 -0800 (PST)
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
Subject: [PATCH net v3 03/10] sctp: drop late fragments of skipped messages
Date: Sat, 26 Dec 2026 15:14:30 -0800
Message-ID: <20261226231437.304988-4-austin.linux@gmail.com>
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

A fragment of a message the peer skipped can arrive after the FORWARD TSN
if the network reorders them.  Its TSN is above the new cumulative TSN, so
it isn't a duplicate.

For an ordered message, its stream sequence is now below the next expected
one, and the association is aborted with a protocol violation.  For an
unordered I-DATA message, nothing checks at all.  The fragment sits in the
reassembly queue holding receive window, or if it is the first one, starts
a partial delivery which the next message on that stream gets merged into.

Remember the highest message a FORWARD TSN skipped on each stream, and
report the TSN but drop fragments of it.  A sender transmits the
messages of a stream in order, so only the last one can have fragments
above the cumulative TSN.  Anything else below the next expected
sequence is still a protocol violation.  An unordered message has no
next expected sequence to compare with, so forget its skip once the
stream is 2^30 messages past it, long before its MID can be used again.
This adds 8 bytes to struct sctp_stream_in, of which there is one per
inbound stream.

Fragments of the skipped message can also arrive before the FORWARD
TSN, above its new cumulative TSN.  For I-DATA, sctp_intl_skip() already
frees them.  For DATA, nothing does once the late fragments move the
cumulative TSN past them: they hold receive window, and as the head of
the reassembly queue they keep the next message from starting a partial
delivery.  So free them too, once all of a FORWARD TSN's entries
are processed: every ordered fragment in the reassembly queue below
the next expected SSN of its stream.  The queue is sorted by TSN, so
this walks all of it, and does so once rather than for each entry.

An unordered DATA message isn't covered: a FORWARD TSN has no entry for
it, so the receiver can't tell which message was skipped, and its late
fragments are queued as before.

Tim Budding reported both cases while fixing I-FORWARD-TSN: the ordered
abort, and, answering an AI review, that a late unordered fragment holds
receive window.  Xin Long asked for the drop to be a follow-up.  Our own
review found that such a fragment can also start a partial delivery
which the next message joins.

We then hit the ordered case with our userspace SCTP message bridge
application between two ARM64 boards: 1 MB ordered messages at 30 Hz
with 10 or 50 ms PR-SCTP lifetimes, and netem delay 3 ms +/- 3 ms and 1%
loss on the sender.  The receiver, on a 6.12.121 vendor kernel whose
SCTP code carries one other change of ours, to reassembly, aborted the
association with a protocol violation a few seconds into all 12
one-minute runs with I-DATA, and 2 of 5 with DATA.  Each ABORT named a
fragment of a message the FORWARD TSN before it had skipped.  With this
patch added, none of 4 I-DATA runs did.

sctp_inject.sh, added later in this series, reproduces this without
hardware.  A scripted peer sends a FORWARD TSN, then a late fragment of
the message it skipped.  Without this patch, its late_ordered_data,
late_ordered_idata and late_unordered_idata cases fail on net/main: the
receiver either aborts the association or adds the late fragment to the
next message.  The same sequences also fail on an unmodified
distribution 7.1.3 kernel.  With this patch, all three cases pass.  Its
early_ordered_data case, with fragments before and after the FORWARD
TSN, fails on net/main and without the reassembly queue flush.  Its
unordered_skip_expires and unordered_skip_remembered cases check that
the skip is forgotten at 2^30 messages, and not before, and
unordered_skip_highest that a FORWARD TSN naming an older unordered
message doesn't replace the skip of a newer one.  The reset_skip cases
added to sctp_ifwdtsn.sh check that resetting the streams or the
association forgets the skips.

Reported-by: Tim Budding <tim.budding@gmail.com>
Closes: https://lore.kernel.org/all/20261026052706.187296-1-tim.budding@gmail.com/
Fixes: f1751c57f7bb ("sctp: Catch bogus stream sequence numbers")
Fixes: 9d4ceaf154a9 ("sctp: implement validate_data for sctp_stream_interleave")
Cc: stable@vger.kernel.org
Tested-by: Minghui Zhang <zhangminghui01@kylinos.cn>
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 include/net/sctp/stream_interleave.h |  1 +
 include/net/sctp/structs.h           |  5 ++
 include/net/sctp/ulpqueue.h          |  3 +-
 net/sctp/sm_statefuns.c              |  6 +++
 net/sctp/stream.c                    | 17 +++++--
 net/sctp/stream_interleave.c         | 70 +++++++++++++++++++++++++++-
 net/sctp/ulpqueue.c                  | 36 ++++++++++++--
 7 files changed, 128 insertions(+), 10 deletions(-)

diff --git a/include/net/sctp/stream_interleave.h b/include/net/sctp/stream_interleave.h
index 5263585552e1..264c47b5655c 100644
--- a/include/net/sctp/stream_interleave.h
+++ b/include/net/sctp/stream_interleave.h
@@ -25,6 +25,7 @@ struct sctp_stream_interleave {
 					    int len, __u8 flags, gfp_t gfp);
 	void	(*assign_number)(struct sctp_chunk *chunk);
 	bool	(*validate_data)(struct sctp_chunk *chunk);
+	bool	(*skipped_data)(struct sctp_chunk *chunk);
 	int	(*ulpevent_data)(struct sctp_ulpq *ulpq,
 				 struct sctp_chunk *chunk, gfp_t gfp);
 	int	(*enqueue_event)(struct sctp_ulpq *ulpq,
diff --git a/include/net/sctp/structs.h b/include/net/sctp/structs.h
index ba966eeee97b..ba856fe84c03 100644
--- a/include/net/sctp/structs.h
+++ b/include/net/sctp/structs.h
@@ -1428,6 +1428,11 @@ struct sctp_stream_in {
 	__u32 fsn_uo;
 	char pd_mode;
 	char pd_mode_uo;
+	/* The highest messages a FORWARD TSN skipped, if skip_valid says so. */
+	char skip_valid;
+	char skip_valid_uo;
+	__u32 skip_mid;
+	__u32 skip_mid_uo;
 };
 
 struct sctp_stream {
diff --git a/include/net/sctp/ulpqueue.h b/include/net/sctp/ulpqueue.h
index 60f6641290c3..d0ea6e4a713d 100644
--- a/include/net/sctp/ulpqueue.h
+++ b/include/net/sctp/ulpqueue.h
@@ -58,7 +58,8 @@ void sctp_ulpq_abort_pd(struct sctp_ulpq *, gfp_t);
 int sctp_clear_pd(struct sock *sk, struct sctp_association *asoc);
 
 /* Skip over an SSN. */
-void sctp_ulpq_skip(struct sctp_ulpq *ulpq, __u16 sid, __u16 ssn);
+bool sctp_ulpq_skip(struct sctp_ulpq *ulpq, __u16 sid, __u16 ssn);
+void sctp_ulpq_reasm_flush_skipped(struct sctp_ulpq *ulpq);
 
 void sctp_ulpq_reasm_flushtsn(struct sctp_ulpq *, __u32);
 
diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
index a8ec7f975320..924f6633c3b1 100644
--- a/net/sctp/sm_statefuns.c
+++ b/net/sctp/sm_statefuns.c
@@ -6737,6 +6737,12 @@ static int sctp_eat_data(const struct sctp_association *asoc,
 		return SCTP_IERROR_BAD_STREAM;
 	}
 
+	/* A late fragment of a message the peer skipped: ack it, drop it. */
+	if (asoc->stream.si->skipped_data(chunk)) {
+		sctp_add_cmd_sf(commands, SCTP_CMD_REPORT_TSN, SCTP_U32(tsn));
+		return SCTP_IERROR_BAD_STREAM;
+	}
+
 	/* Check to see if the SSN is possible for this TSN.
 	 * The biggest gap we can record is 4K wide.  Since SSNs wrap
 	 * at an unsigned short, there is no way that an SSN can
diff --git a/net/sctp/stream.c b/net/sctp/stream.c
index 1c71ab4cacfd..f4369621eab6 100644
--- a/net/sctp/stream.c
+++ b/net/sctp/stream.c
@@ -207,6 +207,13 @@ void sctp_stream_free(struct sctp_stream *stream)
 	genradix_free(&stream->in);
 }
 
+static void sctp_stream_in_reset(struct sctp_stream_in *sin)
+{
+	sin->mid = 0;
+	sin->skip_valid = 0;
+	sin->skip_valid_uo = 0;
+}
+
 void sctp_stream_clear(struct sctp_stream *stream)
 {
 	int i;
@@ -217,7 +224,7 @@ void sctp_stream_clear(struct sctp_stream *stream)
 	}
 
 	for (i = 0; i < stream->incnt; i++)
-		SCTP_SI(stream, i)->mid = 0;
+		sctp_stream_in_reset(SCTP_SI(stream, i));
 }
 
 void sctp_stream_update(struct sctp_stream *stream, struct sctp_stream *new)
@@ -609,10 +616,10 @@ struct sctp_chunk *sctp_process_strreset_outreq(
 
 	if (nums)
 		for (i = 0; i < nums; i++)
-			SCTP_SI(stream, ntohs(str_p[i]))->mid = 0;
+			sctp_stream_in_reset(SCTP_SI(stream, ntohs(str_p[i])));
 	else
 		for (i = 0; i < stream->incnt; i++)
-			SCTP_SI(stream, i)->mid = 0;
+			sctp_stream_in_reset(SCTP_SI(stream, i));
 
 	result = SCTP_STRRESET_PERFORMED;
 
@@ -789,7 +796,7 @@ struct sctp_chunk *sctp_process_strreset_tsnreq(
 		SCTP_SO(stream, i)->mid_uo = 0;
 	}
 	for (i = 0; i < stream->incnt; i++)
-		SCTP_SI(stream, i)->mid = 0;
+		sctp_stream_in_reset(SCTP_SI(stream, i));
 
 	result = SCTP_STRRESET_PERFORMED;
 
@@ -1058,7 +1065,7 @@ struct sctp_chunk *sctp_process_strreset_resp(
 				SCTP_SO(stream, i)->mid_uo = 0;
 			}
 			for (i = 0; i < stream->incnt; i++)
-				SCTP_SI(stream, i)->mid = 0;
+				sctp_stream_in_reset(SCTP_SI(stream, i));
 		}
 
 		for (i = 0; i < stream->outcnt; i++)
diff --git a/net/sctp/stream_interleave.c b/net/sctp/stream_interleave.c
index 1113b3455369..762a8bdeecac 100644
--- a/net/sctp/stream_interleave.c
+++ b/net/sctp/stream_interleave.c
@@ -102,6 +102,29 @@ static bool sctp_validate_data(struct sctp_chunk *chunk)
 	return !SSN_lt(ssn, sctp_ssn_peek(stream, in, sid));
 }
 
+/* Is this a fragment of a message a FORWARD TSN skipped, reordered behind
+ * it?  Only the last skipped message per stream can still have fragments
+ * above the cumulative TSN, as messages on a stream are sent in order.
+ */
+static bool sctp_skipped_data(struct sctp_chunk *chunk)
+{
+	struct sctp_stream *stream = &chunk->asoc->stream;
+	struct sctp_stream_in *sin;
+	__u16 sid, ssn;
+
+	if (chunk->chunk_hdr->type != SCTP_CID_DATA ||
+	    chunk->chunk_hdr->flags & SCTP_DATA_UNORDERED)
+		return false;
+
+	sid = sctp_chunk_stream_no(chunk);
+	ssn = ntohs(chunk->subh.data_hdr->ssn);
+	sin = sctp_stream_in(stream, sid);
+
+	/* SSNs wrap, so also make sure we're past it. */
+	return sin->skip_valid && (__u16)sin->skip_mid == ssn &&
+	       SSN_lt(ssn, sctp_ssn_peek(stream, in, sid));
+}
+
 static bool sctp_validate_idata(struct sctp_chunk *chunk)
 {
 	struct sctp_stream *stream;
@@ -121,6 +144,38 @@ static bool sctp_validate_idata(struct sctp_chunk *chunk)
 	return !MID_lt(mid, sctp_mid_peek(stream, in, sid));
 }
 
+/* See sctp_skipped_data(). */
+static bool sctp_skipped_idata(struct sctp_chunk *chunk)
+{
+	struct sctp_stream *stream = &chunk->asoc->stream;
+	struct sctp_stream_in *sin;
+	__u32 mid;
+	__u16 sid;
+
+	if (chunk->chunk_hdr->type != SCTP_CID_I_DATA)
+		return false;
+
+	sid = sctp_chunk_stream_no(chunk);
+	mid = ntohl(chunk->subh.idata_hdr->mid);
+	sin = sctp_stream_in(stream, sid);
+
+	if (chunk->chunk_hdr->flags & SCTP_DATA_UNORDERED) {
+		if (!sin->skip_valid_uo)
+			return false;
+		/* Forget the skip once the stream is 2^30 to 2^31 messages
+		 * past it, long before its MID can come round again.
+		 */
+		if (mid - sin->skip_mid_uo - (1U << 30) < (1U << 30)) {
+			sin->skip_valid_uo = 0;
+			return false;
+		}
+		return sin->skip_mid_uo == mid;
+	}
+
+	return sin->skip_valid && sin->skip_mid == mid &&
+	       MID_lt(mid, sctp_mid_peek(stream, in, sid));
+}
+
 static void sctp_intl_store_reasm(struct sctp_ulpq *ulpq,
 				  struct sctp_ulpevent *event)
 {
@@ -1230,10 +1285,15 @@ static void sctp_report_iftsn(struct sctp_ulpq *ulpq, __u32 ftsn)
 static void sctp_handle_fwdtsn(struct sctp_ulpq *ulpq, struct sctp_chunk *chunk)
 {
 	struct sctp_fwdtsn_skip *skip;
+	bool skipped = false;
 
 	/* Walk through all the skipped SSNs */
 	sctp_walk_fwdtsn(skip, chunk)
-		sctp_ulpq_skip(ulpq, ntohs(skip->stream), ntohs(skip->ssn));
+		skipped |= sctp_ulpq_skip(ulpq, ntohs(skip->stream),
+					  ntohs(skip->ssn));
+
+	if (skipped)
+		sctp_ulpq_reasm_flush_skipped(ulpq);
 }
 
 static void sctp_intl_skip(struct sctp_ulpq *ulpq, __u16 sid, __u32 mid,
@@ -1243,6 +1303,10 @@ static void sctp_intl_skip(struct sctp_ulpq *ulpq, __u16 sid, __u32 mid,
 	struct sctp_stream *stream  = &ulpq->asoc->stream;
 
 	if (flags & SCTP_FTSN_U_BIT) {
+		if (!sin->skip_valid_uo || MID_lt(sin->skip_mid_uo, mid)) {
+			sin->skip_mid_uo = mid;
+			sin->skip_valid_uo = 1;
+		}
 		if (sin->pd_mode_uo && !MID_lt(mid, sin->mid_uo)) {
 			sin->pd_mode_uo = 0;
 			sctp_intl_stream_abort_pd(ulpq, sid, sin->mid_uo, 0x1,
@@ -1262,6 +1326,8 @@ static void sctp_intl_skip(struct sctp_ulpq *ulpq, __u16 sid, __u32 mid,
 
 	sctp_intl_reasm_flush_mid(&ulpq->reasm, sid, mid);
 	sctp_mid_skip(stream, in, sid, mid);
+	sin->skip_mid = mid;
+	sin->skip_valid = 1;
 
 	sctp_intl_reap_ordered(ulpq, sid);
 }
@@ -1292,6 +1358,7 @@ static struct sctp_stream_interleave sctp_stream_interleave_0 = {
 	.make_datafrag		= sctp_make_datafrag_empty,
 	.assign_number		= sctp_chunk_assign_ssn,
 	.validate_data		= sctp_validate_data,
+	.skipped_data		= sctp_skipped_data,
 	.ulpevent_data		= sctp_ulpq_tail_data,
 	.enqueue_event		= do_ulpq_tail_event,
 	.renege_events		= sctp_ulpq_renege,
@@ -1321,6 +1388,7 @@ static struct sctp_stream_interleave sctp_stream_interleave_1 = {
 	.make_datafrag		= sctp_make_idatafrag_empty,
 	.assign_number		= sctp_chunk_assign_mid,
 	.validate_data		= sctp_validate_idata,
+	.skipped_data		= sctp_skipped_idata,
 	.ulpevent_data		= sctp_ulpevent_idata,
 	.enqueue_event		= do_sctp_enqueue_event,
 	.renege_events		= sctp_renege_events,
diff --git a/net/sctp/ulpqueue.c b/net/sctp/ulpqueue.c
index 93823eebd727..04c2c56fcd98 100644
--- a/net/sctp/ulpqueue.c
+++ b/net/sctp/ulpqueue.c
@@ -932,10 +932,37 @@ static void sctp_ulpq_reap_ordered(struct sctp_ulpq *ulpq, __u16 sid)
 	}
 }
 
+/* Free the fragments of skipped ordered messages that arrived before the
+ * FORWARD TSN, above its cumulative TSN: those below the next expected SSN
+ * of their stream.  They can't be reassembled, and once their late
+ * fragments move the cumulative TSN past them, nothing else frees them.
+ * The queue is sorted by TSN, so this walks all of it: call it once per
+ * FORWARD TSN, after sctp_ulpq_skip() for each of its entries, and only
+ * if one of them skipped something.
+ */
+void sctp_ulpq_reasm_flush_skipped(struct sctp_ulpq *ulpq)
+{
+	struct sctp_stream *stream = &ulpq->asoc->stream;
+	struct sk_buff *pos, *tmp;
+
+	skb_queue_walk_safe(&ulpq->reasm, pos, tmp) {
+		struct sctp_ulpevent *event = sctp_skb2event(pos);
+
+		if (event->msg_flags & SCTP_DATA_UNORDERED ||
+		    !SSN_lt(event->ssn,
+			    sctp_ssn_peek(stream, in, event->stream)))
+			continue;
+
+		__skb_unlink(pos, &ulpq->reasm);
+		sctp_ulpevent_free(event);
+	}
+}
+
 /* Skip over an SSN. This is used during the processing of
- * Forwared TSN chunk to skip over the abandoned ordered data
+ * Forward TSN chunk to skip over the abandoned ordered data.
+ * Returns whether the stream moved past it.
  */
-void sctp_ulpq_skip(struct sctp_ulpq *ulpq, __u16 sid, __u16 ssn)
+bool sctp_ulpq_skip(struct sctp_ulpq *ulpq, __u16 sid, __u16 ssn)
 {
 	struct sctp_stream *stream;
 
@@ -944,15 +971,18 @@ void sctp_ulpq_skip(struct sctp_ulpq *ulpq, __u16 sid, __u16 ssn)
 
 	/* Is this an old SSN?  If so ignore. */
 	if (SSN_lt(ssn, sctp_ssn_peek(stream, in, sid)))
-		return;
+		return false;
 
 	/* Mark that we are no longer expecting this SSN or lower. */
 	sctp_ssn_skip(stream, in, sid, ssn);
+	sctp_stream_in(stream, sid)->skip_mid = ssn;
+	sctp_stream_in(stream, sid)->skip_valid = 1;
 
 	/* Go find any other chunks that were waiting for
 	 * ordering and deliver them if needed.
 	 */
 	sctp_ulpq_reap_ordered(ulpq, sid);
+	return true;
 }
 
 __u16 sctp_ulpq_renege_list(struct sctp_ulpq *ulpq, struct sk_buff_head *list,
-- 
2.47.3

