Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798495978;
	b=PYCVl8DAhg0j8AmpWxmUHllZzqQSwmG8LyaCDiRlxf1fvjgz+i9z+i1ZnZYf0zTSN1WL
	 6C28ABFS3lK8ETi2KXEKnWnl1hr4YiTXPwJSuubv0LqwcGLJ1bb589PUgKAIaYiQ4DNAT
	 VnextCoJGVQWtIZfLz0LtpCNl1y6+JHKMNuyOxhds45NQFk8L6Fyn30YwWgb99jUc1D5Q
	 GMyMzkdkafBbJ9C0BhUgHlcRoYUfNZimPWMii7LntpT7+gi436x57cL5DnX+q/9oK3DvN
	 YO5oMfmWghrQ+4dQzAD5VKjUVrvWLIGdpDP8SwKVZFX6lIHg3bd0YHmBWlIpcZWewgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495978;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=gn12Ma9z1RRsfqtIJuyT4kv7KADDBl1Gjtjhp09CKNQ=;
	b=s7CFWOZSs05prGPG6NObgbvQ2DMEauACWBqEGw6d1YhLM64/PAl2PRMWHB+mmTJ5S6RF
	 f1vTBlC89lnFtGIKlVhd8C4+28gJmhz298Mqx7Dh25+pVZi1dhqSywbUPJc1arodT2jLX
	 0mErljAcfZZuomCjrq7InQQhEurQKhsgBDpdH7okKkJy4UpmdCPHKN741eNOG4v0hxRfE
	 fbGQbM/6TP5109vMwMtJEbiEpayx2hecDZBH/cyAuZlLTzviibEFCMlWeg9los3WEPpIH
	 kszaHUZj4EBFiJfLODm7DjLB9AjS/kit2eqH8+3irGtmqk2h9XA2gDPyhf+IASyrWDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=Cj0qD8SB;
	arc=none smtp.remote-ip=136.175.108.245
Received: from mail-108-mta245.mxroute.com (mail-108-mta245.mxroute.com [136.175.108.245])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA4E606A682
	for <linux-sctp@vger.kernel.org>; Mon, 28 Dec 2026 22:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBA4E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=Cj0qD8SB
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta245.mxroute.com (ZoneMTA) with ESMTPSA id 1a2beb69a11000b42b.00a
 for <linux-sctp@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 28 Dec 2026 22:12:47 +0000
X-Zone-Loop: 0c87c3479062856598a8daad568b3d98ef7f92781307
Received: by filter007.mxroute.com (Postfix) id 4jyrDp0wP0zWZhk;
	Mon, 28 Dec 2026 22:12:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=gn12Ma9z1RRsfqtIJuyT4kv7KADDBl1Gjtjhp09CKNQ=; b=Cj0qD8
	SB9wDGigpxPO3VVkb6Qxvgf+SKUTxbfUWpEbe63i0469DCOoX3EAYEmpaRjyqWRJyNLbUMlgimZUt
	Mv5YwKe4oph/cLWQogmk6P9lIvJ4OJgWgwIkIMnSlmY2E37l9ttcijx5KXzQrSffqxOB7hHb/tkNi
	5QXawDz5o1F4cFLdzx4NJOLWD1ob520AypVH00XPno8hpUW57KMfgsZewmZQ2YzL/+7KAX5DdGtvg
	sgdDxLLMQdbT+SacECAoajKtLWmsQWhHwukw7+N/Hqd1yoQFHrGVAUno/ywDFOnP7FMtkBLxMUa6l
	yYVpfobqbIexXEI/QeAMdvcxlMnA==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xiIxM-00000004zSM-24MX;
	Mon, 28 Dec 2026 23:12:40 +0100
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
Subject: [PATCH net 2/3] sctp: do not queue a partial delivery event on a closed socket
Date: Mon, 28 Dec 2026 23:12:03 +0100
Message-ID: <20261228221204.3204097-3-valentin@devling.xyz>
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

When an association fails during partial delivery, the abort_pd()
functions queue SCTP_PARTIAL_DELIVERY_ABORTED even on a closed socket.
Nobody reads it. It holds a reference on the association, and that one on
the socket, so neither is ever freed, and the port stays in use.

Only programs that subscribed to SCTP_PARTIAL_DELIVERY_EVENT are affected,
which is off by default.

Do not queue it on a closed socket, like sctp_ulpq_tail_event() with the
other events.

This patch was written and tested with the help of an AI coding
assistant; I reviewed it.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Valentin D'Emmanuele <valentin@devling.xyz>
---
 net/sctp/stream_interleave.c | 3 ++-
 net/sctp/ulpqueue.c          | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/sctp/stream_interleave.c b/net/sctp/stream_interleave.c
index 1113b34553..695d43379e 100644
--- a/net/sctp/stream_interleave.c
+++ b/net/sctp/stream_interleave.c
@@ -981,7 +981,8 @@ static void sctp_intl_stream_abort_pd(struct sctp_ulpq *ulpq, __u16 sid,
 	struct sock *sk = ulpq->asoc->base.sk;
 	struct sctp_ulpevent *ev = NULL;
 
-	if (!sctp_ulpevent_type_enabled(ulpq->asoc->subscribe,
+	if (sk->sk_shutdown == SHUTDOWN_MASK ||
+	    !sctp_ulpevent_type_enabled(ulpq->asoc->subscribe,
 					SCTP_PARTIAL_DELIVERY_EVENT))
 		return;
 
diff --git a/net/sctp/ulpqueue.c b/net/sctp/ulpqueue.c
index 735c8bdc64..01fba4a616 100644
--- a/net/sctp/ulpqueue.c
+++ b/net/sctp/ulpqueue.c
@@ -1110,7 +1110,8 @@ void sctp_ulpq_abort_pd(struct sctp_ulpq *ulpq, gfp_t gfp)
 
 	sk = ulpq->asoc->base.sk;
 	sp = sctp_sk(sk);
-	if (sctp_ulpevent_type_enabled(ulpq->asoc->subscribe,
+	if (sk->sk_shutdown != SHUTDOWN_MASK &&
+	    sctp_ulpevent_type_enabled(ulpq->asoc->subscribe,
 				       SCTP_PARTIAL_DELIVERY_EVENT))
 		ev = sctp_ulpevent_make_pdapi(ulpq->asoc,
 					      SCTP_PARTIAL_DELIVERY_ABORTED,
-- 
2.53.0

