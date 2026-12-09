Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843899;
	b=mo7WqJIryJHY5/HvccPA9BbxxaLN7UIFU9qJp1OtoOrWhvbPR/FUVN3MjbTL0Vwakywt
	 quF/O8SW7cuzYbWAlaoRLjZw1JdnYcuhmbKoDJ9JA7rPNMa14p2M2qiLPul/Jun9FWnpF
	 B6jIxBEvymigfIPR0rzgZoHTW4NitOk/i7cvY414r4x1QsVI42/RVbVpqcy0GGKI+CMFl
	 xmg5keG3AU9icQlKoZRfnvB7DYL6NGiw1fLumU7YA2tDIHg4MfwGDOap5DgwAaJktF/Jz
	 HZYIS5Jyu6UoWXMVntLQcfYUWYWvQvNg5DhVPVlUy7XnmDGEwzqOjVQ3lPdkDnM1Fig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BfV7DyeZyermbnUGEPXkjWD+REA8CvvBSlupXH4Lc4o=;
	b=t7AC6tmVZ//qarqAkuHYAqElOWFgOiT8Zp5wuTQcP14AveWIDla6T1BbnDDjGeqt8E21
	 YszuqiWjL+FTWLciLhV4shxF89DAwCvSvEltjlF5M8VHhyl4+aiARJi+b6B0QPt/vREMG
	 CzEsMNQYS642gj5QfEX4oNlCbYA+2YItVojmUZHiXs6ZG+LSWHLFTAY5B1T8iATIqgXzW
	 vqXIWLKKZkW3DiNkPk6ZZJi+E/Z73HRLdr8ENJoI5bvQKWB+bx4jVbddL8NMncZBnhnqX
	 fOHcLwzk4l22N9QEDX0s/RMj0HH1MFe2TosmY3D/U3qfEM4Jxe/Ht8+d/XcE6RBWW4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cellusys.com;
	spf=pass smtp.mailfrom=cellusys.com;
	dkim=pass header.d=cellusys.com header.i=@cellusys.com header.a=rsa-sha256 header.s=google header.b=HiUyvUEZ;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38560606A325
	for <linux-sctp@vger.kernel.org>; Wed,  9 Dec 2026 19:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38560606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cellusys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cellusys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cellusys.com header.i=@cellusys.com header.a=rsa-sha256 header.s=google header.b=HiUyvUEZ
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so6693945e9.1
        for <linux-sctp@vger.kernel.org>; Wed, 09 Dec 2026 11:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cellusys.com; s=google; t=1796843898; x=1797448698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BfV7DyeZyermbnUGEPXkjWD+REA8CvvBSlupXH4Lc4o=;
        b=HiUyvUEZX74ob6gGv7EeY3vNXdbFKLMeDPxaaGI/gh7obHcXy0T6fs4NeBeGzhQ3UC
         ZwvSDuwQO4ZLvfaVYl85Zl/+QqkfeGxTR1eyU9nR3fHQvcl4H0gEstg0NT0h7QzmIkKt
         +UuPQIi+Qgee2pN28AZYLs+2X2lXveu5OMcVJ362UPu1jnkOjK+hrYiBr8IQ4a8j67bH
         ++9cvn7smPGquBU4AlvG1KriB2fjV20A7WbhFMeuVVriMPXTxTqx/ekaQnbzr8ihTbhC
         eWrbSDQzrrritDkGpxm1kZ13abqA2aOw5RziuRr19U9P9lcAn9P2vDIySIstg+mzXVu0
         +hdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843898; x=1797448698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BfV7DyeZyermbnUGEPXkjWD+REA8CvvBSlupXH4Lc4o=;
        b=Zjbp/hk4qrYghYIwRZGxVBZoAfy9TMTrGvpym8g6xcAWODkfVXFbW3aZvsWJswO+pW
         R97PKltsvPDAI7vx/JP0BKfHIevpJN2xQloJY1KVlJxoS/TZ6yA+Z04zXknRjK4umuHI
         pPVft4SSTYqa2BXl9Z7oGvn/aJCePAmM7wMMafpzhsoo1IqqwVvBMbis/icum1p0Mwrm
         HJKLQQpMcjq2VJBH+qot3r5gJOzQFo6UxCYfuAtkdQTS1cAIy8SrM86yO3NZ6ocu48HT
         /3N+aorPfVTfotHnC83WeHhe2zumnepIcBp+ApA28jxYVb5ArOUvQ2WrIv2Ms3ss8uzg
         YLzA==
X-Gm-Message-State: APuU4Z+KQpM4p9RLNP4tTkOKUX6xeLnQ5/h6o8geR+C367Y2vcbDxEKj
	XWhQazcUSZCqOcn3wL9tPsJyn4NJt8MLhB2l5a1uFo1k0MetrZaKeYXQyjF8gzBHlks=
X-Gm-Gg: AZFdTZc6Ggf60/egpFkNnvMY85MeglCH9Yvi6J6pBGoMCmDaRyr/EdUa/4FGFTekAcC
	t2OTyHI5aBQL3989gOL8zGka9Bpa6EQcDmFKx6zVI/kshGybAXkEkI0Vd/PzRj2sPU5ySGssc1A
	VJW785uNsHCfkUwJdRKafBQoEk8QsnrVm69ro9rWdwFxdiC0Fq8AQs6gHFnIJvaQQ3awjotBqtg
	gCYywoLyH/HsEnnMkWrSONvBbMcXBCUhucfJJ4gcfUnPpN5GDFZfUkx8ImaF8Ctpbviymv7lz/X
	TEW+NuH7PQQp5Og+a1Kr0mOq4eWfvoW/5TNO8qEnD+nvyAMZ5/ISsu2LEOjPg16oaE3SHVm1MTL
	x8L5OIc/PsbVKG01LG2v3xqK2keFSN1i10LWNBdo3SIZhl9KGmP776skFWeBxiNFzeUeNKsQX8K
	NRR2Do740V4efrMDzHJ6/qxENT/AE2jXOVCZcApL1lwSgat1jgMPY4KsJVAnx5kDRBpk/bZ/5Bb
	YdjoYiwC9u58BMzHf2yiBZ0IUZBjtKCnXHvH5cbG64H9DWY1xghk33MDrbDc2I63gSZkkqC/9Nr
	c2wgHy9pkk1gb/3hWfLbpDZXh73zCH8HEsB1FzWLST2lre4bEHsYrNj8PN3htKeTDvwh3du2z9J
	j7t49chrQRXr8SoZpYPg=
X-Received: by 2002:a05:600c:c167:b0:4bb:781f:6067 with SMTP id 5b1f17b1804b1-4bc0ecc5588mr66699855e9.1.1796843897694;
        Wed, 09 Dec 2026 11:18:17 -0800 (PST)
Received: from dscRocky-build.localdomain (ip-83-147-170-154.wfd.metro.digiweb.ie. [83.147.170.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc19ff5277sm7679415e9.15.2026.12.09.11.18.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:17 -0800 (PST)
From: Warren Briggs <wbriggs@cellusys.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Warren Briggs <wbriggs@cellusys.com>
Subject: [PATCH net v5 2/2] sctp: drop a pending stream reconf request on peer restart
Date: Wed,  9 Dec 2026 14:17:07 -0500
Message-ID: <20261209191707.3301-3-wbriggs@cellusys.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261209191707.3301-1-wbriggs@cellusys.com>
References: <20261209191707.3301-1-wbriggs@cellusys.com>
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

When the peer restarts, sctp_sf_do_dupcook_a() merges the new
association into the existing one through sctp_sf_do_assoc_update()
and sctp_assoc_update(). If one of our stream reconfiguration
requests is still waiting for its answer at that point,
asoc->strreset_chunk is kept and its reconf timer keeps running, but
the restarted peer has no record of the request. When the timer
fires the request is retransmitted with its old request sequence
number. Unless it was the first request on the association, that is
not the number the restarted peer expects, so the peer answers it
with "Error - Bad Sequence Number" and sctp_process_strreset_resp()
then increments strreset_outseq. With strreset_outseq taken from the
new association by the previous patch, our sequence number is then
one ahead of what the peer expects, so every later stream reset,
association reset or add-streams request on the association fails
the same way.

The same established branch of sctp_assoc_update() is also reached
from sctp_sf_do_dupcook_b() on an established association. There
too the peer's verification tag has changed, so the peer has no
record of the request either.

On a peer restart ASCONF is not affected: sctp_sf_do_dupcook_a()
queues commands that stop the T4 timer and tear down the ASCONF
queue (SCTP_CMD_PURGE_ASCONF_QUEUE), and they run right after the
update.

Drop the pending request in the established branch of
sctp_assoc_update(), where strreset_outseq is taken from the new
association. Undo what sending it did, as the failure path of
sctp_process_strreset_resp() does: shrink outcnt back for an
add-outgoing-streams request, and reopen the outgoing streams for an
outgoing SSN reset or an association reset. Stop the reconf timer,
release the chunk, clear strreset_outstanding, and report each
pending request to the user with the event a failed answer raises:
SCTP_STREAM_RESET_EVENT, SCTP_ASSOC_RESET_EVENT or
SCTP_STREAM_CHANGE_EVENT with the FAILED flag set.

The request may never have been transmitted, for example while
src_out_of_asoc_ok holds back every control chunk other than ASCONF,
and then strreset_chunk->transport is still NULL. Since
commit 2db9bfa3e27b ("sctp: fix NULL deref on untransmitted RECONF
completion"), sctp_chunk_lookup_strreset_param() refuses such a
chunk, as its answer paths need, so split the parameter walk out of
it into __sctp_chunk_lookup_strreset_param() and use that for the
purge.

This relies on the previous patch, which takes strreset_outseq from
the new association in the same branch. Without it the next request
still goes out with the old sequence number.

Fixes: 7f9d68ac944e ("sctp: implement sender-side procedures for SSN Reset Request Parameter")
Signed-off-by: Warren Briggs <wbriggs@cellusys.com>
---
New in v5, see the cover letter.

 include/net/sctp/structs.h |   1 +
 net/sctp/associola.c       |   1 +
 net/sctp/stream.c          | 150 +++++++++++++++++++++++++++++++++++--
 3 files changed, 145 insertions(+), 7 deletions(-)

diff --git a/include/net/sctp/structs.h b/include/net/sctp/structs.h
index b21f23b736fd..ab7cf15a1493 100644
--- a/include/net/sctp/structs.h
+++ b/include/net/sctp/structs.h
@@ -386,6 +386,7 @@ int sctp_stream_init_ext(struct sctp_stream *stream, __u16 sid);
 void sctp_stream_free(struct sctp_stream *stream);
 void sctp_stream_clear(struct sctp_stream *stream);
 void sctp_stream_update(struct sctp_stream *stream, struct sctp_stream *new);
+void sctp_stream_reconf_purge(struct sctp_association *asoc);
 
 /* What is the current SSN number for this stream? */
 #define sctp_ssn_peek(stream, type, sid) \
diff --git a/net/sctp/associola.c b/net/sctp/associola.c
index 9a78fd8ec80c..49a02567c8ab 100644
--- a/net/sctp/associola.c
+++ b/net/sctp/associola.c
@@ -1147,6 +1147,7 @@ int sctp_assoc_update(struct sctp_association *asoc,
 		asoc->adv_peer_ack_point = new->adv_peer_ack_point;
 		asoc->addip_serial = new->addip_serial;
 		asoc->strreset_outseq = new->strreset_outseq;
+		sctp_stream_reconf_purge(asoc);
 
 		/* Reinitialize SSN for both local streams
 		 * and peer's streams.
diff --git a/net/sctp/stream.c b/net/sctp/stream.c
index 30037d0ca160..94ee96adc6f9 100644
--- a/net/sctp/stream.c
+++ b/net/sctp/stream.c
@@ -495,17 +495,13 @@ int sctp_send_add_streams(struct sctp_association *asoc,
 	return retval;
 }
 
-static struct sctp_paramhdr *sctp_chunk_lookup_strreset_param(
-			struct sctp_association *asoc, __be32 resp_seq,
-			__be16 type, bool match_seq)
+static struct sctp_paramhdr *
+__sctp_chunk_lookup_strreset_param(struct sctp_chunk *chunk, __be32 resp_seq,
+				   __be16 type, bool match_seq)
 {
-	struct sctp_chunk *chunk = asoc->strreset_chunk;
 	struct sctp_reconf_chunk *hdr;
 	union sctp_params param;
 
-	if (!chunk || !chunk->transport)
-		return NULL;
-
 	hdr = (struct sctp_reconf_chunk *)chunk->chunk_hdr;
 	sctp_walk_params(param, hdr) {
 		/* sctp_strreset_tsnreq is actually the basic structure
@@ -522,6 +518,146 @@ static struct sctp_paramhdr *sctp_chunk_lookup_strreset_param(
 	return NULL;
 }
 
+static struct sctp_paramhdr *
+sctp_chunk_lookup_strreset_param(struct sctp_association *asoc,
+				 __be32 resp_seq, __be16 type, bool match_seq)
+{
+	struct sctp_chunk *chunk = asoc->strreset_chunk;
+
+	if (!chunk || !chunk->transport)
+		return NULL;
+
+	return __sctp_chunk_lookup_strreset_param(chunk, resp_seq, type,
+						  match_seq);
+}
+
+static void sctp_stream_reconf_event(struct sctp_association *asoc,
+				     struct sctp_ulpevent *ev)
+{
+	if (ev)
+		asoc->stream.si->enqueue_event(&asoc->ulpq, ev);
+}
+
+/* The peer's verification tag has changed, so the peer has no record of
+ * a stream reconfiguration request still waiting for its answer. Drop
+ * the request, undo what sending it did and report it to the user as
+ * failed, as a failed answer would. The request may not have been
+ * transmitted yet, so it is looked up without the transport check.
+ */
+void sctp_stream_reconf_purge(struct sctp_association *asoc)
+{
+	struct sctp_chunk *chunk = asoc->strreset_chunk;
+	struct sctp_stream *stream = &asoc->stream;
+	struct sctp_strreset_addstrm *addstrm;
+	struct sctp_strreset_outreq *outreq;
+	struct sctp_strreset_inreq *inreq;
+	struct sctp_ulpevent *ev;
+	struct sctp_transport *t;
+	__u16 i, nums, flags;
+	__be16 *str_p;
+	__be16 type;
+
+	if (!chunk)
+		return;
+
+	if (SCTP_STRRESET_TEST(asoc, SCTP_PARAM_RESET_OUT_REQUEST)) {
+		type = SCTP_PARAM_RESET_OUT_REQUEST;
+		outreq = (struct sctp_strreset_outreq *)
+			__sctp_chunk_lookup_strreset_param(chunk, 0, type,
+							   false);
+		if (outreq) {
+			flags = SCTP_STREAM_RESET_OUTGOING_SSN |
+				SCTP_STREAM_RESET_FAILED;
+			str_p = outreq->list_of_streams;
+			nums = (ntohs(outreq->param_hdr.length) -
+				sizeof(*outreq)) / sizeof(__u16);
+			ev = sctp_ulpevent_make_stream_reset_event(asoc, flags,
+								   nums, str_p,
+								   GFP_ATOMIC);
+			sctp_stream_reconf_event(asoc, ev);
+		}
+	}
+
+	if (SCTP_STRRESET_TEST(asoc, SCTP_PARAM_RESET_IN_REQUEST)) {
+		type = SCTP_PARAM_RESET_IN_REQUEST;
+		inreq = (struct sctp_strreset_inreq *)
+			__sctp_chunk_lookup_strreset_param(chunk, 0, type,
+							   false);
+		if (inreq) {
+			flags = SCTP_STREAM_RESET_INCOMING_SSN |
+				SCTP_STREAM_RESET_FAILED;
+			str_p = inreq->list_of_streams;
+			nums = (ntohs(inreq->param_hdr.length) -
+				sizeof(*inreq)) / sizeof(__u16);
+			ev = sctp_ulpevent_make_stream_reset_event(asoc, flags,
+								   nums, str_p,
+								   GFP_ATOMIC);
+			sctp_stream_reconf_event(asoc, ev);
+		}
+	}
+
+	if (SCTP_STRRESET_TEST(asoc, SCTP_PARAM_RESET_TSN_REQUEST)) {
+		flags = SCTP_ASSOC_RESET_FAILED;
+		ev = sctp_ulpevent_make_assoc_reset_event(asoc, flags, 0, 0,
+							  GFP_ATOMIC);
+		sctp_stream_reconf_event(asoc, ev);
+	}
+
+	if (SCTP_STRRESET_TEST(asoc, SCTP_PARAM_RESET_ADD_OUT_STREAMS)) {
+		type = SCTP_PARAM_RESET_ADD_OUT_STREAMS;
+		addstrm = (struct sctp_strreset_addstrm *)
+			__sctp_chunk_lookup_strreset_param(chunk, 0, type,
+							   false);
+		if (addstrm) {
+			const struct sctp_sched_ops *sched;
+			__u16 number;
+
+			nums = ntohs(addstrm->number_of_streams);
+			number = stream->outcnt - nums;
+
+			sched = sctp_sched_ops_from_stream(stream);
+			sched->unsched_all(stream);
+			sctp_stream_outq_migrate(stream, NULL, number);
+			sched->sched_all(stream);
+			stream->outcnt = number;
+
+			flags = SCTP_STREAM_CHANGE_FAILED;
+			ev = sctp_ulpevent_make_stream_change_event(asoc, flags,
+								    0, nums,
+								    GFP_ATOMIC);
+			sctp_stream_reconf_event(asoc, ev);
+		}
+	}
+
+	if (SCTP_STRRESET_TEST(asoc, SCTP_PARAM_RESET_ADD_IN_STREAMS)) {
+		type = SCTP_PARAM_RESET_ADD_IN_STREAMS;
+		addstrm = (struct sctp_strreset_addstrm *)
+			__sctp_chunk_lookup_strreset_param(chunk, 0, type,
+							   false);
+		if (addstrm) {
+			flags = SCTP_STREAM_CHANGE_FAILED;
+			nums = ntohs(addstrm->number_of_streams);
+			ev = sctp_ulpevent_make_stream_change_event(asoc, flags,
+								    nums, 0,
+								    GFP_ATOMIC);
+			sctp_stream_reconf_event(asoc, ev);
+		}
+	}
+
+	if (SCTP_STRRESET_TEST(asoc, SCTP_PARAM_RESET_OUT_REQUEST) ||
+	    SCTP_STRRESET_TEST(asoc, SCTP_PARAM_RESET_TSN_REQUEST))
+		for (i = 0; i < stream->outcnt; i++)
+			SCTP_SO(stream, i)->state = SCTP_STREAM_OPEN;
+
+	t = chunk->transport;
+	if (t && timer_delete(&t->reconf_timer))
+		sctp_transport_put(t);
+
+	sctp_chunk_put(asoc->strreset_chunk);
+	asoc->strreset_chunk = NULL;
+	asoc->strreset_outstanding = 0;
+}
+
 static void sctp_update_strreset_result(struct sctp_association *asoc,
 					__u32 result)
 {
-- 
2.43.7

