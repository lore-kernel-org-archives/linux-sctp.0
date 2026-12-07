Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673339;
	b=ZrxALXcyOw0A1d0aXDAK/7CmmXupolTyTEcEdQv5Ztm7NBHqQzpt+DJkLCnh1NLYi41O
	 iT0iUjToqW9kL/6Yqlyk2MV6k3Q6mgKgyXHYYbxeZLkBYsOwxZmxdO16dicBH7Owdz6Oy
	 osqbwXYWLRh++zgFYNpZhiUG9VsY+3ILP5m0GLDZ2gTHuDAkKPdDkbg8PO7T5vSCqayeK
	 TJlZRu518UlQf9VJJD9XRohlOKVIZyTIvdjzFZU69Zc5jNStvv2+jromvtyC+nuO3ZDBG
	 s4XlfllpBa/wX6s/6vxvXYGkGhwalIW+C7yaFl1mBufw9taELkF68cqu5n+WhxuqaGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ACI1C9uo0awjUxCLAoHHljnnaw2T2AvFvd1OwARIcHg=;
	b=GFip6nlA+ASjPm8uwrpYMkcoJLO1pqgZW73UOP9uBur6WK3IdmeMavPAfGmPdgUUNN3S
	 LrlFpYoppD6ZeRmO5AuUJfozqJ/dIpTGMvg1jArdz1cZkfjfG+hG4BqpKd8x/DeADqFIY
	 Ug7FHRI8wyga/sjZDje6GpwKjfODJqlsd4zanXJVxZy3VrQmDKTW2ktc2Bi897VUrkSO1
	 CHzbtGJ1AKyYQqu67iw18/IaIuWMrc8azgAPVDsN6rWJj/QX5yexIeBT9SqNknTT8hHON
	 /qjgiW99x4CuuMznD1RS87veGXzPw/mYMOPkgBs6Cq4V1Qh7Hk6kVaTNV/XUH+xKdpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=N1YNMbiP;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A39606A31D
	for <linux-sctp@vger.kernel.org>; Mon,  7 Dec 2026 19:55:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96A39606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=N1YNMbiP
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3869f03af6aso235364eec.1
        for <linux-sctp@vger.kernel.org>; Mon, 07 Dec 2026 11:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1796673338; x=1797278138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ACI1C9uo0awjUxCLAoHHljnnaw2T2AvFvd1OwARIcHg=;
        b=N1YNMbiP90s1iN1bLIm2sm3Bfnfm0gHSE7ojdBx/kslQb5Usdx8z7oE2hJKa0Y8ZM4
         HOhg/uMerixpEq/I0oPT8W3Yhg4QWDtS4W5+Wm6dy8//fnG9OnbbfKELhq1BjPAwTgBX
         NhLbSxXFFX87mNvivJISwu1W2DMXlTqm0IUM3vuBLw3jTdM2ruQ3ywxREHJe0LeH3w0c
         yflMU/ZX3mc4ZV3ecGOZX3dfEJmm+9pJQ8h90DOednESFQu/+BBw50X61wBferQZy64i
         XAqKYpZGZs7aNSDh9PzcaWZiWi359RAFk6+FJix7A1VSxVl8APRECV00ZDB4azKO+zlT
         VNfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673338; x=1797278138;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ACI1C9uo0awjUxCLAoHHljnnaw2T2AvFvd1OwARIcHg=;
        b=a73dy5b5Fo2wKI7hn2TLlS1oqPYz5eGsl3lMCNjROhwddTDxDsrf2gdERL5e20QcDR
         0QTvHYd0lIKB1yRTVYrT5Gt3TIBqxAnYC76JBi0KpOHCyzalALZsjPOrPaYQ5fsRCZmV
         NPv+dC2dKnWQ1YeC1dCVvGWkGKGpnyVNif6yuUPvZBMGD5kpl6E6auDFGxOG8NWGYuot
         a4HN4A9Fy5LvYdo/bsu0TWbd8jA0D3ZnYgvc/p++ST05FB0yZM3NokvxZ76GCyCw4uQe
         0vbWCsinNfU7aYztZz9Hom+nyMqG+YzOLW0wzwWi/wFoY5UdcDwlPUPOKw7EK6NAyL5o
         R6og==
X-Gm-Message-State: AB4q+uH6rz4eSXwb90zTR4yL+7F9V8Qia/ChWQgyB/UOgtFNfQhf0WEy
	iaS3G1CYHdcigVYULMaF0vZV0ZLNTdotZ93e8+vLhuQWLvu30+/n33c6PqxwPA8aD6y8
X-Gm-Gg: AZFdTZdbc0ZHQeLHhOiM+4T3S5QV/TvW+D6kyFsPz8S7DsFBcAMH3mtPExZfQLV8Xr0
	Q/NMHzfD+DSjIzTYj9U7I4gqgMe0kQenJVVLoaMJ1sKdSIg0tunyfDMLkuU3/oJ2yqQ6HxV1MGx
	N8bGrnpg3UcZPY7bSYddBkoPGBaGkEmKS7TOuXu9CNkVR64qN/CDqOQ2DdIlc/Lkp099MMD6wsW
	vxVsHD9D07z2zD/9lHYYCBhpTH5I++hjqHeMCK7GO80UBbSi6BBHDs7A8TAbcIe7E8rubMeh5KI
	BUntlzWR/RuauXuOl3K1PagOIRPCf7eBA0ysPzi5cNei4vcZL2CoXNZpsawu/LSkcJ76jrwk876
	S0RW8PJ6N9uNguKD4LGsZxGWY7fxLIzr6KFhvkhG/Xeou+819vOr3GDUzuIyu471nsdusORq090
	mDhzg7mWqnJe1Mg4Ovk5eCCUP/uEV/AwQ84vPNH3VBhhMJqbWGoDAbd9SNp1Dfzfd3V2Q7SWh+m
	L2Ba6grZp5/7kVnCcltFQe2341Ullv3lR/WoCKsgdFmoQwr692RYkzWpdQH6MKGo63IPO6zIgO0
	0NOGbUp+TwnrMx0wZSjgK1l1dTVnOSjqX9OG575OSTwNrU9M2MJkhSEFs+0wF0XwpK5EJnOBKUs
	IZtGeSk5PBXFqAjsvqJCi0VsuERSdYATdfTEAkg4vj/zRjHX8OWCajwQy7I1ZCg==
X-Received: by 2002:a05:7301:618a:b0:386:b4f1:dab0 with SMTP id 5a478bee46e88-389abcc28e2mr536131eec.1.1796673337636;
        Mon, 07 Dec 2026 11:55:37 -0800 (PST)
Received: from gx81.tail3ecf1.ts.net ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm48474699eec.11.2026.12.07.11.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:55:37 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>
Cc: linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Yudai Fujiwara <yudai@ikotaslabs.com>,
	Satoki Tsuji <satoki@ikotaslabs.com>
Subject: [PATCH net] sctp: only roll back unused implicit associations on send errors
Date: Tue,  8 Dec 2026 04:55:16 +0900
Message-ID: <20261207195516.1108605-1-ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.0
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

An addressed send can create an association and wait for send buffer
space with the socket lock dropped. Its peer transport is already
visible to other senders. If another sender queues a record before
the creating send fails, rollback tears down an association that can
still have receive events on the socket. With message interleaving, a
peer can also deliver data before the initiating send copies its record.

Track the send calls sharing an uncommitted implicit association under
the socket lock. Pin it across their waits. Once a send queues data, a
receive accepts a data chunk, or the association moves to another
socket, no pending send may roll it back. An interleaved connect wait
returning -ESRCH leaves the handshake to SCTP, even when the waiting
send did not allocate the association. This keeps a completed handshake
usable and leaves timeout handling to the state machine. Otherwise
leave rollback to the last unsuccessful sender and preserve a shutdown
already in progress.

A first-send EFAULT after I-DATA negotiation still removes an unused
association locally, preserving the socket error and any COMM_UP
notification already queued.

Tests on x86-64 with KASAN and lockdep covered overlapping sends,
incoming data, handshake expiry, peeloff and the IPv4 and IPv6 SCTP
VRF selftests.

Codex assisted in finding the race, drafting the fix and testing it.
Claude Opus 5.5 and Fable 5.2 assisted with review.

Fixes: 4f0087812648 ("sctp: apply rhashtable api to send/recv path")
Cc: stable@vger.kernel.org
Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
 include/net/sctp/structs.h |  5 +++++
 net/sctp/associola.c       |  3 +++
 net/sctp/socket.c          | 44 +++++++++++++++++++++++++++-----------
 net/sctp/ulpevent.c        |  3 +++
 4 files changed, 42 insertions(+), 13 deletions(-)

diff --git a/include/net/sctp/structs.h b/include/net/sctp/structs.h
index b21f23b73..6895c533a 100644
--- a/include/net/sctp/structs.h
+++ b/include/net/sctp/structs.h
@@ -1891,6 +1891,11 @@ struct sctp_association {
 	 */
 	int sndbuf_used;
 
+	/* Senders that may roll back an implicit association, under the
+	 * socket lock. Once cleared, outstanding sends cannot roll it back.
+	 */
+	unsigned int initiating_sends;
+
 	/* This is the amount of memory that this association has allocated
 	 * in the receive path at any given time.
 	 */
diff --git a/net/sctp/associola.c b/net/sctp/associola.c
index 4521be3bd..9a7132a2a 100644
--- a/net/sctp/associola.c
+++ b/net/sctp/associola.c
@@ -1091,6 +1091,9 @@ void sctp_assoc_migrate(struct sctp_association *assoc, struct sock *newsk)
 	assoc->base.sk = newsk;
 	sock_hold(assoc->base.sk);
 
+	/* A send on the old socket can no longer roll back this association. */
+	assoc->initiating_sends = 0;
+
 	/* Add the association to the new endpoint's list of associations.  */
 	sctp_endpoint_add_asoc(newsp->ep, assoc);
 }
diff --git a/net/sctp/socket.c b/net/sctp/socket.c
index e97eb78e2..15cfeda19 100644
--- a/net/sctp/socket.c
+++ b/net/sctp/socket.c
@@ -1842,17 +1842,24 @@ static int sctp_sendmsg_check_stream(struct sctp_association *asoc,
 static int sctp_sendmsg_to_asoc(struct sctp_association *asoc,
 				struct msghdr *msg, size_t msg_len,
 				struct sctp_transport *transport,
-				struct sctp_sndrcvinfo *sinfo)
+				struct sctp_sndrcvinfo *sinfo, bool new_asoc)
 {
 	struct sock *sk = asoc->base.sk;
 	struct sctp_sock *sp = sctp_sk(sk);
 	struct net *net = sock_net(sk);
 	struct sctp_datamsg *datamsg;
+	bool pending = new_asoc || asoc->initiating_sends;
 	bool wait_connect = false;
 	struct sctp_chunk *chunk;
 	long timeo;
 	int err;
 
+	/* A send can drop the socket lock before it queues its first record. */
+	if (pending) {
+		asoc->initiating_sends++;
+		sctp_association_hold(asoc);
+	}
+
 	err = sctp_sendmsg_check_stream(asoc, sinfo);
 	if (err)
 		goto err;
@@ -1925,6 +1932,9 @@ static int sctp_sendmsg_to_asoc(struct sctp_association *asoc,
 		goto err;
 	}
 
+	if (pending)
+		asoc->initiating_sends = 0;
+
 	pr_debug("%s: we sent primitively\n", __func__);
 
 	sctp_datamsg_put(datamsg);
@@ -1937,6 +1947,24 @@ static int sctp_sendmsg_to_asoc(struct sctp_association *asoc,
 	err = msg_len;
 
 err:
+	if (!pending)
+		return err;
+
+	if (asoc->base.sk != sk || asoc->base.dead || !asoc->initiating_sends)
+		goto out_put;
+
+	/* A send returning -ESRCH leaves the association to SCTP. Otherwise
+	 * only the last unsuccessful sender may roll back, unless shutdown
+	 * is already in progress.
+	 */
+	if (err == -ESRCH)
+		asoc->initiating_sends = 0;
+	else if (!--asoc->initiating_sends && err < 0 &&
+		 asoc->state < SCTP_STATE_SHUTDOWN_PENDING)
+		sctp_association_free(asoc);
+
+out_put:
+	sctp_association_put(asoc);
 	return err;
 }
 
@@ -2031,7 +2059,7 @@ static int sctp_sendmsg(struct sock *sk, struct msghdr *msg, size_t msg_len)
 			sctp_sendmsg_update_sinfo(asoc, sinfo, &cmsgs);
 
 			err = sctp_sendmsg_to_asoc(asoc, msg, msg_len,
-						   NULL, sinfo);
+						   NULL, sinfo, false);
 			if (err < 0)
 				goto out_unlock;
 
@@ -2066,11 +2094,6 @@ static int sctp_sendmsg(struct sock *sk, struct msghdr *msg, size_t msg_len)
 
 			asoc = transport->asoc;
 			new = true;
-			/* sctp_sendmsg_to_asoc() may release the socket lock,
-			 * and the new asoc can be peeled off meanwhile.  Hold
-			 * it, and free it on error only if sk still owns it.
-			 */
-			sctp_association_hold(asoc);
 		}
 
 		if (!sctp_style(sk, TCP) && !(sflags & SCTP_ADDR_OVER))
@@ -2091,12 +2114,7 @@ static int sctp_sendmsg(struct sock *sk, struct msghdr *msg, size_t msg_len)
 	sctp_sendmsg_update_sinfo(asoc, sinfo, &cmsgs);
 
 	/* Send msg to the asoc */
-	err = sctp_sendmsg_to_asoc(asoc, msg, msg_len, transport, sinfo);
-	if (new) {
-		if (err < 0 && err != -ESRCH && asoc->base.sk == sk)
-			sctp_association_free(asoc);
-		sctp_association_put(asoc);
-	}
+	err = sctp_sendmsg_to_asoc(asoc, msg, msg_len, transport, sinfo, new);
 
 out_unlock:
 	release_sock(sk);
diff --git a/net/sctp/ulpevent.c b/net/sctp/ulpevent.c
index 8920ca92a..34bfd13d0 100644
--- a/net/sctp/ulpevent.c
+++ b/net/sctp/ulpevent.c
@@ -742,6 +742,9 @@ struct sctp_ulpevent *sctp_ulpevent_make_rcvmsg(struct sctp_association *asoc,
 	sctp_chunk_hold(chunk);
 	event->chunk = chunk;
 
+	/* The receive event can outlive the initiating send. */
+	if (asoc->initiating_sends)
+		asoc->initiating_sends = 0;
 	sctp_ulpevent_receive_data(event, asoc);
 
 	event->stream = ntohs(chunk->subh.data_hdr->stream);

base-commit: 13781efe819fdb9a5f5b786f7711214566dde6f0
