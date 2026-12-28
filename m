Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798495978;
	b=JCDkCTY+e9Wa9I9FCiZLtLJrtFvb8FD7/1lN3vTvzrZiIOKSgxxDX6bUvJ3m28ZXmKR7
	 dzyM8JrO6wtd/Y3Q71MKleBkulDZ0JQR+QRGzEZA+ZePNYs6UZs7KE1mHt1kkEXD67fmM
	 6/5/kHTVyGjVH57I+ZPQ7wKVFKaAQt/TwMizNL10FEKLLSiAqfFzjRu0KafPfbAWgLd3E
	 1WHmunKkFu+6Rned9PMWUERyOkIb8XE6WbLo37PxMrhk8bl6ZCE/XnfjkCMVIEYUDeGcR
	 CVjSQTTLHs1YXZ5dg72H9UJODg23RIy0Nc5XYkjjjXepeqL7RFvaFbKMOHLZ8vVtjMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495978;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=olF3YBDoa9DVia81O5IMZbMooWEOwrPRrNrifj+2Y54=;
	b=xaOnE7kKIeuUtEnklTiYb+Uk7Cy/5ecy6jP5kPJ2rBKOJL06DN1eWsFh9VGZ49ilcU8y
	 iXel+AE+ei+9DaRi/ODLKVUAu+PueYZLOPgCq5HjOSpkRUMOqU6wO8YDeeKXMKJMjAjgj
	 fh7VhUDgETKxEb4i8GM66dqvf0a+DuJsGmJwVe/toC4FdEMIS7jx5T90Jj5V0keErL6HJ
	 SH1IumKlF6fbWD3OVKWbGxUNJUQ6Gs52EA6AFe8gN22XPNvgFuTU8X9NYlLeYHJw5bzrR
	 kcI2CIiaxrUGw8LG3YhbbPEixlg6Ter97pspe8XJMOc5UnbZWhrFynPNiCmJ+JtFjCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=c1+o4Qdo;
	arc=none smtp.remote-ip=136.175.108.221
Received: from mail-108-mta221.mxroute.com (mail-108-mta221.mxroute.com [136.175.108.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83AF606A684
	for <linux-sctp@vger.kernel.org>; Mon, 28 Dec 2026 22:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C83AF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=c1+o4Qdo
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta221.mxroute.com (ZoneMTA) with ESMTPSA id 1a2beb697fb000b42b.00a
 for <linux-sctp@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 28 Dec 2026 22:12:47 +0000
X-Zone-Loop: b1ca17194f005011a94b0ae245a88525b09d6e37f5d3
Received: by filter007.mxroute.com (Postfix) id 4jyrDn3xmXzWZgt;
	Mon, 28 Dec 2026 22:12:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=olF3YBDoa9DVia81O5IMZbMooWEOwrPRrNrifj+2Y54=; b=c1+o4Q
	domVHoxuajt5bCRuOC8Q3hOPGxJQhogope0dBorXaBX8zTbnJjieM8q4+7XctNaveF93HcUVFpR2O
	+vw7o3YGGgCQTtzZI8IT7f5izdTm5+kxVm3Me/DdpzxoMXbjdvHFr2SXhxJRX7I47iQHZax5HTzW3
	x3nN6/LSuachrAAVxKvRjEDg/hgMCJwIstg1Q6yS5DpvMnniiES4wtjGX9K/wtrfKs5RY6ezTiN6i
	Kvb8mieL6NacKj+z0HgT19hYXg8mrqq2Cn6KHGb9kEDi2qAIp54uN5M+GGe8xVASTPOsUqxld9mHZ
	yCLwgwuULA4tZbdxslSWN6qbsbkA==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xiIxJ-00000004zSM-3eLA;
	Mon, 28 Dec 2026 23:12:37 +0100
From: Valentin D'Emmanuele <valentin@devling.xyz>
To: netdev@vger.kernel.org
Cc: linux-sctp@vger.kernel.org,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Austin Schuh <austin.linux@gmail.com>,
	Valentin D'Emmanuele <valentin@devling.xyz>
Subject: [PATCH net 1/3] sctp: copy a fragment for reassembly before acknowledging it
Date: Mon, 28 Dec 2026 23:12:02 +0100
Message-ID: <20261228221204.3204097-2-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228221204.3204097-1-valentin@devling.xyz>
References: <20261228221204.3204097-1-valentin@devling.xyz>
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
X-Authenticated-Id: valentin@devling.xyz

sctp_make_reassembled_event() copies the first fragment of a message
after its TSN was marked as received. If there is no memory for the copy,
the message and the later ones of the stream can be lost, although
acknowledged. Partial delivery copies its next fragment in the same way.

Make the copy in sctp_ulpevent_make_rcvmsg(), before the TSN is marked:
if it fails, the peer sends the fragment again. Only the fragment that
the others are linked to needs it: a first one, or in partial delivery a
middle one. A first fragment now holds its copy while it waits: a peer
can make a socket hold up to twice the memory of before.

Seen in tests of an SCTP library under memory shortage.

This patch was written and tested with the help of an AI coding
assistant; I reviewed it.

Fixes: 672e7cca17ed ("[SCTP]: Prevent possible infinite recursion with multiple bundled DATA.")
Signed-off-by: Valentin D'Emmanuele <valentin@devling.xyz>
---
 net/sctp/ulpevent.c | 26 +++++++++++++++++++-------
 net/sctp/ulpqueue.c |  2 +-
 2 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/net/sctp/ulpevent.c b/net/sctp/ulpevent.c
index 8920ca92a0..2bd1c57867 100644
--- a/net/sctp/ulpevent.c
+++ b/net/sctp/ulpevent.c
@@ -679,8 +679,10 @@ struct sctp_ulpevent *sctp_ulpevent_make_rcvmsg(struct sctp_association *asoc,
 	struct sctp_ulpevent *event = NULL;
 	struct sk_buff *skb = chunk->skb;
 	struct sock *sk = asoc->base.sk;
+	struct sctp_stream_in *sin;
 	size_t padding, datalen;
 	int rx_count;
+	__u8 frag;
 
 	/*
 	 * check to see if we need to make space for this
@@ -697,8 +699,18 @@ struct sctp_ulpevent *sctp_ulpevent_make_rcvmsg(struct sctp_association *asoc,
 	if (rx_count >= sk->sk_rcvbuf || !sk_rmem_schedule(sk, skb, datalen))
 		goto fail;
 
-	/* Clone the original skb, sharing the data.  */
-	skb = skb_clone(chunk->skb, gfp);
+	/* Clone the original skb, sharing the data.  Reassembly links others to
+	 * a first fragment, and in partial delivery to a middle one: such a
+	 * fragment needs a copy of its own.
+	 */
+	sin = SCTP_SI(&asoc->stream, ntohs(chunk->subh.data_hdr->stream));
+	frag = chunk->chunk_hdr->flags & SCTP_DATA_FRAG_MASK;
+	if (frag == SCTP_DATA_FIRST_FRAG ||
+	    (frag == SCTP_DATA_MIDDLE_FRAG &&
+	     (asoc->ulpq.pd_mode || sin->pd_mode || sin->pd_mode_uo)))
+		skb = skb_copy(chunk->skb, gfp);
+	else
+		skb = skb_clone(chunk->skb, gfp);
 	if (!skb)
 		goto fail;
 
@@ -724,15 +736,15 @@ struct sctp_ulpevent *sctp_ulpevent_make_rcvmsg(struct sctp_association *asoc,
 	 */
 	padding = SCTP_PAD4(datalen) - datalen;
 
-	/* Fixup cloned skb with just this chunks data.  */
-	skb_trim(skb, chunk->chunk_end - padding - skb->data);
+	/* Fixup the new skb with just this chunks data.  */
+	skb_trim(skb, chunk->chunk_end - padding - chunk->skb->data);
 
-	/* Embed the event fields inside the cloned skb.  */
+	/* Embed the event fields inside the new skb.  */
 	event = sctp_skb2event(skb);
 
 	/* Initialize event with flags 0  and correct length
-	 * Since this is a clone of the original skb, only account for
-	 * the data of this chunk as other chunks will be accounted separately.
+	 * Only account for the data of this chunk, as other chunks will be
+	 * accounted separately.
 	 */
 	sctp_ulpevent_init(event, 0, skb->len + sizeof(struct sk_buff));
 
diff --git a/net/sctp/ulpqueue.c b/net/sctp/ulpqueue.c
index 93823eebd7..735c8bdc64 100644
--- a/net/sctp/ulpqueue.c
+++ b/net/sctp/ulpqueue.c
@@ -335,7 +335,7 @@ struct sctp_ulpevent *sctp_make_reassembled_event(struct net *net,
 	 */
 	if (last)
 		last->next = pos;
-	else {
+	else if (pos) {
 		if (skb_cloned(f_frag)) {
 			/* This is a cloned skb, we can't just modify
 			 * the frag_list.  We need a new skb to do that.
-- 
2.53.0

