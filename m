Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258588;
	b=Domu1Zvcyk/HHrP/N/LkEbMFdXfxt69SHbbfFDcTlDBcPmue+RZIX9SMvqM2VOaNIfTa
	 7hKssiJcOmpkyvbXA36dqYalvx/DjxNWxn3AucvhXsWcLRnIWgM8rTjnGGk3N6fNgYQLa
	 PUCqtD0aymfVgwoEV3DimO58zGUNF4jTZcj0VVAlLyTATIT4vqJAJhYOx40sxvnMrSMPX
	 t62bU68oCZIrMvKjfsAscYCgBxf032HCjK2ls4BNPqDZsXjnON5MojTz4lRxjPqJaHizp
	 PvkDtL5KSAgdZEFxlP+de7eP2bXf7Gj/JlFLc2bSqnDUZsGD5H3McjslA3APBEOa4Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258588;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=wNJnmCZnWTstnoNiNe/34TRaxeiicTy32EhqrOivSlg=;
	b=XdRtcWvT9IHyv3nFWgVhD95Ywco4SMClU1M+D2ZnE8CRRkQSfbs4mmkIpVunJSRAIgIQ
	 R5H8Qx9jRMp5xtiHQzBncwoB0YUnZ8i7K672ttrUvzMpiwKCaoNhHy1qIZwcffumadMIH
	 1ENC4JKc+9Qs/T7V/HOgz3J4mIq1QdxJiEUvoaBVTkZS5N7OsEEd3H3PnthiRH8HC3OaT
	 aLCIXs2+4St9g5v5QNuuRXJfCopPWESDHxqFEGvxTvsXmme+OPBh9r2f67x6NQCShP0Hx
	 hYkFsrb4CLEU/HZT1wOmH/pJHjjgVrdDKOMJdChS1ibh9AP92JavSP5vBiIiO6pUE7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jGvlzB1Z;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44573606A31D;
	Mon, 14 Dec 2026 14:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44573606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jGvlzB1Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=wN
	JnmCZnWTstnoNiNe/34TRaxeiicTy32EhqrOivSlg=; b=jGvlzB1ZLhZ7gRhP3J
	DUW1HJFdSsZ7OU2plhpMMd9lj2hBkwiU5nwgTwWkNjOKhePqUqaWpswoORpjX31k
	4N4QROQkw5LyF5NtbzCKINYhhiC5yaItYIp4xmoTH7s7jxRMk8d8uZPHlmejo9bT
	jmnodPeJDy98j6xoCIc4Zo8o4=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCXj6Uv_R9rShNKLw--.60643S2;
	Mon, 14 Dec 2026 22:29:04 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>
Cc: Xin Long <lucien.xin@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	Forest Huang <foresthhys@163.com>
Subject: [PATCH] sctp: validate flow labels on transmit
Date: Mon, 14 Dec 2026 22:29:03 +0800
Message-ID: <20261214142903.790373-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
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
X-CM-TRANSID:PygvCgCXj6Uv_R9rShNKLw--.60643S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CrWDAF15Jw4UCw1UWFy5XFb_yoW8Zryrpr
	yrGFs8tFWDtr1xJ34kA3WUWFW09r4UWw1fXFn3Kayftr1rZrn29rn5t3WDtw1jkrs3W39x
	Xr4jgrn7Wa9ru37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UQqXLUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbCzxAuNWsf-TDQ0QAA38

sctp: validate flow labels on transmit

SCTP can copy a flow label from SPP_IPV6_FLOWLABEL or sin6_flowinfo
while IPV6_FLOWINFO_SEND is disabled. Its only flow-label lease
ownership check is gated on that socket option, so an unprivileged
SCTP socket can transmit a label exclusively leased to another socket.

Validate the final cached flow label in sctp_v6_xmit() with
fl6_sock_lookup() before either the direct or UDP-encapsulated
transmit path. Release the clone and skb and fail with -EINVAL when
the lease lookup fails; release a successful lookup before sending.

Fixes: 0b0dce7a36fb ("sctp: add spp_ipv6_flowlabel and spp_dscp for sctp_paddrparams")
Signed-off-by: Forest Huang <foresthhys@163.com>

---
The patch was prepared with assistance from DeepSeek.

Environment:
- Base commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
- Kernel: v7.4-rc5, x86-64, built out of tree.
- Compiler: GCC 14.2.0.

Testing:
- Unpatched: packet capture showed the unleased label on SCTP traffic
  with SNDFLOW off.
- Patched: the ownership check rejected the unleased label and the
  no-exclusive-lease path remained unchanged.

The reproducer, kernel configuration, and raw console log are
retained with the patch submission materials.  No public Gist
was created.
diff --git a/net/sctp/ipv6.c b/net/sctp/ipv6.c
index ad5c951ef..679cfaafc 100644
--- a/net/sctp/ipv6.c
+++ b/net/sctp/ipv6.c
@@ -235,6 +235,18 @@ static int sctp_v6_xmit(struct sk_buff *skb, struct sctp_transport *t)
 	if (t->dscp & SCTP_DSCP_SET_MASK)
 		tclass = t->dscp & SCTP_DSCP_VAL_MASK;
 
+	if (fl6->flowlabel & IPV6_FLOWLABEL_MASK) {
+		struct ip6_flowlabel *flowlabel;
+
+		flowlabel = fl6_sock_lookup(sk, fl6->flowlabel);
+		if (IS_ERR(flowlabel)) {
+			dst_release(dst);
+			kfree_skb(skb);
+			return -EINVAL;
+		}
+		fl6_sock_release(flowlabel);
+	}
+
 	if (INET_ECN_is_capable(tclass))
 		IP6_ECN_flow_xmit(sk, fl6->flowlabel);
 

