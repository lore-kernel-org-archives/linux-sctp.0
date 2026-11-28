Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795884470;
	b=XWkXNe3Un8ltSNd02iiJsrTYsIbSfPLhmez7MeHjo3SrerrTwBLOxMQfbA9xW9xvSt7k
	 gBW2BBA2PboKvEyorKOQMx70aN2LS8Xy/cNmbLqjUOlJIRU6K1kF8jc8l9OSdkDgl0Pg6
	 2+Z9mL4HtCoKys0puCFAsaFhWvmtnuZuVO2H3Q0HxbxZig5pQHWiYIkdETsFuHnj3S8K6
	 qHpsjxW4Wc14xcl7bNRiskonN309CLDbeTMMh8seUCbUAGKd5YekOONyFolTvADOJ0yAZ
	 MC8tJnITznLNFt9Qnx27wPswlD9DGM23wsLDAcXBQNXpKlXixLAoG3wQaa42C91vulw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795884470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yy+FaydzDr9SiWrHW3qcDFSD43p28NkuieecsfgB/sA=;
	b=s7ofp3KvaMg9lj5ZWEgqx801zje/Lfj7HPJTmpsjObhxuNwXMprqO03vhARCPQc0pQIn
	 gjAqrXOzotCx9xFfe37sN++uRmwahMtsDsxdq2nHOEVzY8AloLN+bfu46Lu/tUtArAIUN
	 edba5vT5g1+efreFE7OT/j3Oa1t6RNOT2HM3FZqP+Tqwv/bacuu3wm3PUFf0wN+Lypvxs
	 imOXKc6crGW9PoGlL42UVMCkenQIA5wQuNy52EZoA0KPbtCq9b2oY5l/uqD9CVFK4fMj0
	 lp4j6RJEglxu6ZxdXuZj9tTQ6jzE3QhgtkMGmpP7+/i1dRUu6XNSOsofCtfzqeFM8bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="MMYdeRM/";
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23382606A321
	for <linux-sctp@vger.kernel.org>; Sat, 28 Nov 2026 16:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23382606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=MMYdeRM/
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c4d581da0aaso1230749266b.2
        for <linux-sctp@vger.kernel.org>; Sat, 28 Nov 2026 08:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795884467; x=1796489267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yy+FaydzDr9SiWrHW3qcDFSD43p28NkuieecsfgB/sA=;
        b=MMYdeRM/+J8UplLuxjMoasaoJQd6lfkoNZka733Kac2srhmJb+e++NsLR2eP0LSRBk
         lBmtYN046RHkJYauS7wfqj7ih+KA7wtYOm5NvjQOlIRMY/KL1VK94dDBj/hkpxXc56EY
         akXVTpa4/CGe6g4bIxEVOiAnpE7rxQwUNuB5geGIAOihJVDichru0tW2xxDfLhICjydW
         CsS3TY5ES8e8tnskzrma8NG0u0gw4mAl3b/xGvz2vOuHhF8qbHrvClaVcpK660+zqNFD
         bNCUaELp90JGuI4FQ/1p3i3YzLuoOn2knrv8WwPzlEk6RpjgDYRlJYmqvGGXOFnPdWk6
         eaLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795884467; x=1796489267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yy+FaydzDr9SiWrHW3qcDFSD43p28NkuieecsfgB/sA=;
        b=Xfw9bGyU1q7Bp3oMPIUjPNEFIJNuwKyD5HkWGu84s/bX4UsvLZnwA7OMMyKyWm4GmH
         VMnYbPMQQufursCbdB78PN3tDeub1IW0oaHJH0cg5fdPs0bGq34WcuhR7yiqm3uQdlTd
         xGhqJBjGazPjlovOp3i00wsJKYP1vL6Qltux4lYEyKuiOQmY1M4m09xzetLlae8kAcU3
         c4G7+J63O7E3WiqLrh8FstAZ4veVZIev20Fj6lRlQRKOeAr+kpGFWz8uASwLgpOFx0lP
         zx8QTMHm3fRRhbEEphf8HUMvf/FKDvW6unMzkley+D7LYoTuVcvn7iyj6eP//Nc+kJyg
         IZAg==
X-Forwarded-Encrypted: i=1; AL+hErFSQHh2tjZw9EvTC9zXKGk4bmiPhJU+3eiBjfXmCh4SOqxg3XP15HlLkxTNhToumxqM7f3OZ7tvrvMP@vger.kernel.org
X-Gm-Message-State: APuU4Z/4sZtg5nl9PA/6yFMFKWtAOYZQR9hOkj1fSLjtIRz0o8MvuG3I
	A2DNxLAbi/HCV8uqXn3+fevwM+fZOTcwZGzyu9SUvtIg1eaynaU6urTvSq6zd7vc2w==
X-Gm-Gg: AZFdTZcUstVT4xf1bCY1wLsRY4azVJaYDYjhQfv57qdtGOqhEAWFQjhBiTgsZfPyQiM
	qMt9yhLsjtOO9ooXRj8R9cZM271poAKKSlVtib7Hk4mDHza9bH+c9Pr26z50JzGWDz1Iodz7ehu
	VZHprQ2YDhi6ouUChJcq+4YRrrcMIPubEyCgc1YDoJgbIu6FmLMMZmxqjjwrP6pntbyvZb4Hf/v
	85dos3um9v4D9rCMwm5MqoAk9IRqQE53S1S4rlaa33mnhtqdXBz8UutTSQQPWStf1ba44RkanYg
	CYwr3eUF7KHN/whi2WRdWDxg9RHnuOUeUsL7z1hBY/xuAU2z+KFA2HmWr4n+3SKASaX+lXr3czJ
	h5F36jqQNuyqHR40avMOghXwhhx/QT9SByxNbELS7K2MN6Q8RdPaJYN8+e9fjFUTnwS1zLTSF1Y
	PFRoTz8IIUl4h725egM6pv5SY2BIiKCyNNmqOHifanrLk3mbuRlQuiHZJ77Wobh77Or8Zgi0ta+
	fV4HjnoW3eK/clALmRYslo3xurC+kNni6yra0MGVH510L6qPo9a/4DGOVgoc+CSO2VqBj8emXqM
	YaftGRcJ9hxK2OEK7E76sTf253L9Or3mZ79iy0xAhsrNG1+Kjh6Os1idQNYB1BwdTDyjEVVjhlf
	s8+Zu8dFIXjVVFVui9OahOnkbN8x1kTWhH5ef1YEz7M0EnlvHgJGG0pdvRwU9U3HaT9IttltM/m
	N/6BpABNacjuUEv61HZGdZkQMqtOZxVQ1kWmWPOPub9kH265wdhwGKBXFLvl0Vig3LjrWuu4SCq
	vtuHo0PkU4RqQ7C8SXXDoHStKp51CIIDK3UUsRD9Ww6DpkIdF7iQo0zXpydFg9AZ8ZphTdGtJh6
	4bdkCpnY7/cq2w==
X-Received: by 2002:a17:906:a989:b0:c4c:999e:e6f1 with SMTP id a640c23a62f3a-c513aca56eemr1720694866b.46.1795884467417;
        Sat, 28 Nov 2026 08:47:47 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea3537sm954356166b.36.2026.11.28.08.47.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:47:46 -0800 (PST)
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
Subject: [PATCH net 1/3] net: gro: set the inner transport header of encapsulated fraglist packets
Date: Sat, 28 Nov 2026 17:47:41 +0100
Message-ID: <bf33ad6cb30391be0c7f80b4714fd96e9874ebd3.1795884313.git.julius@bairaktaris.de>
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

The fraglist branches of tcp4_gro_complete() and tcp6_gro_complete()
return before tcp_gro_complete(), and those of udp4_gro_complete() and
udp6_gro_complete() before udp_gro_complete_segment(). Only the latter
two set skb->inner_transport_header when skb->encapsulation is set:
commit d51c5907e980 ("net, gro: Set inner transport header offset in
tcp/udp GRO hook") added it to the regular branches only.

The TCP fraglist branch completes the inner flow of every tunnel that
GRO handles (UDP tunnel sockets, FOU/GUE, GRE, IPIP, SIT, ip6ip6,
ip4ip6): tcp4_check_fraglist_gro() and tcp6_check_fraglist_gro() do not
look at the encapsulation. The UDP one completes the inner flow of a
UDP tunnel socket, whose udp_gro_complete() clears encap_mark, and of
FOU/GUE, which clear it on receive; behind GRE, IPIP and SIT encap_mark
stays set and the aggregate completes through
udp_gro_complete_segment().

Such an aggregate keeps an inner transport header from earlier
processing. skb_gso_transport_seglen() computes the segment length from
it, so the MTU checks of ip_forward(), ip6_forward(),
ip_finish_output_gso() and ip6_finish_output_gso() compare a wrong
length with the MTU; qdisc_pkt_len_segs_init() drops the aggregate with
SKB_DROP_REASON_SKB_BAD_GSO when the offset lies in front of skb->data;
and __skb_udp_tunnel_segment() sets the inner transport header of the
packet it segments from it.

Set the inner transport header in the fraglist branches as well. The
transport header points at the inner TCP or UDP header there, as in
the regular branches.

With rx-gro-list on a virtio-net port of a router with VXLAN sockets,
1000 VXLAN packets per case (outer IPv4, 1400 bytes; inner UDP or TCP
over IPv4 or IPv6; outer UDP checksum zero or set) forwarded unicast
over a 1400-byte route reached the receiver 35 to 195 times per case on
net (2 runs of 12 cases), and 1000 times with this change (5 runs, one
with KASAN).

Fixes: 9fd1ff5d2ac7 ("udp: Support UDP fraglist GRO/GSO.")
Fixes: 8d95dc474f85 ("net: add code for TCP fraglist GRO")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Changes since ipmr v6 1/5:
- Name the IPv6 users of the segment length in the commit message.
- Rebase onto net.
- v6: https://lore.kernel.org/netdev/7b97180d58a027672614af854d79e5639f17d180.1795295554.git.julius@bairaktaris.de/

 net/ipv4/tcp_offload.c   | 3 +++
 net/ipv4/udp_offload.c   | 3 +++
 net/ipv6/tcpv6_offload.c | 3 +++
 net/ipv6/udp_offload.c   | 3 +++
 4 files changed, 12 insertions(+)

diff --git a/net/ipv4/tcp_offload.c b/net/ipv4/tcp_offload.c
index 7691be01da4d..527313547091 100644
--- a/net/ipv4/tcp_offload.c
+++ b/net/ipv4/tcp_offload.c
@@ -469,6 +469,9 @@ INDIRECT_CALLABLE_SCOPE int tcp4_gro_complete(struct sk_buff *skb, int thoff)
 		skb_shinfo(skb)->gso_type |= SKB_GSO_FRAGLIST | SKB_GSO_TCPV4;
 		skb_shinfo(skb)->gso_segs = NAPI_GRO_CB(skb)->count;
 
+		if (skb->encapsulation)
+			skb->inner_transport_header = skb->transport_header;
+
 		__skb_incr_checksum_unnecessary(skb);
 
 		return 0;
diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
index 243bd75302d8..8c77f6f95fb1 100644
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -972,6 +972,9 @@ INDIRECT_CALLABLE_SCOPE int udp4_gro_complete(struct sk_buff *skb, int nhoff)
 		skb_shinfo(skb)->gso_type |= (SKB_GSO_FRAGLIST|SKB_GSO_UDP_L4);
 		skb_shinfo(skb)->gso_segs = NAPI_GRO_CB(skb)->count;
 
+		if (skb->encapsulation)
+			skb->inner_transport_header = skb->transport_header;
+
 		__skb_incr_checksum_unnecessary(skb);
 
 		return 0;
diff --git a/net/ipv6/tcpv6_offload.c b/net/ipv6/tcpv6_offload.c
index 71feb92aeac2..d1c0b1889d8b 100644
--- a/net/ipv6/tcpv6_offload.c
+++ b/net/ipv6/tcpv6_offload.c
@@ -89,6 +89,9 @@ static __always_inline int tcp6_gro_complete(struct sk_buff *skb, int thoff)
 		skb_shinfo(skb)->gso_type |= SKB_GSO_FRAGLIST | SKB_GSO_TCPV6;
 		skb_shinfo(skb)->gso_segs = NAPI_GRO_CB(skb)->count;
 
+		if (skb->encapsulation)
+			skb->inner_transport_header = skb->transport_header;
+
 		__skb_incr_checksum_unnecessary(skb);
 
 		return 0;
diff --git a/net/ipv6/udp_offload.c b/net/ipv6/udp_offload.c
index 7370bcb80332..79346fc17df5 100644
--- a/net/ipv6/udp_offload.c
+++ b/net/ipv6/udp_offload.c
@@ -176,6 +176,9 @@ int udp6_gro_complete(struct sk_buff *skb, int nhoff)
 		skb_shinfo(skb)->gso_type |= (SKB_GSO_FRAGLIST|SKB_GSO_UDP_L4);
 		skb_shinfo(skb)->gso_segs = NAPI_GRO_CB(skb)->count;
 
+		if (skb->encapsulation)
+			skb->inner_transport_header = skb->transport_header;
+
 		__skb_incr_checksum_unnecessary(skb);
 
 		return 0;
-- 
2.53.0

