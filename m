Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876472;
	b=vLuQIvQYRD5YHduvNHKo6+m+R0fiwKzxEu1S58gA4iWDtXfBv5VLAcO0OV+EHr7FlVsq
	 PYX/n+XA3+7aR13z5j+FWc2pZsrKWMraVpTUY5CuMJW7+a+b+p4K6nTF1EpGqTljfLikI
	 zYnDoTpx2s3spNqLgPwzenbzyG1G1oElxLdYqbMxNJuANIa8wao6MCvucbjc9mdWe/Cr7
	 PpvzLiRWCCCQ+s7JcwVKCyTsntteFdiZILeueg+yPexj4rBunoqAsDqZTcrcfKC+H1ZY/
	 kEvi+d7zuP7+1ULZAbxp35EpZx6VufcE+AGK+fFonIPcLKO5Zns6qfSdkAIiDe254oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=v1iJm0BUWrSZcOADZoggIpNx349IRjP8TIfmFUMFpNo=;
	b=qwcQFWvF08QvNNZ9juFWeWenpvwkTf7RwqTVQA2+0ssKFzXnd6X4ACxuQpm6qdH1CYPh
	 buyeXp/UaqBqXLKcm5sywz02IbSlKFxTsONJjPSHu9ghUv8iz12PcpnZQN5wwL1kf2C20
	 bIfdacKKEVnpe2gMNs1JU6lSz43dujCPbdsS7t7p3aBUyTTr2cVt/2ODSlcaAQhs55Fpv
	 ogcqd0Z/KAWksHEqMnoTi1XztZWejx0m03udU1/iuhvmS7QvIv0PLh8Xsj10sbQuYP4+z
	 HnecWOkuVYkyWApU+Qyc0/NefvRegehgPEviNEumNW8UlSCKN2ScbdQ7L3OryY3u6TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LD7G9ZQr;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F0CD606A69F
	for <linux-sctp@vger.kernel.org>; Mon, 21 Dec 2026 18:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F0CD606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LD7G9ZQr
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-4ab90cdf747so263982fac.1
        for <linux-sctp@vger.kernel.org>; Mon, 21 Dec 2026 10:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797876471; x=1798481271; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v1iJm0BUWrSZcOADZoggIpNx349IRjP8TIfmFUMFpNo=;
        b=LD7G9ZQrdrS2Ztf8E/vxfkVbg4s5VPg3127ud50RPnv4lHJU1EMG8gZBtMvCI2lxZr
         UjkVTC4dkj/KCjYtgy7oMTFE444lF++2X/8hDIap9CkoxYs6KeaDSkB+TwcQuGaQVJWm
         l0rid8SzwviOz4rlX6ltGNKB+pFvRhy99ys1D1W52luPlb6HNuniTewdhAE1sTAMxDYc
         dZZ6DC+FSnSp5bq6iyslvka7Tlhx5qiaFYC3p7sSIyCJ0TvBAwtYqFZHR6AlkZBaJJ2E
         v556g8lp3JyQ1O/W9vbKQAOsyL0QIqqw6Ur/eOPjxz5Oa2/1M8m3xA1rQWjEyvpvXtC5
         lwYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876471; x=1798481271;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v1iJm0BUWrSZcOADZoggIpNx349IRjP8TIfmFUMFpNo=;
        b=wagGn9UGIpv3VtvJGY9lpgF7BV1GDRlHb5hHvwnhGz8Pgta+0OhWm69S9uMRR41Z+h
         4ig4HE5pBYE+eCDTgK17lkm3wRohrenw9EPLDa1tu0pJfBfAKNRIkWW8RrA9UhTIj9G1
         Y8u+BgTuuXrfev/0KDC6OyAmLwj12u1MHvUjNvFw0rch19v523Q9wE2gOvy/vQCKFetc
         U3G+S7HNMdiFRdN7Gyxt4O73f/xUz1szfiKyonMBf4giQvCIrWvGOu7chSEuU/ctVaos
         x+0d+h8aP7xIi0UwwO9rENpWEQmQIiFcY6VUlXz/rT+TJSdon0FdUtm3mxWQzRdumXPf
         AHdQ==
X-Gm-Message-State: AB4q+uGVQi+ei6OzZmfhWsvje1awCTxbdXnpPEDnsSHRWdjHBqyO7uDC
	JZitcbkT55wSBtNwydEpd9adAEIj0VMvNC1OtyKzhxrmvCPrzF4ph5fLR9GULpeFbh4MU1kwx7S
	OVWZi+FVj9hh9jAhvEYIkoiw8B6+SziN+w3gFF6LxHnPsjonQx59lZ/ZaCDm8Ip5yI6D3Y+669j
	f61rpXHwBe5/8WB6zCO85bFpNpOu5ZKt9LUAJYRrBVVy2BORS8MmeFCFpvJuDwLR548ggIvi7Wj
	g==
X-Received: from jabf6-n2.prod.google.com ([2002:a05:6638:e106:20b0:624:abfa:df67])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:15a2:b0:587:c499:1fea with SMTP id 5614622812f47-5892d69df8amr529127b6e.37.1797876470580;
 Mon, 21 Dec 2026 10:07:50 -0800 (PST)
Date: Mon, 21 Dec 2026 18:07:49 +0000
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221180749.3849350-1-zhenwenliang@google.com>
Subject: [PATCH net] sctp: set peer.auth_capable only with a valid key in sctp_assoc_update()
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-sctp@vger.kernel.org, netdev@vger.kernel.org
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, Xin Long <lucien.xin@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Warren Briggs <wbriggs@cellusys.com>
Content-Type: text/plain; charset="UTF-8"

sctp_assoc_update() copies peer.auth_capable from the restarting peer
before anything that can fail, but sets up the association key last.
If sctp_auth_asoc_init_active_key() then fails, the association claims
AUTH without an shkey, and the ABORT that sctp_sf_do_assoc_update()
sends for the failure calls sctp_auth_shkey_hold(NULL) in softirq.

Set auth_capable only together with the key and clear it on failure.

Reproduced on next-20261210: a peer restart with AUTH (ABORT in its
chunk list) and failslab on the key allocation give a NULL dereference
and panic on the first attempt. With this patch and KASAN, three
injected failures, the teardown and a new association are clean.

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Fixes: 5ee8aa689780 ("sctp: handle errors when updating asoc")
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
This touches the same lines as Warren Briggs' pending 'sctp: carry peer
capabilities across an INIT collision' (net v5); happy to rebase on it.

 net/sctp/associola.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/net/sctp/associola.c b/net/sctp/associola.c
--- a/net/sctp/associola.c
+++ b/net/sctp/associola.c
@@ -1101,12 +1101,12 @@ int sctp_assoc_update(struct sctp_association *asoc,
 {
 	struct sctp_transport *trans;
 	struct list_head *pos, *temp;
+	int err;
 
 	/* Copy in new parameters of peer. */
 	asoc->c = new->c;
 	asoc->peer.rwnd = new->peer.rwnd;
 	asoc->peer.sack_needed = new->peer.sack_needed;
-	asoc->peer.auth_capable = new->peer.auth_capable;
 	asoc->peer.i = new->peer.i;
 
 	if (!sctp_tsnmap_init(&asoc->peer.tsn_map, SCTP_TSN_MAP_INITIAL,
@@ -1186,7 +1186,16 @@ int sctp_assoc_update(struct sctp_association *asoc,
 	asoc->peer.peer_hmacs = new->peer.peer_hmacs;
 	new->peer.peer_hmacs = NULL;
 
-	return sctp_auth_asoc_init_active_key(asoc, GFP_ATOMIC);
+	/* peer.auth_capable makes chunks listed in peer_chunks use
+	 * asoc->shkey. Set it only together with a valid key, so the
+	 * ABORT sent by the caller on failure does not need one.
+	 */
+	asoc->peer.auth_capable = new->peer.auth_capable;
+	err = sctp_auth_asoc_init_active_key(asoc, GFP_ATOMIC);
+	if (err)
+		asoc->peer.auth_capable = 0;
+
+	return err;
 }
 
 /* Update the retran path for sending a retransmitted packet.
