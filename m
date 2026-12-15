Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352558;
	b=EMCkJoXKZpTZJFo/3GtoZQQbRiFadnQXjweKj6o52Jw/AsawUlnmi8wNltEW8mWV3Rbj
	 8/wlQYAx1OubZHnX1TFeXwe7VO1Bmn8wR1vEV1S0cq/DpcsXe/oBLNF6iXDw/sDZG46dC
	 CmuYfbrZ67l3k3nss1BiSttQPLxHa8eCMt1iE1TrnuH9c35JvuGAlvbIZWQmNe73YoPah
	 pL0ir3X3dZda5VQJV1iQg5KdaCP1Lzu9vJGZFDy8QASIAuEbQ7eYvS+tHD72GzFtyRuNd
	 ZjZJfOnhJtxwa0Id+sz87LqTiJr2iFjLpYXVfYRRtUI7Pntd43IR2YswxfExip0/meA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Q+VMgQhFLyzHAObGIyC/QUuoCD6SLvhQ6MGpaiehvwM=;
	b=qA9Gpo/dv6fCZIFKSi9GLaxVj7m2clFNFK9Ev59pT7W8NlrS5J8iIL5mPJDVhYQZMfPh
	 XyM/4lkq5hERhH15z43AKOaNkyd2MD4nVN5KnIdbUZeYPb6GOf9KLYcbMIPo/sq9X3xyw
	 Mu8wUtf+ZxaIHzQfekomHqE0DJSnWeKOaPXxkdcz8x9WBSao5D+kRiWVooYr3+hgkY+W0
	 JNExaoTA4iUx1HAY5tyL95GNErjPTjUKZX97SMujEK+Ly3rnCqvd+CCPCaF69dWBPPGu8
	 Z/PXu1DN5urjpnay9KGF8YMNeoy4kQn+/a6IrnSnzCDtmxrBUqtpE3/9BeNZSxct/Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=RqSvC7Ha;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 599D2606A31D
	for <linux-sctp@vger.kernel.org>; Tue, 15 Dec 2026 16:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 599D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=RqSvC7Ha
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38699cf08dfso1419408eec.1
        for <linux-sctp@vger.kernel.org>; Tue, 15 Dec 2026 08:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797352555; x=1797957355; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q+VMgQhFLyzHAObGIyC/QUuoCD6SLvhQ6MGpaiehvwM=;
        b=RqSvC7HaFGLJb/VaD6KEsOTHx0htFaM3mdL5vp0/fiKrQo0EgIwUGOPNy5Yv/9GjLc
         nNm/DpBCndleHJ5l/Zt2z6shmcMkLqE+IRKFxaNHVwqBJ6I1SgTktKu6WWwVZOjn8hGw
         mQsT2BM1Szg+wvsIJGb+6yUdzdDAzW8M1MoP5Pb1SOthkC3ouo1dQVZYdyv7/ENccJDf
         ATs7Ccx7w+hCs8uvWr+ZjoMe/pr/1Pm5e3tM5nfVgXspne6qND+5UuoFcY9/zyD1ec7P
         pxn6CPiEAyuGFtOiyBIpHcgsFYVqYivIxGlPq5dDkzkTburtE92821pVIiJFA2OaJbfI
         nDug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352555; x=1797957355;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q+VMgQhFLyzHAObGIyC/QUuoCD6SLvhQ6MGpaiehvwM=;
        b=sFSo8vlOVM0Qdk2LBXYimCEB7XeF9GxiwhyVZ+5B9p8bUH6u9Qfhy2+8pMTHFv3uPF
         8V2jlSi+gf/23C1L+sGxuj6ABD3AHkmh+vjdJlrT0AZ4WjksYrZCKhMKpCmBjnr09fzC
         AY121JOkEeBOo09nGwKrNz+tSG6y7TKhjEpG6G1mCBDJkLpBjWMMGtKZmZ1xC1T8BFS+
         hZhcGGtDXlMT8YP8QaYNsDLY8//rzSxQipJVK7Qi/Fejjy/6dgKGp3HdaVi3SQSdH/2V
         SfuLQiiqL0qO23puvBMznHU8cR2dWuczPTd7G95PI9M8ZTgjzXlcn0VRXXP5s+HEpLBm
         L78g==
X-Gm-Message-State: AB4q+uG7mMOBAlllLaPwLq+C2C+YF2HxnQbGwT7tEVSv0lH4J90V0cMQ
	+WNOI4SX6II2NEX/yXz7CZJS43WWcFB7MIWooQFQH8sh9HA6oyiuLUu5l3TVybdkmKGB
X-Gm-Gg: AZFdTZfXTZslSja95mY3dPFVIdS6lbhIMmgkNLblHxnxreeRjepNrUlT/TRRyqbdhu7
	NFGzgIkHDfXb/cKoH8SQv/21jjbw3BqRvJfvS/xReZr8JaexPqftOawc45RUCxwkhirZc35oDpA
	Jywgd3A0eCBV3Xkeeqganc365DNEWBZTBGG60J9OhMaizdQSq1faiUpQLfQQe5t7q0bqU5EEr7t
	VmY/jn2FSh+PCJa7BMuESUziE7wogUM22s3Yf5b4YgNNTQz+1YumonZ8NxCw806J267JjuCCflY
	xsoxRBk9vVHEOlki3rPYcR+h2URUt0scD12q1iTB6hAVquy4VtRycczFIiJX4piM29yCwMZFP71
	6e5Kv7Xr35anT4VajKGPa4dVro/EJAA46TmfkDBZ6v6wSOuWZ2fqKT7xuWNTfRB4OUxgFlzLasu
	aKgFljMHSto9Vdo1qAbEO3j6Pv8UCyNQYGvGvw1jN9BF8ZPpKsEXA86ZKTPIa1DKt4Q4axoBn/M
	9O4TPuMcz4OiOiCUATtKcEeC7KfeGJWmiJCr14VPSip4Tq3mLLo38EAeWYj1WsnbAKpXIzONIcw
	3twFA0sLe998/TrXhligPLBQ94JTzmQna5NsmeVEMgfXy2acYRQ9a7fFnRAdxciTcFq70uCPTjg
	DZ/EA2P8WuuPsdxwBjgUnsnU1/oasD2BAQsuol4Svsyz8tR06zyHZ5cPXtRLSs55pbXduKDaFUR
	NfJYhLULFUsUI9yqbU6m7ekrd1g5Wi7tyhnd7UzIg=
X-Received: by 2002:a05:7300:a986:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-389fc804f60mr11074703eec.3.1797352555112;
        Tue, 15 Dec 2026 08:35:55 -0800 (PST)
Received: from gx81.tail3ecf1.ts.net ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9ee9sm5441096eec.7.2026.12.15.08.35.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:35:54 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: marcelo.leitner@gmail.com,
	lucien.xin@gmail.com
Cc: linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Subject: [PATCH net v2] sctp: preserve active associations on send errors
Date: Wed, 16 Dec 2026 01:35:47 +0900
Message-ID: <20261215163547.1009512-1-ryosuke@ikotaslabs.com>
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

An addressed send can create an implicit association. While
sctp_wait_for_sndbuf() sleeps with the socket lock dropped, another
sender on the socket can find it via the peer transport, send data
and establish it. If the creating send times out, it still frees
that association. Holding a reference does not prevent this.

The return value alone cannot tell whether the association has
left CLOSED. Replace the -ESRCH exception in sctp_sendmsg() with
explicit checks. Only free the new association if it still belongs
to this socket, is alive and remains in CLOSED.

Once ASSOCIATE has started the handshake, even a lone send that
fails with -EFAULT can now leave the association alive.

Codex helped identify the race and test the fix. An unprivileged
loopback test filled the send buffer on a one-to-many socket, then
allowed just enough space for a second, smaller send to succeed.
No kernel modifications or fault injection were needed to reproduce
the race. The established association survived the first send's
timeout in all six runs with the fix and none of six without it.
The IPv4 and IPv6 SCTP VRF selftests passed on x86-64 with KASAN
and lockdep enabled.

Fixes: 4f0087812648 ("sctp: apply rhashtable api to send/recv path")
Suggested-by: Xin Long <lucien.xin@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
v2:
  - Limit the change to sctp_sendmsg() as suggested by Xin Long.
    Drop the extra association tracking and leave the error paths
    in sctp_sendmsg_to_asoc() and sctp_wait_for_sndbuf() unchanged.
  - Two sends waiting for buffer space while the association is
    still CLOSED remain outside the scope of this fix.

v1: https://lore.kernel.org/netdev/20261207195516.1108605-1-ryosuke@ikotaslabs.com/

Codex applied Xin's proposed condition and ran the tests. Codex,
Claude and Gemini assisted with the commit message.

 net/sctp/socket.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/sctp/socket.c b/net/sctp/socket.c
index e97eb78e2..57e66edad 100644
--- a/net/sctp/socket.c
+++ b/net/sctp/socket.c
@@ -2093,7 +2093,8 @@ static int sctp_sendmsg(struct sock *sk, struct msghdr *msg, size_t msg_len)
 	/* Send msg to the asoc */
 	err = sctp_sendmsg_to_asoc(asoc, msg, msg_len, transport, sinfo);
 	if (new) {
-		if (err < 0 && err != -ESRCH && asoc->base.sk == sk)
+		if (err < 0 && asoc->base.sk == sk && !asoc->base.dead &&
+		    sctp_state(asoc, CLOSED))
 			sctp_association_free(asoc);
 		sctp_association_put(asoc);
 	}
