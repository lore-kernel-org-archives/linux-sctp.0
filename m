Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795884472;
	b=qVXx5C/jw7b3RC2EAy+2J81Rf6G+1v+7n7VNvDI2dwl4W+I4iA1RM1bx2KNqyuYJEGPk
	 8lIBWI6hLbY9cFVYTk18/dqp5eu6h2WHbzvXta75HVtbEKaXOXixbhtIbRz+7JD96Jr9j
	 ipO394t8QhQTfiepKX3A1IsSZAg7/feUE0HZjsg/q3ltHgPI8sKAzyYn4SKB5DLaE1tSh
	 I4evL87S4TXSGRmiI6OQhsxZzAFA5kAWbZQkX3c4P7F/RLR4VN/e9s0bKlvT51QVBdF3O
	 EFd+ev9o07BStmzBEA4nfAADuxeO3rmJnGVbkV2xtIguPcLOhBQOs6KEfaaYWuc9c7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795884472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f2r9+FCVyPkHex6FfjRzLxjMiA+vC9seRAG3g3O8Wd0=;
	b=pfKbVSyaDrgDbpsX5yX9TxpTHTy9Ff4rgoZGVBHgXprufhRfZEDvCGP6S9Z/0524a7hU
	 sKCJNS/gnaWW7G2FFjWEMHp8745iJKg/Qy905G925crn0gh0fvaIobkPf9Xg3x+DY8Y4r
	 KC1G0y/DRlIrUI6HxJL8IIIYbXc+4S1Dnapn1+T1A74tpZuD2iM5o5B/1DWs1RK2EFh7D
	 AWhhfaTKzM09Cv4lV823x4paB6eMu6ZhJ6dp06THB0/lnP9OAIF7RT4POkCQr2yMOX6Xv
	 Hhc6JoDY9HK8+sbyNDvhRlO8c+nT8tm9pM8UJP2ED3mCfTh7f/8/03fCq4JVJBWsTHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DzyklIwS;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3547A606A31C
	for <linux-sctp@vger.kernel.org>; Sat, 28 Nov 2026 16:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3547A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DzyklIwS
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c4cac7a7d3cso1341721766b.3
        for <linux-sctp@vger.kernel.org>; Sat, 28 Nov 2026 08:47:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795884470; x=1796489270; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f2r9+FCVyPkHex6FfjRzLxjMiA+vC9seRAG3g3O8Wd0=;
        b=DzyklIwSl/Qxd6F2Zfe7wrQ8RjKVnfURD3A01hqQ59/aXsoXu7bo970PHJzKzMCWGV
         r4aOZq8H1Jp6UXFVhHP5IWxEjcvPoQUMGHt75HOWLGhIxPMqDk1mshb6hoeZhphuvyvU
         bFVwk+ObbXgJrMEgx9uCZQmeW5d7UmVn3XRPiO8sxFnRF/xaGgYluk/rlFTolD8WsdCq
         ppDRic577C/j/yXcJKg2UGW+cT9iViY10cm0slhugLOXqfejEJNsAxnT5zXi/k68w1ID
         ntfMfnsPRBFuLMmShH/gjC5GtMyKBmvS8nZ7F7DkoZwWILYSg+WXnfEdp4MMRA0/dWgS
         OILg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795884470; x=1796489270;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f2r9+FCVyPkHex6FfjRzLxjMiA+vC9seRAG3g3O8Wd0=;
        b=bdGUQP7+7u073vru/y6WFncTKG2aDufHal7ThbFOxt4eH3v+Uvp0kRDzqQYu1HMS/S
         Ikpl9lqCvt3Q/72QS0S2Jjcqk/HCi/54ERqmA6qaujt+ipi3qGhSzt7vpIbIVS1dxcAY
         s8hb22J6IvLxXApPQ3AlSb5puVKYZM4rlLi6mxkFTjae6bVpOUcMPF2mumh+cw/RbXor
         /YiVVzBjINH61oKSwvUzZQQiVYopo/LiSyPpE7J9OL1l2DmTpUIYHZOC2QX2bBwmu/98
         +tg90oA1kMSgQ05lJz1DrLnWMPB49bgYjk50zmENCF0ZlwtcczZLpdinHER304dbqbm+
         or0g==
X-Forwarded-Encrypted: i=1; AL+hErEXT7CauaJbcOhYPEvAInf0suk+6xKkVSRngGzhzs7wS66wX81VwRqHZI5AZ6NOy1fibHnf7qWnH10h@vger.kernel.org
X-Gm-Message-State: APuU4Z/lgEncvhNghdq1Ks8ye4rumxMI9FyFxVqwkurBT6ViazVAubRH
	URmYdHQ72GLr/jaySRh04uCKqx28GwJtuXT9Gzuv7oDa6vnzdPosZ233FvYJc0iMTQ==
X-Gm-Gg: AZFdTZcGh4CYmedKs5vhjf6WotDS9pDMjxFULyofhbqvpP+T/Nd+hrHFfLZXjeYALGg
	bBnTS2+6FE1F1zVJssZSzIutjV02aIR6kgZwmzPs/o0IfTlhVcVS5n8O1/o8aJLFya6mPWIKKV5
	7K2YLGNkGp/mAm11xFYyqSfVtvolMuMiYgjLbLy1A+rOOSczY7+5n/SIESm/n9SK/Wqr0fjGB2F
	2Wd9z6+0Tsx7hNXCZX/MfZvN3aXIWe6SVO7FCguw+MvtF/RhP+4bySBEmJGL9kMzEStT24x4zSh
	9bEVkN7sjBY2k/Ea2GR3En+k5+C0q0tGzb2Z7JJFAddZ8WKohF9MFqIKn9QhICnuMXW3ED6SLOJ
	pf6IYARJrFkwsPeF8fTb3Y3Zu3aVTy7c7WThZPrhrJWa4tnDkcit67cuWwwKeVqQpV+mziGqxaF
	Nn4GDyWZEC4d1nrrYZSv1gyCahjcfP5PO0RQXO7FSMJ3FS6MeXb0XnjWCsSm/cptqutYkthuDo/
	oyggnbFFGBszkEx7F/ZCG82/pnLMc17oXqNrbWcRuKXg4XY+ROSnMuoDMcZcRElMuMA+3bylKV/
	VUMFd8DpjykO17rf34oFmeLMIrzD5bBUYkOEGT3X/fzakGGTKa0L6NjAKFm3Yt9rFTNHcgSdFXY
	9Tagoqd3jECDMKt0YjPGzx2DwDaccs77yVkIhaRyX8xtCxqvnUNzoTphMBssjf8WlvfpfJAkDVY
	nmaI+beGOrFPDdkKLPwmv7eKN6th/AzWiHBxFyJxFS1RCkWMJUiJJqItrbQffUAq2ORnd4JpQ1u
	6iW+8b26ehzotyOXda4ScARJjcBwLCzUzaH/mukQtcjyEAyI8ooze5YpgmI9KFvXYwh1ogfjJOo
	5ddMyfk64epBIA==
X-Received: by 2002:a17:907:ea90:b0:c50:5e90:5ea7 with SMTP id a640c23a62f3a-c513ac9dac3mr2257987466b.49.1795884470582;
        Sat, 28 Nov 2026 08:47:50 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea3537sm954356166b.36.2026.11.28.08.47.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:47:49 -0800 (PST)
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
Subject: [PATCH net 2/3] net: gso: count the inner UDP header of encapsulated UDP GSO packets
Date: Sat, 28 Nov 2026 17:47:42 +0100
Message-ID: <15b45da01382f8b3f96765ed07033aca4083a857.1795884313.git.julius@bairaktaris.de>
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

skb_gso_transport_seglen() adds the inner TCP header length for an
encapsulated GSO packet, but not the inner UDP header for
SKB_GSO_UDP_L4, whose gso_size covers the payload only. Every segment
of a UDP GSO packet in a UDP tunnel, built by UDP GRO behind a tunnel
socket or sent with UDP_SEGMENT over VXLAN, is counted 8 bytes short.
The MTU checks of ip_forward(), ip6_forward(), ip_finish_output_gso() and
ip6_finish_output_gso() then let segments that exceed the MTU by up to
8 bytes leave whole.

Add the inner UDP header as the unencapsulated branch does.

Fixes: ee80d1ebe5ba ("udp: add udp gso")
Reviewed-by: Simon Horman <horms@kernel.org>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Changes since ipmr v6 3/5:
- Name the IPv6 users of the segment length in the commit message.
- Rebase onto net.
- v6: https://lore.kernel.org/netdev/25682585bdc914eaba2f9c5ee7473722bb2ddc10.1795295554.git.julius@bairaktaris.de/

 net/core/gso.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/core/gso.c b/net/core/gso.c
index b5bd269e56e4..eb95c9d2819b 100644
--- a/net/core/gso.c
+++ b/net/core/gso.c
@@ -156,6 +156,8 @@ static unsigned int skb_gso_transport_seglen(const struct sk_buff *skb)
 
 		if (likely(shinfo->gso_type & (SKB_GSO_TCPV4 | SKB_GSO_TCPV6)))
 			thlen += inner_tcp_hdrlen(skb);
+		else if (shinfo->gso_type & SKB_GSO_UDP_L4)
+			thlen += sizeof(struct udphdr);
 	} else if (likely(shinfo->gso_type & (SKB_GSO_TCPV4 | SKB_GSO_TCPV6))) {
 		thlen = tcp_hdrlen(skb);
 	} else if (unlikely(skb_is_gso_sctp(skb))) {
-- 
2.53.0

