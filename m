Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795884473;
	b=cwLj92VzN09YApiB4i3ln+K26ucCQM/UJ2ykmr4wSYjwE0bj9gwoCVGBOtXUB5j+f9cn
	 7sBbUU2Grr5NgtIsSmnKFpN3D6j2hfxDo1Py2Qbg2K1mMrGO5zQJ97aP8IisdwG+zSEOM
	 Nht1R/GOqHst0h0QllgGKCuEMLCFg028J9/jju4QpDcx0BJIXKCwpb1MscmOTomwhn4mH
	 U8JhEzf2X9wLqbzJfUqGliUSzeaVtXEgB7btPlsDnjErutcSLHYlQPWwIXoykn+x7t9Xj
	 Uc4mVYiwO/FaCm3TVCk1Q9PVBeXPVNvrQ/Dz0T556qAAzo0ngXDN6/R/te7Bh5C3n9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795884473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H2Rm785cGYjt2cnCT0qbIl9bB8TefpHA+zUcP25P8ic=;
	b=c/J67u77/bdhvy3lDTwokob3GVx2vGzGWXt46TApTEqLowC4GYTHmSFHm37KN6Dl7h6S
	 L6ByG2y+9cz7UC3Pkxn/A5uiOUDAa4v3J4bT3kNKh7kVB7Vkc5NmvpQYyy5dTel+OjBwV
	 Tq8hwCGfHtrynlphqmvZDtwmInbLYSBmfZ5SyOvjwaIe+dj9udGHFq94UNQNCXptOEMgm
	 akhmk+4ku9kUuZ5aN7uNeE4spXYL50PysHB4oAyAA6FaiwKC+DFVV7yaJplEBDWrSnbFW
	 Jy+NLfOuwvvpFLW9g29yjYkcnTjqGEuA3SiH9FDi7y8c91LjsMyaQ8eGJprRrxYsBEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=bbcpzYLK;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F087A606A326
	for <linux-sctp@vger.kernel.org>; Sat, 28 Nov 2026 16:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F087A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=bbcpzYLK
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c50aaad19fbso971186466b.0
        for <linux-sctp@vger.kernel.org>; Sat, 28 Nov 2026 08:47:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795884471; x=1796489271; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H2Rm785cGYjt2cnCT0qbIl9bB8TefpHA+zUcP25P8ic=;
        b=bbcpzYLKwTdEOxsbLmEUXEu4XJ/5fRrnOm9wuY/NBZFIROTGX9n3vgyn5X1dk51QTA
         BS486jD6J6Jt03qmYC3SQapgu/Q6RXR6LTqzPFNXi8yIFLP3wXoeLSl3EqjadHpdOEwL
         p5MBr5llKEdKcxWHAPPsWSu1G6ppNvdXYHBBWA31EjlxcFvAWC5SzjJgNQgvkD9lJccs
         N7BtMSpligsKTxPOrN6mspcTNJ2tuav/kD7vPEcGYJGOyO3ULUXY86bI3nUcowWrCBPw
         yxUfjRNB6y2zkQ6rr5QP50wzlSu++m0xUKvLO7lgTdITnreEbABx0CwI6kzpGAAXqT+2
         P3jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795884471; x=1796489271;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H2Rm785cGYjt2cnCT0qbIl9bB8TefpHA+zUcP25P8ic=;
        b=li/kU0VCPfSh8w9z/TPAllaw4cOgzaTFQY8hpyiw8GWW4vD0AQc6ci7ZsjK35gZAap
         mR8c/70/NkhLQwUgH/nWjvGscV6SPI6QmXwWB4omgSJajDPofEkTDJ7jtr1unSbmjUiA
         iRiYlBLDZr26JHfpdU1exJYNVBQjrPDlDvWYHwqxHA2bD7Z136VsHGhndnEdZM6HDj2m
         A55miHiogJ3IjaBmuke+GXLPNvF7R41ADPpgQCZ+gtAS7L/qa9gpfYNXS8YvVbSrwMLa
         gwEpOM/DHZ+ZrEKvw84XKL8ZvqZ+LE5IXXFoQujLpvZBJ2EAoJ8fSU9zzHFoxDcpvfFm
         2tOQ==
X-Forwarded-Encrypted: i=1; AL+hErGECU8KEjreI1ZPPWYG0QiRO1dh+Vrabe4r8Db7rJCFL0NI8jmudlFnlyjAF7niDvPk7+3DNmAeSbY5@vger.kernel.org
X-Gm-Message-State: APuU4Z+ARrCv55TjNq9Ek2/wlhP2IGNQbMWUjsAOEvhzkmBAZTeW9yM+
	N683vw26j3J5awum5diflpbf818klDY208+aZj3PBcLS7L5fzQXwDafdjKX9CBB9oA==
X-Gm-Gg: AZFdTZeih7Ugpo25R6zc+flSulhS61HM9xwOX2xdFJgnV29AnoYA41XAOTQ8nfpWaYv
	cKLcruGQH3FcupJuOQw30jlgFgbMoSWiCEFlTvsR3tjGT0HxLGW3w3Dt1FTJLGkv7rDbKhjkK8M
	XfhgGB9MTmCX5qMcnQhHPdF8LmG/g1EpXkjO77l6dgx86KsWNUz1TOzE15+eZVidEO/WaFbHBN1
	av2p7QKtzl6oQPCb2EBiUVaolzvM/beiORsDNHvHmA6arts6JjnK6I+VpIeE5lwEb7SbmsNZpSZ
	KkM3Ez+2b86Dfi0Ay2zmrHrirRWgemBUk5P1D8XnNdr+vRwYzo8OQg3laA/hsM0WlK6h0pRn3SN
	D+GQytiEt8A+8CxrmdRf0M0yEomQNULNFgfQ5s2Yhb2Liq842ltwHpKpqDS6988wuwP3PaMh5uq
	VOY8NQZefB/NYkXb2zraLvEwqgf5tWYELLebi3305662cLDbyUE9FtlGEhCJx5t7Il36zA2nXRt
	CR17WSP9Dx6vNK7J3sUpKVfolLrp4oZTljPWSNwOxZbU4ou6MCpvBbKloR5QI1++mhe37s8aBQ1
	FxLjKNCBca9a5kmHFahU2JXBsTR+ElzY/MTtts0c3hssyK1sr3Ey5mC4s9chh+HD1Qi1ejsjXHj
	winnJQ6cW7hTDG7BVF+9vCY6c4gjiHpDP1Cmeyxd5F7sEj7bFmr5/dggMPrYsrChnkQcrqXHHYF
	Ee+bEB1zJ36xlFRAu86uVwg1iGiOyHGjx9VGOyWzf1gGLk4CTp48cAeNDAaBe35DJVHUrINEp+0
	mqloY4041+pD8WrmIHLq+x+iFUagHRUDyfjn6yE/L4hVoXIX5yy+x8n/bnqsxdpMHFCyyrqsXIz
	EC64IiPbNt/PbZY7657S+/Kp/oKX4V33n7A=
X-Received: by 2002:a17:906:c104:b0:c2a:ad55:b3fa with SMTP id a640c23a62f3a-c513a434889mr2221505766b.7.1795884471410;
        Sat, 28 Nov 2026 08:47:51 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea3537sm954356166b.36.2026.11.28.08.47.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:47:51 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	ncardwell@google.com,
	kuniyu@google.com,
	alice.kernel@fastmail.im,
	wang.zhan@smartx.com,
	marcelo.leitner@gmail.com,
	lucien.xin@gmail.com,
	linux-sctp@vger.kernel.org,
	dsahern@kernel.org,
	steffen.klassert@secunet.com,
	nbd@nbd.name
Subject: [PATCH net 3/3] net: gso: count the SCTP header of encapsulated SCTP GSO packets
Date: Sat, 28 Nov 2026 17:47:43 +0100
Message-ID: <95ea9cf917be201aae1fd8c59d7a2582a7bbece1.1795884313.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1795884313.git.julius@bairaktaris.de>
References: <cover.1795884313.git.julius@bairaktaris.de>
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

skb_gso_transport_seglen() adds the SCTP common header for an SCTP GSO
packet only in its unencapsulated branch. SCTP over UDP (RFC 6951)
sends its GSO packets encapsulated: sctp_v4_xmit() and sctp_v6_xmit()
add SKB_GSO_UDP_TUNNEL_CSUM and set skb->encapsulation and the inner
transport header at the SCTP header. The encapsulated branch then
counts only the outer UDP header, and skb_gso_size_check() adds the
length of each frag_list member, which holds the chunks of one segment:
every segment is counted 12 bytes short. The MTU checks of ip_forward(),
ip6_forward(), ip_finish_output_gso() and ip6_finish_output_gso() then
let segments that exceed the MTU by up to 12 bytes leave whole.

Add the SCTP header in the encapsulated branch as well.

An SCTP association over UDP with a 1500-byte path MTU, forwarded by a
router whose egress has a 1496-byte MTU (QEMU, network namespaces): on
net the router hands the egress 20 (IPv4) and 28 (IPv6) GSO packets
with segments of up to 1500 bytes, in each of 2 runs; with this change
none, and it counts the packets it refuses in FragFails and
Ip6InTooBigErrors (5 runs, one with KASAN).

The missing case was pointed out by the Sashiko review of the inner
UDP header fix.

Fixes: 600af7fd809a ("sctp: support for sending packet over udp4 sock")
Fixes: 259db53ba593 ("sctp: support for sending packet over udp6 sock")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
New: Sashiko on ipmr v6 3/5.

 net/core/gso.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/core/gso.c b/net/core/gso.c
index eb95c9d2819b..d62ced6f74f2 100644
--- a/net/core/gso.c
+++ b/net/core/gso.c
@@ -158,6 +158,8 @@ static unsigned int skb_gso_transport_seglen(const struct sk_buff *skb)
 			thlen += inner_tcp_hdrlen(skb);
 		else if (shinfo->gso_type & SKB_GSO_UDP_L4)
 			thlen += sizeof(struct udphdr);
+		else if (unlikely(skb_is_gso_sctp(skb)))
+			thlen += sizeof(struct sctphdr);
 	} else if (likely(shinfo->gso_type & (SKB_GSO_TCPV4 | SKB_GSO_TCPV6))) {
 		thlen = tcp_hdrlen(skb);
 	} else if (unlikely(skb_is_gso_sctp(skb))) {
-- 
2.53.0

