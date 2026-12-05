Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481911;
	b=zBmxoXCj59pRweMQGwx8UmY1mWqCuWwpf/dwIpCwGs2hALWPOSaqXGUFYN9pIfgfNVuY
	 OzUtEKkju6tMgVOlDcN+b1Nkwe1GeTLFu4/TgvtrsTVTTkKoPkJhhDwiB5qEtiRIFmVrd
	 n/M5hccdtYs78irQXheLiZhm+UOv4GZVyUu7BnkfOAR1iEQOYT8AXS22vUpuxrK53BnJb
	 p243BH4ZJuK+DG/VGXpTLKRq5DPKgcsGrl9DZB9V98d59O7tyueDqfn87XkUWDuOwxzdv
	 /PDO65a9zrXAS+OLhfxbefTpRaID6itCb470JMgJJxneqIxmjWZS0S2vCZJ6NU2Zqog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481911;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=WRCoKbEVA6eJBTstZ5GwVycCoaeLiTAR9JWgUTEy2ps=;
	b=vINCdLPfdkDf6FYPcy767XnmRot8PrwZ36P7bDkwiyPJGjMTXOBNMcymv6pc4SobVHRz
	 7ORmRTtL5d6OH1pain2kpA6FOp9xZpwZaS0asvz7t9sRFi9ilti/sNeKzqzluzIhfePCc
	 GBJliOKne7szmmM+myyoh61RkyuzbMMempcOAFTIGeis9SqlTXHN79dShdb6F1J+2bBMn
	 KuLhWh3c0RB9EW8wvD0fD7ArQYZPhBnjg2J2Kw//gzoa/IapPhex4LrgQ56rS652bju+W
	 Gl7Jx8ucO93N3o1JHgJ+yTPHk1GoI/yRSvM76yQ1Ji0n01TCQyI5OFvrPaguvKCJe0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=UnPKxJC8;
	arc=none smtp.remote-ip=79.135.106.103
Received: from mail-106103.protonmail.ch (mail-106103.protonmail.ch [79.135.106.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28253606A330
	for <linux-sctp@vger.kernel.org>; Sat,  5 Dec 2026 14:45:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28253606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=UnPKxJC8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796481908; x=1796741108;
	bh=WRCoKbEVA6eJBTstZ5GwVycCoaeLiTAR9JWgUTEy2ps=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=UnPKxJC8qziyIUDapj5amWM/3d5n/FaPd6Dn8mPml3O8f9EdkubsPF97J8Vw4698z
	 hS8p2UVmsYZuP9gTAgkX9cLXfuo7qXr7QwZ3ZkbTd3AthNZIvRfidJpvtl77oNQBmI
	 +TQIhPneyj/zX6C29qxbgAO5QZFAj18EeWkYV7fSKnTV6Hv6dO7sK+6/vCyFkazfgw
	 9J/Q16IKpea8bpqzOxtXzYMpxvGKH04kMD9nL8xw4CqvP0I55egWyZ0sXYxs/1uV9U
	 SYmLaX8d4Xoqrw4PuEEtkyGC73Fv5Cbmt78vXc7RONdhL01QTZJ2BsTkxajJEhnbeh
	 nErRW/c3eIWyg==
Date: Sat, 05 Dec 2026 14:45:01 +0000
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, Xin Long <lucien.xin@gmail.com>, "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
From: "Shu Takahashi (Velcore Consulting Inc.)" <kq5y@proton.me>
Cc: "linux-sctp@vger.kernel.org" <linux-sctp@vger.kernel.org>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: [PATCH net 2/2] sctp: admit remote error notifications like received data
Message-ID: <20261205144434.28458-2-kq5y@proton.me>
In-Reply-To: <20261205144434.28458-1-kq5y@proton.me>
References: <20261205144434.28458-1-kq5y@proton.me>
Feedback-ID: 166749768:user:proton
X-Pm-Message-ID: d89df1c418ee7f7e23b6f9acc427668a83621def
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

From: Shu Takahashi (Velcore Consulting Inc.) <kq5y@proton.me>

sctp_cmd_process_operr() queues one SCTP_REMOTE_ERROR notification for
every error cause of an ERROR chunk. The notifications are charged to
the association and the socket when they are queued, but unlike DATA in
sctp_ulpevent_make_rcvmsg() they are never compared with sk_rcvbuf and
their memory is never scheduled with sk_rmem_schedule(). A socket that
subscribed to SCTP_REMOTE_ERROR and does not read its notifications
therefore keeps every one of them, beyond its receive buffer and outside
the SCTP memory limits.

Admit each notification as DATA is admitted: drop it when the receive
buffer is full or when its memory cannot be scheduled. A dropped
notification is lost, as one already is when its allocation fails.

sctp_cmd_process_operr() also stopped at the first notification that
could not be built, which skipped the handling of the remaining causes,
such as an unrecognized ASCONF chunk. Keep walking the causes instead:
sctp_ulpevent_make_remote_error() now pulls each cause off the chunk
whether or not it builds a notification.

OpenAI Codex and Anthropic Claude assisted discovery, source analysis,
patch preparation, and validation. The submitter reviewed the code and
results.

The complete series was runtime-tested with one-to-one and one-to-many
sockets, multiple receive-buffer sizes, both rcvbuf policies, and active
and non-reading subscribers. The retained-memory reproducer completed
without OOM, and notification bytes were unchanged when admission did not
drop an event. On current net, focused W=3D1 net/sctp builds under
allyesconfig and allmodconfig completed without warnings. Full W=3D1 builds
were attempted but GCC 14 stopped in unmodified lockdep, x86 callthunks,
and CODA code before completion. No upstream SCTP selftest covers
remote-error notifications; kernel selftests were not run.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Shu Takahashi (Velcore Consulting Inc.) <kq5y@proton.me>
---
 net/sctp/sm_sideeffect.c |  6 ++----
 net/sctp/ulpevent.c      | 27 ++++++++++++++++++++++-----
 2 files changed, 24 insertions(+), 9 deletions(-)

diff --git a/net/sctp/sm_sideeffect.c b/net/sctp/sm_sideeffect.c
index 35f540fb15fc1..d855049cf2048 100644
--- a/net/sctp/sm_sideeffect.c
+++ b/net/sctp/sm_sideeffect.c
@@ -987,10 +987,8 @@ static void sctp_cmd_process_operr(struct sctp_cmd_seq=
 *cmds,
=20
 =09=09ev =3D sctp_ulpevent_make_remote_error(asoc, chunk, 0,
 =09=09=09=09=09=09     GFP_ATOMIC);
-=09=09if (!ev)
-=09=09=09return;
-
-=09=09asoc->stream.si->enqueue_event(&asoc->ulpq, ev);
+=09=09if (ev)
+=09=09=09asoc->stream.si->enqueue_event(&asoc->ulpq, ev);
=20
 =09=09switch (err_hdr->cause) {
 =09=09case SCTP_ERROR_UNKNOWN_CHUNK:
diff --git a/net/sctp/ulpevent.c b/net/sctp/ulpevent.c
index da899e8168d91..394f776c71d13 100644
--- a/net/sctp/ulpevent.c
+++ b/net/sctp/ulpevent.c
@@ -375,11 +375,13 @@ sctp_ulpevent_make_remote_error(const struct sctp_ass=
ociation *asoc,
 =09=09=09=09struct sctp_chunk *chunk, __u16 flags,
 =09=09=09=09gfp_t gfp)
 {
+=09struct sock *sk =3D asoc->base.sk;
 =09struct sctp_remote_error *sre;
 =09struct sctp_ulpevent *event;
 =09struct sctp_errhdr *ch;
 =09struct sk_buff *skb;
 =09__be16 cause;
+=09int rx_count;
 =09int elen;
=20
 =09ch =3D (struct sctp_errhdr *)(chunk->skb->data);
@@ -389,16 +391,29 @@ sctp_ulpevent_make_remote_error(const struct sctp_ass=
ociation *asoc,
 =09/* Pull off the ERROR header.  */
 =09skb_pull(chunk->skb, sizeof(*ch));
=20
+=09/* One notification is queued per cause.  Admit it to the receive
+=09 * queue as sctp_ulpevent_make_rcvmsg() admits DATA.
+=09 */
+=09if (asoc->ep->rcvbuf_policy)
+=09=09rx_count =3D atomic_read(&asoc->rmem_alloc);
+=09else
+=09=09rx_count =3D atomic_read(&sk->sk_rmem_alloc);
+=09if (rx_count >=3D READ_ONCE(sk->sk_rcvbuf))
+=09=09goto drop;
+
 =09/* Copy only this cause into the notification, not the rest of the
 =09 * chunk.
 =09 */
 =09event =3D sctp_ulpevent_new(sizeof(*sre) + elen, MSG_NOTIFICATION, gfp)=
;
-=09if (!event) {
-=09=09skb_pull(chunk->skb, elen);
-=09=09goto fail;
-=09}
+=09if (!event)
+=09=09goto drop;
=20
 =09skb =3D sctp_event2skb(event);
+=09if (!sk_rmem_schedule(sk, skb, skb->truesize)) {
+=09=09kfree_skb(skb);
+=09=09goto drop;
+=09}
+
 =09sre =3D skb_put_zero(skb, sizeof(*sre));
 =09skb_put_data(skb, chunk->skb->data, elen);
=20
@@ -414,7 +429,9 @@ sctp_ulpevent_make_remote_error(const struct sctp_assoc=
iation *asoc,
 =09sre->sre_assoc_id =3D sctp_assoc2id(asoc);
=20
 =09return event;
-fail:
+drop:
+=09/* Pull off the cause so that the caller moves on to the next one. */
+=09skb_pull(chunk->skb, elen);
 =09return NULL;
 }
=20
--=20
2.56.0


