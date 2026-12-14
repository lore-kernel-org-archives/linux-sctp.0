Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265037;
	b=u38TjJc23as9xgIFk0yt0loZ2UDpdlZGZjlKL8HpU2JcqbiTektf/7bMMF9S8yf4nQDm
	 nwft39kZTPO5qSVjKgs00Lg92UonSeYANS7IQ7mMeUvBoC4PmYM/WNVs6fVOX8KNfeDA7
	 K0ftdA3K7S7XAro8iMWDI3x5d1mN6lGffTPNl1tiAGzw/z8jmkaxPoiGBQURusc/CzOLD
	 6ZVqyYsJUAHOySO0WNfusUr8TvcEwnTdWD6qGCoyLn37WK3Aj/4xjrAA7gDzqp8+rnWFj
	 6EBscvGTAbu0dSASPQNwWyDOoOmZW9m9URHeVEQohQ71cBDjjobO2Fjk9QbQjKCifbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265037;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=5aqRruF6CuIfRMIoH/xsmBIkF2xL/+Ynf8B1NoGXemA=;
	b=5hmEX0XU5cxPtzqCUjSC/7YjvXAjSQ76z/H9pVEV6aHbj8JPmt12oI61jw7GcRpOHTUJ
	 C9hKAxa/CK3/p5hlhj0EA4esjxhhIfRJdWDLSx0wEbEYP1PnlEgZZAlBbuaHJt0EToAoA
	 bLVIgq6XEbLa2RP2aKDtN+Ezhum+zy1QnRjbQ8FTZnah0wSmHEvM3bg2vJAVqTJT/OH6s
	 48q+gqYnxHybCz8RT4XNIMKQ41YckwyUdfkdo4v+DmgioZ4aWU/8MDwOJtnpfrif/kBl3
	 cJgzqFq43zp89OM+JkK+rEiAed2qxjohMzueKV1n8xwJ9OgI/Sk9/LsuxGjHCDXohSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mC6y1cX7;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52001606A31D;
	Mon, 14 Dec 2026 16:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52001606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mC6y1cX7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=5a
	qRruF6CuIfRMIoH/xsmBIkF2xL/+Ynf8B1NoGXemA=; b=mC6y1cX7llitXEfhQU
	SkEZ6X/K21xwb5kHxBE42Y1/it4DrhdNHmdrUirOXrKyA0oQQJGeVSnan49WkLXs
	fOh74D7gi9iG1aNJehyBC2sZqdbxe8W3vIaejeUMn2MJFdQdIp284eLkBhtFrPn5
	LLdl6SpWFp6E4zUxKIl05OUoo=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wDnXqJtFiBra4CkOQ--.41856S2;
	Tue, 15 Dec 2026 00:16:46 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>
Cc: Forest Huang <foresthhys@163.com>,
	Xin Long <lucien.xin@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH RESEND] sctp: validate flow labels on transmit
Date: Tue, 15 Dec 2026 00:16:45 +0800
Message-ID: <20261214161645.951042-1-foresthhys@163.com>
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
X-CM-TRANSID:_____wDnXqJtFiBra4CkOQ--.41856S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WF1rKw4DZw18AF4kGr4UArb_yoW8tr4DpF
	yrGan8tFWDtr1xJ34kAa1UWFW09r4UWw4fXFn5ta4SyF43Zrnrurn5ta1Dtr1jkrZ3X398
	Xr1jgrn7WayDu37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UT6wtUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC0A+DimsgFm-yqwAA39

sctp: validate flow labels on transmit

An AI code review agent discovered the missing lease check.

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
Changes in RESEND:
- No code changes; state that an AI code review agent discovered the
  issue, and link the reproducer, kernel configuration, and raw console
  log.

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

Reproducer and logs:
https://gist.github.com/ForestHYS/69ae7bbfc074f10f151991ea8cbb0a14/37a9d73cb16cbd1f9ef72e018fde4651d05b5c6c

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
 

